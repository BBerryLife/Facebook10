.pragma library

// Gọi API HTTP cục bộ của lõi fbcore (127.0.0.1:<port>).
// done(r, status, text): r = JSON đã parse (hoặc null nếu status != 200 / không phải JSON)
var token = "";
var sink = null;
var loginAt = 0;
var feedSeen = false;

function markLogin() { loginAt = new Date().getTime(); feedSeen = false; note("[timing] signed in"); }
function firstFeedDone() { return feedSeen; }

// main.qml gắn hàm ghi log (fbcore.log) vào đây; thư viện này dùng chung cho mọi file QML.
function setSink(fn) { sink = fn; }
function note(msg) {
    if (sink) {
        try { sink(msg); } catch (e) { }
    }
}

function request(port, method, path, body, done) {
    var x = new XMLHttpRequest();
    var t0 = new Date().getTime();
    x.onreadystatechange = function() {
        if (x.readyState !== 4) return;
        var r = null;
        if (x.status === 200) {
            try { r = JSON.parse(x.responseText); } catch (e) { r = null; }
        }
        var ms = new Date().getTime() - t0;
        if (path.indexOf("/api/feed?") === 0) {
            var n = (r && r.items) ? r.items.length : -1;
            note("[timing] " + path + " took " + ms + "ms, items=" + n +
                 (loginAt > 0 ? ", " + (new Date().getTime() - loginAt) + "ms after sign-in" : ""));
            if (n > 0) feedSeen = true;
        }
        // Lõi trả lỗi bằng tiếng Việt: hiển thị bản tiếng Anh, giữ bản gốc trong log
        var rawError = (r && r.error) ? "" + r.error : "";
        var bad = (x.status !== 200) || (r === null) || (r && r.ok === false);
        if (bad || ms > 15000) {
            var why = "";
            if (r && r.error) why = " err=" + r.error;
            else if (r === null) why = " body=" + ("" + x.responseText).substr(0, 160);
            note("[api] " + method + " " + path + " -> HTTP " + x.status + " " + ms + "ms" + why);
        }
        if (rawError.length > 0 && /[\u00C0-\u1EF9]/.test(rawError)) {
            r.errorRaw = rawError;
            r.error = rawError.indexOf("Ch\u01b0a \u0111\u0103ng nh\u1eadp") >= 0 ? "Not signed in." : "The Facebook core reported an error (see the exported log).";
        }
        if (done) done(r, x.status, x.responseText);
    };
    x.open(method, "http://127.0.0.1:" + port + path, true);
    if (token.length > 0) x.setRequestHeader("X-M10", token);
    if (body !== null && body !== undefined) {
        x.setRequestHeader("Content-Type", "application/json");
        x.send(JSON.stringify(body));
    } else {
        x.send();
    }
}

function get(port, path, done) { request(port, "GET", path, null, done); }
function post(port, path, body, done) { request(port, "POST", path, body, done); }
