import bb.cascades 1.4
import "qml/login"
import "fb10api.js" as Api

// Màn hình đăng nhập: dùng lại nền, logo, LoginEntry và LoginButton của Facebook gốc.
// Phần nhập mã xác thực (2FA) là màn hình mới vì bản gốc không có.
Container {
    id: root
    signal loggedIn()

    property bool busy: false
    property bool cookieMode: false
    property string errorMsg: ""
    onErrorMsgChanged: {
        if (errorMsg.length > 0) fbcore.log("[login] " + errorMsg);
    }
    property string pendingUser: ""
    property string pendingPass: ""

    // Luồng đăng nhập của lõi: "ios" (mặc định) hoặc "android" (đổi trong menu công cụ)
    property string loginFlow: "ios"
    property string currentFlow: "ios"
    property bool autoRetried: false
    property string savedUser: ""
    property string savedPass: ""

    // Bước đăng nhập hiện tại (khi lõi yêu cầu thêm thông tin)
    property string stepType: ""
    property string stepInstr: ""
    property string stepFieldId: ""
    property string stepFieldLabel: ""
    property bool stepSecret: false
    property bool stepCanCancel: false
    property string opt0: ""
    property string opt1: ""
    property string opt2: ""
    property string opt3: ""

    layout: DockLayout {}
    background: Color.create("#3b5998")

    attachedObjects: [
        ConstantsManager { id: conMan }
    ]

    ImageView {
        imageSource: "asset:///images/login/background.png"
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        scalingMethod: ScalingMethod.AspectFill
    }

    ScrollView {
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        scrollViewProperties.scrollMode: ScrollMode.Vertical

        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            leftPadding: 40
            rightPadding: 40
            topPadding: 60
            bottomPadding: 60

            ImageView {
                imageSource: "asset:///images/login/logo.png"
                horizontalAlignment: HorizontalAlignment.Center
                bottomMargin: 40
            }

            // ----- Form email/mật khẩu (bước đầu) -----
            Container {
                visible: root.stepType === "" && !root.busy && !root.cookieMode
                horizontalAlignment: HorizontalAlignment.Fill

                LoginEntry {
                    id: entry
                    horizontalAlignment: HorizontalAlignment.Fill
                }
                LoginButton {
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 30
                    onClicked: root.start()
                }
                LoginButton {
                    title: "Đăng nhập bằng cookie"
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: { root.errorMsg = ""; root.cookieMode = true; }
                }
            }

            // ----- Đăng nhập bằng cookie (dùng khi lõi chưa hỗ trợ bước 2FA) -----
            Container {
                visible: root.cookieMode && !root.busy
                horizontalAlignment: HorizontalAlignment.Fill

                Label {
                    text: "Nhập hai giá trị cookie của tài khoản, lấy từ trình duyệt đã đăng nhập facebook.com (chỉ dán phần giá trị, không cần gõ c_user= hay xs=)."
                    multiline: true
                    textStyle.color: Color.White
                }
                TextField {
                    id: cookieUserField
                    hintText: "c_user"
                    topMargin: 20
                    inputMode: TextFieldInputMode.Default
                    input.submitKey: SubmitKey.Next
                }
                TextField {
                    id: cookieXsField
                    hintText: "xs"
                    topMargin: 20
                    inputMode: TextFieldInputMode.Default
                    input.submitKey: SubmitKey.Next
                }
                TextField {
                    id: cookieDatrField
                    hintText: "datr (không bắt buộc)"
                    topMargin: 20
                    inputMode: TextFieldInputMode.Default
                    input.submitKey: SubmitKey.Submit
                    input.onSubmitted: root.submitCookie()
                }
                LoginButton {
                    title: "Lưu cookie"
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.submitCookie()
                }
                LoginButton {
                    title: "Nhập từ cookie.txt"
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.importCookieFile()
                }
                LoginButton {
                    title: "Quay lại"
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: { root.errorMsg = ""; root.cookieMode = false; }
                }
            }

            // ----- Bước bổ sung (mã xác thực, chọn phương thức, chờ phê duyệt) -----
            Container {
                visible: root.stepType !== "" && !root.busy
                horizontalAlignment: HorizontalAlignment.Fill

                Label {
                    text: root.stepInstr
                    multiline: true
                    textStyle.color: Color.White
                }
                TextField {
                    id: stepField
                    visible: root.stepType === "user_input" && root.opt0.length === 0
                    hintText: root.stepFieldLabel
                    inputMode: root.stepSecret ? TextFieldInputMode.Password : TextFieldInputMode.Default
                    topMargin: 20
                }
                LoginButton {
                    visible: root.stepType === "user_input" && root.opt0.length === 0
                    title: "Tiếp tục"
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.submitStep(stepField.text)
                }
                LoginButton {
                    visible: root.opt0.length > 0
                    title: root.opt0
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.submitStep(root.opt0)
                }
                LoginButton {
                    visible: root.opt1.length > 0
                    title: root.opt1
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.submitStep(root.opt1)
                }
                LoginButton {
                    visible: root.opt2.length > 0
                    title: root.opt2
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.submitStep(root.opt2)
                }
                LoginButton {
                    visible: root.opt3.length > 0
                    title: root.opt3
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.submitStep(root.opt3)
                }
                LoginButton {
                    visible: root.stepType === "display_and_wait"
                    title: "Tôi đã phê duyệt, kiểm tra lại"
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.waitStep()
                }
                LoginButton {
                    visible: root.stepCanCancel
                    title: "Quay lại"
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.cancelStep()
                }
            }

            // ----- Đang xử lý -----
            Container {
                visible: root.busy
                horizontalAlignment: HorizontalAlignment.Center
                topMargin: 40
                ActivityIndicator {
                    running: root.busy
                    preferredWidth: 100
                    preferredHeight: 100
                    horizontalAlignment: HorizontalAlignment.Center
                }
            }

            Label {
                visible: root.errorMsg.length > 0
                text: root.errorMsg
                multiline: true
                textStyle.color: Color.create("#ffd0d0")
                topMargin: 30
            }

            Label {
                text: "Vuốt từ cạnh trên màn hình xuống để mở Cài đặt."
                multiline: true
                textStyle.color: Color.create("#c8d4ee")
                textStyle.fontSize: FontSize.XSmall
                horizontalAlignment: HorizontalAlignment.Center
                topMargin: 40
            }
        }
    }

    // Vết đăng nhập: chỉ ghi phản hồi của lõi (không ghi mật khẩu), lưu vào login_trace.txt
    property string trace: ""

    function traceResp(path, status, r, text) {
        var body = (r && r.done) ? "{done:true}" : String(text).substr(0, 800);
        trace += new Date().toString() + "  " + path + "  HTTP " + status + "  " + body + "\n";
        fbcore.saveText("login_trace.txt", trace);
    }

    // Đăng nhập (kể cả 2FA) đi qua fblogin nếu có trong gói; không thì dùng lõi fbcore như cũ.
    property bool useHelper: fbcore.loginHelper

    function loginPortNow() { return root.useHelper ? fbcore.loginPort : fbcore.port; }

    function api(path, body) {
        var port = root.loginPortNow();
        Api.post(port, path, body, function(r, s, t) {
            if (s === 0 && port !== fbcore.port) {
                // fblogin không chạy: quay về đăng nhập của lõi fbcore
                root.useHelper = false;
                fbcore.log("[login] fblogin không phản hồi, dùng đăng nhập của fbcore");
                root.api(path, body);
                return;
            }
            root.traceResp(path, s, r, t);
            root.applyStep(r);
        });
    }

    function cookieTrace(path, status, r, text) {
        // Không ghi nội dung cookie, chỉ ghi kết quả
        var body = (r && r.ok) ? "{ok:true}" : String(text).substr(0, 300);
        trace += new Date().toString() + "  " + path + "  HTTP " + status + "  " + body + "\n";
        fbcore.saveText("login_trace.txt", trace);
    }

    // Bỏ khoảng trắng, dấu ngoặc kép, dấu ; cuối và tiền tố "tên=" nếu người dùng lỡ dán cả cụm
    function cleanCookieValue(v, key) {
        var t = trim(v);
        t = t.replace(/^["']+|["']+$/g, "");
        var prefix = key + "=";
        if (t.toLowerCase().indexOf(prefix) === 0) t = t.substr(prefix.length);
        t = t.replace(/;.*$/, "");
        return trim(t);
    }

    function submitCookie() {
        var rawIn = trim(cookieUserField.text);
        var raw = "";
        // Nếu người dùng dán nguyên chuỗi cookie vào ô c_user thì dùng luôn
        if (rawIn.indexOf("xs=") >= 0 && rawIn.indexOf("c_user=") >= 0) {
            raw = rawIn;
        } else {
            var u = cleanCookieValue(cookieUserField.text, "c_user");
            var x = cleanCookieValue(cookieXsField.text, "xs");
            var d = cleanCookieValue(cookieDatrField.text, "datr");
            if (u.length === 0 || x.length === 0) {
                errorMsg = "Vui lòng nhập đủ c_user và xs.";
                return;
            }
            raw = "c_user=" + u + "; xs=" + x;
            if (d.length > 0) raw += "; datr=" + d;
        }
        errorMsg = ""; busy = true;
        Api.post(fbcore.port, "/api/login/cookie", { "raw": raw }, function(r, s, t) {
            busy = false;
            root.cookieTrace("/api/login/cookie", s, r, t);
            if (r && r.ok) {
                cookieUserField.text = "";
                cookieXsField.text = "";
                cookieDatrField.text = "";
                cookieMode = false;
                errorMsg = "";
                loggedIn();
            } else {
                errorMsg = (r && r.error) ? r.error : "Không lưu được cookie.";
            }
        });
    }

    function importCookieFile() {
        errorMsg = ""; busy = true;
        Api.post(fbcore.port, "/api/login/cookie_file", { "delete_after": true }, function(r, s, t) {
            busy = false;
            root.cookieTrace("/api/login/cookie_file", s, r, t);
            if (r && r.ok) {
                cookieMode = false;
                errorMsg = "";
                loggedIn();
            } else {
                errorMsg = (r && r.error) ? r.error : "Không đọc được file cookie.txt.";
            }
        });
    }

    function trim(s) { return s ? String(s).replace(/^\s+|\s+$/g, "") : ""; }

    function clearStep() {
        stepType = ""; stepInstr = ""; stepFieldId = ""; stepFieldLabel = "";
        stepSecret = false; stepCanCancel = false;
        opt0 = ""; opt1 = ""; opt2 = ""; opt3 = "";
        stepField.text = "";
    }

    function start() {
        var u = trim(entry.email);
        var p = entry.password ? entry.password : "";
        if (u.length === 0 || p.length === 0) {
            errorMsg = "Vui lòng nhập email/số điện thoại và mật khẩu.";
            return;
        }
        savedUser = u; savedPass = p;
        autoRetried = false;
        currentFlow = loginFlow;
        beginFlow(currentFlow, false);
    }

    function beginFlow(flow, doReset) {
        errorMsg = ""; busy = true;
        pendingUser = savedUser; pendingPass = savedPass;
        var go = function() {
            root.api("/api/login/start", { "flow": flow });
        };
        if (doReset) {
            Api.post(root.loginPortNow(), "/api/login/reset", {}, function() { go(); });
        } else {
            go();
        }
    }

    function applyStep(r) {
        if (!r) {
            busy = false; pendingUser = ""; pendingPass = "";
            errorMsg = "Mất liên lạc với lõi fbcore.";
            return;
        }
        if (!r.ok) {
            var msg = r.error ? String(r.error) : "Đăng nhập không thành công.";
            // Luồng iOS của lõi chưa hỗ trợ một số bước (vd. mã SMS): tự thử lại bằng luồng Android một lần.
            // Không thử lại ở bước nhập mã: lõi sẽ gửi thêm một tin nhắn mã mà vẫn lỗi như cũ.
            var onCodeStep = (stepType === "user_input" && /code|sms|2fa/i.test(stepFieldId));
            if (currentFlow === "ios" && !autoRetried && !onCodeStep && savedUser.length > 0
                    && /unimplemented|bk\.|bloks|not supported/i.test(msg)) {
                autoRetried = true;
                currentFlow = "android";
                clearStep();
                beginFlow("android", true);
                errorMsg = "Luồng iOS không hỗ trợ bước này, đang thử luồng Android...";
                return;
            }
            busy = false; pendingUser = ""; pendingPass = "";
            clearStep();
            errorMsg = msg;
            if (/unimplemented|bk\.|bloks/i.test(msg))
                errorMsg = msg + "\n\nLõi fbcore chưa hỗ trợ bước xác thực này. Hãy dùng \"Đăng nhập bằng cookie\".";
            return;
        }
        if (r.done) {
            busy = false; pendingUser = ""; pendingPass = "";
            savedUser = ""; savedPass = "";
            cookieMode = false;
            entry.password = "";
            clearStep();
            errorMsg = "";
            loggedIn();
            return;
        }

        var fields = r.fields ? r.fields : [];

        // Lõi hỏi tài khoản/mật khẩu: điền tự động từ form.
        if (pendingUser.length > 0 && pendingPass.length > 0 && r.type === "user_input" && fields.length >= 2) {
            var vals = {};
            var mu = false, mp = false;
            for (var i = 0; i < fields.length; i++) {
                var f = fields[i];
                var key = ((f.id || "") + " " + (f.type || "")).toLowerCase();
                if (!mp && key.indexOf("pass") !== -1) { vals[f.id] = pendingPass; mp = true; }
                else if (!mu && (key.indexOf("user") !== -1 || key.indexOf("email") !== -1 || key.indexOf("phone") !== -1)) { vals[f.id] = pendingUser; mu = true; }
            }
            if (mu && mp) {
                pendingUser = ""; pendingPass = "";
                root.api("/api/login/step", { "values": vals });
                return;
            }
        }
        pendingUser = ""; pendingPass = "";

        // Bước bổ sung
        busy = false;
        stepType = r.type ? r.type : "user_input";
        stepInstr = r.instructions ? r.instructions : (r.title ? r.title : "Vui lòng hoàn tất bước xác thực bên dưới.");
        stepCanCancel = !!r.can_cancel;
        opt0 = ""; opt1 = ""; opt2 = ""; opt3 = "";
        if (fields.length > 0) {
            var f0 = fields[0];
            stepFieldId = f0.id ? f0.id : "code";
            stepFieldLabel = f0.name ? f0.name : (f0.label ? f0.label : "Mã xác thực");
            stepSecret = ((f0.type || "") + "").toLowerCase().indexOf("pass") !== -1;
            if (f0.options && f0.options.length > 0) {
                opt0 = f0.options[0];
                if (f0.options.length > 1) opt1 = f0.options[1];
                if (f0.options.length > 2) opt2 = f0.options[2];
                if (f0.options.length > 3) opt3 = f0.options[3];
            }
        }
    }

    function submitStep(val) {
        var v = trim(val);
        if (v.length === 0) { errorMsg = "Vui lòng nhập thông tin xác thực."; return; }
        errorMsg = ""; busy = true;
        var payload = {};
        payload[stepFieldId] = v;
        root.api("/api/login/step", { "values": payload });
    }

    function waitStep() {
        errorMsg = ""; busy = true;
        root.api("/api/login/wait", {});
    }

    function cancelStep() {
        errorMsg = ""; busy = true;
        root.api("/api/login/cancel", {});
    }
}
