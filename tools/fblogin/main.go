// fblogin: trình đăng nhập Messenger-Lite (Bloks) dùng cho Facebook10.
//
// Lõi fbcore 0.4.46 không hoàn tất được bước nhập mã 2FA (thiếu hàm Bloks
// bk.action.callback.Make). Chương trình này dùng trình thông dịch Bloks của
// MessengerX (đã có hàm đó) để đăng nhập, rồi chuyển cookie phiên cho fbcore qua
// /api/login/cookie. API cùng dạng với /api/login/* của fbcore nên màn đăng nhập
// QML gần như không phải đổi.
//
// Build: chép file này vào MessengerX/backend/cmd/fblogin/main.go rồi chạy trong
// thư mục MessengerX/backend:
//
//	GOOS=qnx GOARCH=arm GOARM=7 CGO_ENABLED=0 go build -trimpath -ldflags "-s -w" -o fblogin ./cmd/fblogin
package main

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"net"
	"net/http"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"sync"
	"time"

	"github.com/google/uuid"
	"github.com/rs/zerolog"
	"go.mau.fi/mautrix-meta/pkg/messagix"
	"go.mau.fi/mautrix-meta/pkg/messagix/bloks"
	"go.mau.fi/mautrix-meta/pkg/messagix/cookies"
	"go.mau.fi/mautrix-meta/pkg/messagix/httpclient"
	"go.mau.fi/mautrix-meta/pkg/messagix/loginerrors"
	"go.mau.fi/mautrix-meta/pkg/messagix/types"
)

const version = "fblogin-0.1"

type server struct {
	mu      sync.Mutex // một bước đăng nhập tại một thời điểm
	cmu     sync.Mutex // bảo vệ ctx/cancel (để /cancel chạy được khi /wait đang chờ)
	cli     *messagix.Client
	ctx     context.Context
	cancel  context.CancelCauseFunc
	logger  zerolog.Logger
	dataDir string
	fbPort  int
}

type reqBody struct {
	Flow   string                 `json:"flow"`
	Values map[string]interface{} `json:"values"`
}

func main() {
	port := flag.Int("port", 47836, "cổng HTTP của fblogin (127.0.0.1)")
	fbPort := flag.Int("fbport", 47835, "cổng HTTP của fbcore")
	dataDir := flag.String("data", ".", "thư mục dữ liệu")
	flag.Parse()

	_ = os.MkdirAll(*dataDir, 0o700)
	logPath := filepath.Join(*dataDir, "fblogin.log")
	if st, err := os.Stat(logPath); err == nil && st.Size() > 300000 {
		_ = os.Remove(logPath + ".old")
		_ = os.Rename(logPath, logPath+".old")
	}
	var out io.Writer = os.Stderr
	if f, err := os.OpenFile(logPath, os.O_CREATE|os.O_WRONLY|os.O_APPEND, 0o600); err == nil {
		out = f
	}
	logger := zerolog.New(out).With().Timestamp().Logger().Level(zerolog.InfoLevel)

	// fbcore ghi cacert.pem vào thư mục dữ liệu; Go trên QNX không có kho chứng chỉ hệ thống.
	if os.Getenv("SSL_CERT_FILE") == "" {
		os.Setenv("SSL_CERT_FILE", filepath.Join(*dataDir, "cacert.pem"))
	}

	s := &server{logger: logger, dataDir: *dataDir, fbPort: *fbPort}

	mux := http.NewServeMux()
	mux.HandleFunc("/api/ping", s.wrap(func(r *reqBody) (map[string]any, error) {
		return map[string]any{"ok": true, "version": version}, nil
	}))
	mux.HandleFunc("/api/login/start", s.wrap(s.start))
	mux.HandleFunc("/api/login/reset", s.wrap(s.reset))
	mux.HandleFunc("/api/login/step", s.wrap(s.step))
	mux.HandleFunc("/api/login/wait", s.wrap(s.wait))
	mux.HandleFunc("/api/login/cancel", s.wrap(s.cancelStep))

	ln, err := net.Listen("tcp", fmt.Sprintf("127.0.0.1:%d", *port))
	if err != nil {
		fmt.Fprintf(os.Stderr, "%s: không mở được cổng %d: %v\n", version, *port, err)
		logger.Error().Err(err).Int("port", *port).Msg("listen failed")
		os.Exit(1)
	}
	fmt.Fprintf(os.Stderr, "%s listening on 127.0.0.1:%d\n", version, *port)
	logger.Info().Int("port", *port).Int("fbport", *fbPort).Msg("fblogin started")
	srv := &http.Server{Handler: mux}
	if err := srv.Serve(ln); err != nil {
		logger.Error().Err(err).Msg("serve ended")
		os.Exit(1)
	}
}

