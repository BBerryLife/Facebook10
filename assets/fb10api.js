.pragma library

// Gọi API HTTP cục bộ của lõi fbcore (127.0.0.1:<port>).
// done(r, status, text): r = JSON đã parse (hoặc null nếu status != 200 / không phải JSON)
var token = "";

function request(port, method, path, body, done) {
    var x = new XMLHttpRequest();
    x.onreadystatechange = function() {
        if (x.readyState !== 4) return;
        var r = null;
        if (x.status === 200) {
            try { r = JSON.parse(x.responseText); } catch (e) { r = null; }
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
