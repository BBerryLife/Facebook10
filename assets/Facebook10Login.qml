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
    property string stepId: ""
    property bool stepIsCode: false
    property bool userPickedMethod: false
    property bool autoCancelled: false
    property bool resending: false
    property string lastMethod: ""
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

                Facebook10Entry {
                    id: entry
                    property alias email: entry.text1
                    property alias password: entry.text2
                    hint1: "Email"
                    hint2: "Password"
                    mode1: TextFieldInputMode.EmailAddress
                    mode2: TextFieldInputMode.Password
                    onSubmitted: root.start()
                }
                LoginButton {
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 30
                    onClicked: root.start()
                }
                LoginButton {
                    title: "Sign in with cookies"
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
                    text: "Paste the c_user and xs values from a signed-in browser."
                    multiline: true
                    textStyle.color: Color.White
                    textStyle.textAlign: TextAlign.Center
                    horizontalAlignment: HorizontalAlignment.Center
                    bottomMargin: 20
                }
                Facebook10Entry {
                    id: cookieEntry
                    hint1: "c_user"
                    hint2: "xs"
                    onSubmitted: root.submitCookie()
                }
                LoginButton {
                    title: "Save cookies"
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.submitCookie()
                }
                LoginButton {
                    title: "Import from cookie.txt"
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.importCookieFile()
                }
                LoginButton {
                    title: "Back"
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
                Facebook10Entry {
                    id: stepEntry
                    visible: root.stepType === "user_input" && root.opt0.length === 0
                    hint1: root.stepFieldLabel
                    digitsOnly: root.stepIsCode
                    mode1: root.stepIsCode ? TextFieldInputMode.NumbersAndPunctuation : (root.stepSecret ? TextFieldInputMode.Password : TextFieldInputMode.Default)
                    onSubmitted: root.submitStep(stepEntry.text1)
                }
                LoginButton {
                    visible: root.stepType === "user_input" && root.opt0.length === 0
                    title: "Continue"
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.submitStep(stepEntry.text1)
                }
                LoginButton {
                    visible: root.stepIsCode && root.stepType === "user_input" && root.opt0.length === 0
                    title: "Resend code"
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.resendCode()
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
                    title: "I approved it, check again"
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: 20
                    onClicked: root.waitStep()
                }
                LoginButton {
                    visible: root.stepCanCancel
                    title: "Back"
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
                textStyle.textAlign: TextAlign.Center
                horizontalAlignment: HorizontalAlignment.Center
                topMargin: 30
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
        var rawIn = trim(cookieEntry.text1);
        var u = "", x = "", pasted = "";
        // Nếu người dùng dán nguyên chuỗi cookie vào ô c_user thì dùng luôn
        if (rawIn.indexOf("xs=") >= 0 && rawIn.indexOf("c_user=") >= 0) {
            pasted = rawIn;
        } else {
            u = cleanCookieValue(cookieEntry.text1, "c_user");
            x = cleanCookieValue(cookieEntry.text2, "xs");
            if (u.length === 0 || x.length === 0) {
                errorMsg = "Please enter both c_user and xs.";
                return;
            }
        }
        errorMsg = ""; busy = true;
        // Messenger và Facebook cần cookie datr: lấy tự động từ facebook.com
        var send = function(datr) {
            var raw = pasted.length > 0 ? pasted : ("c_user=" + u + "; xs=" + x);
            if (datr.length > 0 && raw.indexOf("datr=") < 0) raw += "; datr=" + datr;
            Api.post(fbcore.port, "/api/login/cookie", { "raw": raw }, function(r, s, t) {
                busy = false;
                root.cookieTrace("/api/login/cookie", s, r, t);
                if (r && r.ok) {
                    cookieEntry.clear();
                    cookieMode = false;
                    errorMsg = "";
                    loggedIn();
                } else {
                    errorMsg = (r && r.error) ? r.error : "Could not save cookies.";
                }
            });
        };
        var done = false;
        var handler = function(d) {
            if (done) return;
            done = true;
            fbcore.datrReady.disconnect(handler);
            send(d);
        };
        fbcore.datrReady.connect(handler);
        fbcore.fetchDatr();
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
                errorMsg = (r && r.error) ? r.error : "Could not read cookie.txt.";
            }
        });
    }

    function trim(s) { return s ? String(s).replace(/^\s+|\s+$/g, "") : ""; }

    function clearStep() {
        stepType = ""; stepInstr = ""; stepFieldId = ""; stepFieldLabel = ""; stepId = ""; stepIsCode = false;
        stepSecret = false; stepCanCancel = false;
        opt0 = ""; opt1 = ""; opt2 = ""; opt3 = "";
        stepEntry.clear();
    }

    function start() {
        var u = trim(entry.email);
        var p = entry.password ? entry.password : "";
        if (u.length === 0 || p.length === 0) {
            errorMsg = "Please enter your email or phone number and password.";
            return;
        }
        savedUser = u; savedPass = p;
        autoRetried = false; userPickedMethod = false; autoCancelled = false; resending = false; lastMethod = "";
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
            errorMsg = "Lost contact with fbcore.";
            return;
        }
        if (!r.ok) {
            var msg = r.error ? String(r.error) : "Sign-in failed.";
            var onCodeStep = (stepType === "user_input" && /code|sms|2fa/i.test(stepFieldId));
            if (currentFlow === "ios" && !autoRetried && !onCodeStep && savedUser.length > 0
                    && /unimplemented|bk\.|bloks|not supported/i.test(msg)) {
                autoRetried = true;
                currentFlow = "android";
                clearStep();
                beginFlow("android", true);
                return;
            }
            busy = false; pendingUser = ""; pendingPass = "";
            clearStep();
            errorMsg = msg;
            if (/unimplemented|bk\.|bloks/i.test(msg))
                errorMsg = msg + "\n\nfbcore does not support this verification step yet. Use \"Sign in with cookies\".";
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
        stepId = r.step_id ? ("" + r.step_id) : "";
        var isSmsStep = /\.(sms|whatsapp|totp|backup)/i.test(stepId) || (fields.length > 0 && /code|2fa/i.test((fields[0].id || "") + " " + (fields[0].type || "")));
        // Facebook tự chọn SMS ngay sau mật khẩu: quay lại để người dùng chọn phương thức trước
        if (isSmsStep && !userPickedMethod && !autoCancelled && !!r.can_cancel) {
            autoCancelled = true;
            fbcore.log("[login] auto-selected method skipped, showing choices");
            cancelStep();
            return;
        }
        busy = false;
        stepType = r.type ? r.type : "user_input";
        stepInstr = r.instructions ? r.instructions : (r.title ? r.title : "Please complete the verification step below.");
        stepCanCancel = !!r.can_cancel;
        opt0 = ""; opt1 = ""; opt2 = ""; opt3 = "";
        if (fields.length > 0) {
            var f0 = fields[0];
            stepFieldId = f0.id ? f0.id : "code";
            stepFieldLabel = f0.name ? f0.name : (f0.label ? f0.label : "Verification code");
            stepSecret = ((f0.type || "") + "").toLowerCase().indexOf("pass") !== -1;
            if (f0.options && f0.options.length > 0) {
                opt0 = f0.options[0];
                if (f0.options.length > 1) opt1 = f0.options[1];
                if (f0.options.length > 2) opt2 = f0.options[2];
                if (f0.options.length > 3) opt3 = f0.options[3];
                if (resending && lastMethod.length > 0) {
                    resending = false;
                    submitStep(lastMethod);
                    return;
                }
            }
            stepIsCode = (f0.options === undefined || f0.options.length === 0) && /code|2fa|sms|otp/i.test(((f0.id || "") + " " + (f0.type || "") + " " + stepId));
        }
    }

    // Gửi lại mã: quay lại bước chọn phương thức rồi chọn lại đúng phương thức vừa dùng
    function resendCode() {
        if (lastMethod.length === 0) lastMethod = "";
        resending = true;
        cancelStep();
    }

    function submitStep(val) {
        var v = trim(val);
        if (opt0.length > 0) { userPickedMethod = true; lastMethod = v; }
        if (v.length === 0) { errorMsg = "Please enter the verification details."; return; }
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