// wrap: đọc JSON, gọi h, trả JSON. Lỗi trả HTTP 200 kèm {"ok":false,"error":...} giống fbcore.
func (s *server) wrap(h func(*reqBody) (map[string]any, error)) http.HandlerFunc {
	return func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json; charset=utf-8")
		w.Header().Set("Access-Control-Allow-Origin", "*")
		w.Header().Set("Access-Control-Allow-Headers", "Content-Type, X-M10")
		if r.Method == http.MethodOptions {
			w.WriteHeader(http.StatusOK)
			return
		}
		var body reqBody
		if r.Body != nil {
			data, _ := io.ReadAll(io.LimitReader(r.Body, 1<<20))
			if len(bytes.TrimSpace(data)) > 0 {
				if err := json.Unmarshal(data, &body); err != nil {
					writeJSON(w, map[string]any{"ok": false, "error": "JSON không hợp lệ: " + err.Error()})
					return
				}
			}
		}
		res, err := h(&body)
		if err != nil {
			s.logger.Warn().Err(err).Str("path", r.URL.Path).Msg("request failed")
			writeJSON(w, map[string]any{"ok": false, "error": err.Error()})
			return
		}
		writeJSON(w, res)
	}
}

func writeJSON(w http.ResponseWriter, v map[string]any) {
	data, err := json.Marshal(v)
	if err != nil {
		data = []byte(`{"ok":false,"error":"không mã hoá được phản hồi"}`)
	}
	_, _ = w.Write(data)
}

func inputsOf(b *reqBody) map[string]string {
	out := make(map[string]string, len(b.Values))
	for k, v := range b.Values {
		switch t := v.(type) {
		case string:
			out[k] = t
		case nil:
		default:
			out[k] = fmt.Sprint(t)
		}
	}
	return out
}

func (s *server) sessionCtx() context.Context {
	s.cmu.Lock()
	defer s.cmu.Unlock()
	if s.ctx == nil || s.ctx.Err() != nil {
		s.ctx, s.cancel = context.WithCancelCause(context.Background())
	}
	return s.ctx
}

func (s *server) resetLocked(reason string) {
	s.cmu.Lock()
	cancel := s.cancel
	s.ctx = nil
	s.cancel = nil
	s.cmu.Unlock()
	if cancel != nil {
		cancel(errors.New(reason))
	}
	s.cli = nil
}

func (s *server) reset(_ *reqBody) (map[string]any, error) {
	s.cmu.Lock()
	cancel := s.cancel
	s.cmu.Unlock()
	if cancel != nil {
		cancel(errors.New("reset"))
	}
	s.mu.Lock()
	defer s.mu.Unlock()
	s.resetLocked("reset")
	return map[string]any{"ok": true}, nil
}

// start: luôn dùng luồng Messenger-Lite Android (luồng MessengerX đang dùng); bỏ qua "flow".
func (s *server) start(_ *reqBody) (map[string]any, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	s.resetLocked("superseded by new login")

	cli := messagix.NewClient(
		&cookies.Cookies{Platform: types.MessengerLiteAndroid},
		s.logger.With().Str("component", "messagix-login").Logger(),
		&messagix.Config{},
	)
	if cli.MessengerLite == nil {
		return nil, errors.New("không khởi tạo được luồng Messenger Lite")
	}
	if dev := s.loadDevice(); dev != nil {
		cli.MessengerLite.SetLoginDevice(dev)
	}
	s.cli = cli
	return s.advanceLocked(nil)
}

