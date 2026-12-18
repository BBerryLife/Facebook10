import bb.cascades 1.4
import bb.system 1.2
import bb.cascades.pickers 1.0
import "qml/messages"

// Tin nhắn trong app: dùng ô hội thoại và bong bóng chat gốc, dữ liệu từ messenger-daemon.
Sheet {
    id: sheet

    property string threadId: ""
    property string threadName: ""
    property string meId: ""
    property bool loggedIn: false
    property bool opened_: false
    property bool busy: false
    property string info: ""
    property string lastThreads: ""
    property string lastMsgs: ""
    property int tickN: 0
    property variant composer: null

    function ensureComposer() {
        if (composer) return;
        var o = composerDef.createObject();
        if (!o) {
            fbcore.log("[msg] ComposerBar unavailable: " + composerDef.errorMessage());
            o = liteDef.createObject();
        }
        if (!o) return;
        o.send.connect(sheet.sendText);
        composerHolder.add(o);
        composer = o;
    }
    property bool started: false
    property string avatar: ""
    property variant view: null
    signal unread(int count)

    function start() {
        if (started) return;
        started = true;
        fbcore.msgStart();
        poll();
    }
    function bubbleView() {
        if (!view) {
            view = threadsDef.createObject();
            if (view) view.model = threadModel;
            else fbcore.log("[msg] thread list: " + threadsDef.errorMessage());
        }
        return view;
    }
    function showThreads() {
        threadId = "";
        if (view) view.model = threadModel;
        poll();
    }
    function showContacts() {
        if (!view) return;
        if (!loggedIn) { cu.show(); return; }
        view.model = contactModel;
        call("GET", "/contacts", null, function(r) {
            if (!r || !r.contacts) return;
            var rows = [];
            for (var i = 0; i < r.contacts.length; i++) {
                var c = r.contacts[i];
                rows.push({ "tid": "" + c.id, "name": c.name, "snippet": c.subtitle ? c.subtitle : "", "time": "", "unread": false,
                            "avatar": c.avatar_path ? uri(c.avatar_path) : "asset:///images/personHuge.png" });
            }
            contactModel.clear();
            contactModel.append(rows);
        });
    }
    onInfoChanged: if (view) view.status = info;

    function signOut() {
        if (started && loggedIn) call("POST", "/logout", {}, function(r) { fbcore.msgStop(); });
        else fbcore.msgStop();
        started = false; loggedIn = false; triedAuto = false; busy = false;
        threadModel.clear(); contactModel.clear(); msgModel.clear(); lastThreads = ""; lastMsgs = "";
        unread(0);
    }

    // Số ID của Facebook lớn hơn độ chính xác của JavaScript: đổi thành chuỗi trước khi parse
    function call(method, path, body, done) {
        var x = new XMLHttpRequest();
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return;
            var r = null;
            try {
                r = JSON.parse(x.responseText.replace(/("(?:id|thread_id|sender_id)"\s*:\s*)(-?\d{15,})/g, '$1"$2"'));
            } catch (e) { r = null; }
            if (x.status !== 200 && x.status !== 0)
                fbcore.log("[msg] " + method + " " + path + " HTTP " + x.status + " " + (r && r.error ? r.error : ""));
            done(x.status === 200 ? r : null, x.status, r);
        };
        x.open(method, "http://127.0.0.1:47837" + path, true);
        x.setRequestHeader("X-MessengerX-Token", fbcore.msgToken());
        if (body) {
            x.setRequestHeader("Content-Type", "application/json");
            x.send(JSON.stringify(body));
        } else {
            x.send();
        }
    }

    function poll() {
        if (!started || busy) return;
        busy = true;
        call("GET", "/health", null, function(r, s) {
            busy = false;
            if (!r) { info = "Starting Messenger..."; return; }
            meId = "" + r.user_id;
            loggedIn = !!r.logged_in;
            if (!loggedIn) { autoLogin(); return; }
            info = r.connected ? "" : "Connecting...";
            if (threadId.length > 0) loadMessages();
            else loadThreads();
        });
    }

    property bool triedAuto: false
    function autoLogin() {
        if (triedAuto) return;
        var c = fbcore.msgCookies();
        triedAuto = true;
        if (c.c_user && c.xs && c.datr) login(c.c_user, c.xs, c.datr);
        else info = "Tap the compose button above and enter c_user, xs, datr to sign in to Messenger.";
    }

    function login(u, x, d) {
        busy = true;
        info = "Signing in to Messenger...";
        call("POST", "/login", { "c_user": u, "xs": x, "datr": d }, function(r, s, raw) {
            busy = false;
            if (!r) info = (raw && raw.error) ? raw.error : ("Messenger sign-in failed (HTTP " + s + ").");
            else poll();
        });
    }

    function clock(ms) {
        if (!ms) return "";
        var d = new Date(Number(ms));
        var t = d.getHours() + ":" + (d.getMinutes() < 10 ? "0" : "") + d.getMinutes();
        if (d.toDateString() === new Date().toDateString()) return t;
        return d.getDate() + "/" + (d.getMonth() + 1);
    }
    function uri(p) {
        if (!p) return "";
        return ("" + p).indexOf("file://") === 0 ? "" + p : "file://" + p;
    }

    function loadThreads() {
        call("GET", "/threads", null, function(r) {
            if (!r || !r.threads) return;
            var rows = [];
            var n = 0;
            for (var i = 0; i < r.threads.length; i++) {
                var t = r.threads[i];
                if (t.unread_count > 0) n++;
                rows.push({ "tid": "" + t.id, "name": t.name ? t.name : "Facebook", "snippet": t.snippet ? t.snippet : "",
                            "time": clock(t.last_activity_ms), "unread": t.unread_count > 0,
                            "avatar": t.avatar_path ? uri(t.avatar_path) : "asset:///images/personHuge.png" });
            }
            var sig = JSON.stringify(rows);
            if (sig === lastThreads) return;
            lastThreads = sig;
            threadModel.clear();
            threadModel.append(rows);
            unread(n);
        });
    }

    function body(m) {
        var t = m.text ? m.text : "";
        if (t.length === 0) {
            if (m.file_name) t = "[File] " + m.file_name;
            else if (m.audio_duration_ms) t = "[Voice message]";
            else if (m.poll_question) t = "[Poll] " + m.poll_question;
            else if (!m.image_path) t = m.link_url ? m.link_url : "[Unsupported content]";
        }
        var reacts = "";
        for (var k in m.reactions) reacts += m.reactions[k];
        if (reacts.length > 0) t += "\n" + reacts;
        return t;
    }

    function loadMessages() {
        var id = threadId;
        call("GET", "/threads/" + id + "/messages", null, function(r) {
            if (!r || !r.messages || id !== threadId) return;
            var rows = [];
            for (var i = 0; i < r.messages.length; i++) {
                var m = r.messages[i];
                var mine = !!m.is_self;
                rows.push({ "mid": "" + m.id, "mine": mine, "text": body(m), "image": uri(m.image_path),
                            "sender": (!mine && m.sender_name) ? "" + m.sender_name : "",
                            "avatar": avatar, "time": clock(m.timestamp_ms) });
            }
            var sig = JSON.stringify(rows);
            if (sig === lastMsgs) return;
            lastMsgs = sig;
            msgModel.clear();
            msgModel.append(rows);
            chat.scrollToPosition(ScrollPosition.End, ScrollAnimation.None);
            call("POST", "/threads/" + id + "/read", {}, function() {});
        });
    }

    function openThread(id, name, av) {
        ensureComposer();
        threadId = id; threadName = name; avatar = av; lastMsgs = ""; msgModel.clear();
        opened_ = true;
        sheet.open();
        loadMessages();
    }

    function sendText(text) {
        var t = ("" + text).replace(/^\s+|\s+$/g, "");
        if (t.length === 0 || threadId.length === 0) return;
        call("POST", "/threads/" + threadId + "/send", { "text": t }, function(r, s) {
            if (!r) { if (composer) composer.text = t; info = "Send failed (HTTP " + s + ")."; }
            else loadMessages();
        });
    }

    onClosed: {
        opened_ = false;
        threadId = "";
        if (composer) composer.loseTextFocus();
    }

    onCreationCompleted: fbcore.tick.connect(sheet.onTick)

    function onTick() {
        tickN = tickN + 1;
        if (started && (opened_ || tickN % 3 === 0)) poll();
    }

    Page {
        titleBar: TitleBar {
            title: sheet.threadName
            dismissAction: ActionItem {
                title: "Back"
                onTriggered: sheet.close()
            }
        }
        actions: [
            ActionItem {
                title: "Send photo"
                imageSource: "asset:///images/messages/attach_camera.png"
                ActionBar.placement: ActionBarPlacement.OnBar
                onTriggered: picker.open()
            },
            ActionItem {
                title: "Encrypted chat PIN"
                onTriggered: pin.show()
            },
            ActionItem {
                title: "Cookie"
                onTriggered: cu.show()
            }
        ]
        Container {
            background: Color.White
            Label {
                visible: sheet.info.length > 0
                text: sheet.info
                multiline: true
            }
            ListView {
                id: chat
                dataModel: msgModel
                layoutProperties: StackLayoutProperties { spaceQuota: 1 }
                function itemType(data, indexPath) { return "m"; }
                onCreationCompleted: compatibilityManager.hideHighlight(chat)
                listItemComponents: ListItemComponent {
                    type: "m"
                    Container {
                        id: row
                        BaseMessage {
                            id: bm
                            isUser: ListItemData.mine
                            senderName: ListItemData.sender
                            body: ListItemData.text
                            statusText: ListItemData.time
                            property string av: ListItemData.avatar
                            onAvChanged: if (av.length > 0) compatibilityManager.setChildImage(bm, "profileImageView", av)
                            onCreationCompleted: {
                                if (av.length > 0) compatibilityManager.setChildImage(bm, "profileImageView", av);
                                compatibilityManager.hideHighlight(row);
                            }
                        }
                        ImageView {
                            visible: ListItemData.image.length > 0
                            imageSource: ListItemData.image
                            scalingMethod: ScalingMethod.AspectFit
                            preferredHeight: 360
                            horizontalAlignment: ListItemData.mine ? HorizontalAlignment.Right : HorizontalAlignment.Left
                        }
                    }
                }
            }
            Container {
                id: composerHolder
                horizontalAlignment: HorizontalAlignment.Fill
            }
        }
    }

    attachedObjects: [
        ComponentDefinition { id: composerDef; source: "asset:///Facebook10Composer.qml" },
        ComponentDefinition { id: liteDef; source: "asset:///Facebook10ComposerLite.qml" },
        ArrayDataModel { id: threadModel },
        ArrayDataModel { id: contactModel },
        ArrayDataModel { id: msgModel },
        ComponentDefinition {
            id: threadsDef
            Container {
                property alias model: list.dataModel
                property alias status: statusLabel.text
                background: Color.White
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                Label {
                    id: statusLabel
                    visible: text.length > 0
                    multiline: true
                }
                ListView {
                    id: list
                    function itemType(data, indexPath) { return "t"; }
                    onTriggered: {
                        var d = dataModel.data(indexPath);
                        if (d) sheet.openThread(d.tid, d.name, d.avatar);
                    }
                    onCreationCompleted: compatibilityManager.hideHighlight(list)
                    listItemComponents: ListItemComponent {
                        type: "t"
                        SingleThreadItem {
                            id: ti
                            threadName: ListItemData.name
                            snippet: ListItemData.snippet
                            time: ListItemData.time
                            unread: ListItemData.unread
                            property string av: ListItemData.avatar
                            onAvChanged: compatibilityManager.setChildImage(ti, "imageView", av)
                            onCreationCompleted: {
                                compatibilityManager.setChildImage(ti, "imageView", av);
                                compatibilityManager.hideHighlight(ti);
                            }
                        }
                    }
                }
            }
        },
        FilePicker {
            id: picker
            type: FileType.Picture
            onFileSelected: {
                sheet.info = "Sending photo...";
                sheet.call("POST", "/threads/" + sheet.threadId + "/send-media", { "path": selectedFiles[0], "compress": true }, function(r, s) {
                    sheet.info = r ? "" : ("Photo failed (HTTP " + s + ").");
                });
            }
        },
        SystemPrompt {
            id: pin
            title: "Encrypted chat restore PIN (6 digits)"
            onFinished: {
                if (value == SystemUiResult.ConfirmButtonSelection)
                    sheet.call("POST", "/e2ee/pin", { "pin": inputFieldTextEntry() }, function(r, s) {
                        sheet.info = r ? "PIN sent." : ("PIN was not accepted (HTTP " + s + ").");
                    });
            }
        },
        SystemPrompt {
            id: cu
            property string user: ""
            property string xs: ""
            title: "c_user"
            onFinished: {
                if (value != SystemUiResult.ConfirmButtonSelection) return;
                user = inputFieldTextEntry();
                cx.show();
            }
        },
        SystemPrompt {
            id: cx
            title: "xs"
            onFinished: {
                if (value != SystemUiResult.ConfirmButtonSelection) return;
                cu.xs = inputFieldTextEntry();
                cd.show();
            }
        },
        SystemPrompt {
            id: cd
            title: "datr"
            onFinished: {
                if (value == SystemUiResult.ConfirmButtonSelection)
                    sheet.login(cu.user, cu.xs, inputFieldTextEntry());
            }
        }
    ]
}