func (s *server) step(b *reqBody) (map[string]any, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.advanceLocked(inputsOf(b))
}

func (s *server) wait(_ *reqBody) (map[string]any, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.advanceLocked(nil)
}

func (s *server) cancelStep(_ *reqBody) (map[string]any, error) {
	s.cmu.Lock()
	cancel := s.cancel
	s.cmu.Unlock()
	if cancel != nil {
		cancel(errors.New("cancelled by user"))
	}
	s.mu.Lock()
	defer s.mu.Unlock()
	if s.cli == nil || s.cli.MessengerLite == nil {
		return nil, errors.New("phiên đăng nhập chưa bắt đầu")
	}
	s.cmu.Lock()
	s.ctx = nil
	s.cancel = nil
	s.cmu.Unlock()
	if err := s.cli.MessengerLite.CancelLoginStep(s.sessionCtx()); err != nil {
		return nil, formatErr(err)
	}
	return s.advanceLocked(nil)
}

func (s *server) advanceLocked(inputs map[string]string) (map[string]any, error) {
	if s.cli == nil || s.cli.MessengerLite == nil {
		return nil, errors.New("phiên đăng nhập chưa bắt đầu, hãy đăng nhập lại")
	}
	ctx := s.sessionCtx()
	step, newCookies, err := s.cli.MessengerLite.DoLoginSteps(ctx, inputs)
	dev := s.cli.MessengerLite.GetLoginDevice()
	if dev.DeviceID != uuid.Nil {
		s.saveDevice(&dev)
	}
	if err != nil {
		if errors.Is(err, loginerrors.PhoneNumber) {
			return nil, errors.New("Meta yêu cầu xác minh qua điện thoại/trình duyệt. Hãy dùng \"Đăng nhập bằng cookie\".")
		}
		s.logger.Warn().Err(err).Msg("login step error")
		return nil, formatErr(err)
	}

	if step != nil {
		out := map[string]any{
			"ok":           true,
			"done":         false,
			"type":         string(step.Type),
			"step_id":      step.StepID,
			"instructions": strings.TrimSpace(step.Instructions.String()),
		}
		if step.DisplayAndWaitParams != nil {
			out["can_cancel"] = step.DisplayAndWaitParams.CanCancel
			if out["instructions"] == "" && step.DisplayAndWaitParams.Data != "" {
				out["instructions"] = step.DisplayAndWaitParams.Data
			}
		}
		if step.CookiesParams != nil {
			// reCAPTCHA / xác minh bằng trình duyệt: không làm được trong app.
			return nil, errors.New("Facebook yêu cầu xác minh bằng trình duyệt (reCAPTCHA). Hãy xác minh trên Facebook rồi dùng \"Đăng nhập bằng cookie\".")
		}
		if step.UserInputParams != nil {
			out["can_cancel"] = step.UserInputParams.CanCancel
			fields := make([]map[string]any, 0, len(step.UserInputParams.Fields))
			for _, f := range step.UserInputParams.Fields {
				nf := map[string]any{
					"id":   f.ID,
					"name": strings.TrimSpace(f.Name.String()),
					"type": string(f.Type),
				}
				if len(f.Options) > 0 {
					opts := make([]string, 0, len(f.Options))
					for _, o := range f.Options {
						lbl := strings.TrimSpace(o.Label.String())
						if lbl == "" {
							lbl = o.Value
						}
						opts = append(opts, lbl)
					}
					nf["options"] = opts
				}
				fields = append(fields, nf)
			}
			out["fields"] = fields
		}
		s.logger.Info().Str("step_id", step.StepID).Str("type", string(step.Type)).Msg("login step")
		return out, nil
	}

	if newCookies == nil {
		return nil, errors.New("đăng nhập xong nhưng không nhận được cookie phiên")
	}
	return s.finish(newCookies)
}

// finish: gửi cookie phiên cho fbcore để fbcore dùng như đăng nhập bằng cookie.
func (s *server) finish(c *cookies.Cookies) (map[string]any, error) {
	all := c.GetAll()
	names := make([]string, 0, len(all))
	for k, v := range all {
		if v != "" {
			names = append(names, string(k))
		}
	}
	sort.Strings(names)
	s.logger.Info().Strs("cookie_names", names).Msg("login complete") // chỉ ghi tên, không ghi giá trị

	get := func(k cookies.MetaCookieName) string { return strings.TrimSpace(all[k]) }
	cu, xs, datr := get(cookies.FBCookieCUser), get(cookies.FBCookieXS), get(cookies.MetaCookieDatr)
	if cu == "" || xs == "" {
		return nil, errors.New("đăng nhập xong nhưng thiếu cookie c_user/xs (có: " + strings.Join(names, ",") + ")")
	}
	raw := "c_user=" + cu + "; xs=" + xs
	if datr != "" {
		raw += "; datr=" + datr
	}

	body, _ := json.Marshal(map[string]string{"raw": raw})
	hc := &http.Client{Timeout: 90 * time.Second}
	resp, err := hc.Post(fmt.Sprintf("http://127.0.0.1:%d/api/login/cookie", s.fbPort), "application/json", bytes.NewReader(body))
	if err != nil {
		return nil, errors.New("không gửi được cookie cho fbcore: " + err.Error())
	}
	defer resp.Body.Close()
	data, _ := io.ReadAll(io.LimitReader(resp.Body, 1<<20))
	var fr struct {
		OK    bool   `json:"ok"`
		Error string `json:"error"`
	}
	_ = json.Unmarshal(data, &fr)
	s.logger.Info().Bool("fbcore_ok", fr.OK).Str("fbcore_error", fr.Error).Msg("handoff to fbcore")
	if !fr.OK {
		msg := fr.Error
		if msg == "" {
			msg = "fbcore không nhận cookie (HTTP " + resp.Status + ")"
		}
		return nil, errors.New(msg)
	}
	s.resetLocked("done")
	return map[string]any{"ok": true, "done": true}, nil
}

func (s *server) devicePath() string { return filepath.Join(s.dataDir, "login_device.json") }

func (s *server) saveDevice(dev *types.MessengerLoginDevice) {
	if dev == nil || dev.DeviceID == uuid.Nil {
		return
	}
	if data, err := json.Marshal(dev); err == nil {
		_ = os.WriteFile(s.devicePath(), data, 0o600)
	}
}

func (s *server) loadDevice() *types.MessengerLoginDevice {
	data, err := os.ReadFile(s.devicePath())
	if err != nil || len(data) == 0 {
		return nil
	}
	var d types.MessengerLoginDevice
	if json.Unmarshal(data, &d) != nil || d.DeviceID == uuid.Nil {
		return nil
	}
	return &d
}

func formatErr(err error) error {
	if err == nil {
		return nil
	}
	var cpErr bloks.CheckpointError
	if errors.As(err, &cpErr) || errors.Is(err, httpclient.ErrCheckpointRequired) {
		return fmt.Errorf("Facebook yêu cầu xác minh bảo mật: hãy mở Facebook trên trình duyệt để duyệt đăng nhập này, hoặc dùng cookie (%w)", err)
	}
	if errors.Is(err, httpclient.ErrChallengeRequired) || errors.Is(err, httpclient.ErrConsentRequired) {
		return fmt.Errorf("Facebook yêu cầu xác minh trên trình duyệt trước, hoặc dùng cookie (%w)", err)
	}
	if errors.Is(err, httpclient.ErrTokenInvalidated) {
		return fmt.Errorf("Facebook đã vô hiệu phiên đăng nhập này; hãy duyệt trên Facebook hoặc dùng cookie (%w)", err)
	}
	if bloks.IsRateLimitError(err) || errors.Is(err, httpclient.ErrRateLimited) {
		return fmt.Errorf("Facebook giới hạn số lần đăng nhập, hãy thử lại sau (%w)", err)
	}
	return err
}
