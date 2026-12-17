import bb.cascades 1.4
import "fb10api.js" as Api

// Bước 2c: dùng khung gốc FBNavigationPage (thanh jewel, thanh bên, bong bóng thông báo)
// và nối dữ liệu từ lõi fbcore vào các thành phần gốc. Không sửa file giao diện gốc nào.
// Nếu khung gốc nạp lỗi, ứng dụng tự quay về trang Bảng tin đơn giản và hiện lý do.
NavigationPane {
    id: pane
    backButtonsVisible: false
    peekEnabled: false

    // Menu trượt xuống: chỉ gồm Cài đặt và chỉ có khi chưa đăng nhập (trong app đã có nút công cụ & cài đặt)
    Menu.definition: pane.loggedIn ? null : loginMenu

    property bool statusKnown: false
    property bool loggedIn: false
    property string loginFlow: "ios"
    property bool toolsOpen: false

    property variant shell: null
    property bool shellPushed: false
    property bool suppressRepush: false
    property string shellError: ""
    property string currentKey: "home"
    property string bubbleKey: ""

    property variant host: null
    property variant sidebarObj: null
    property variant pageHome: null
    property variant pageVideos: null
    property variant pageSearch: null
    property variant pageGroupList: null
    property variant pageGroupPosts: null
    property int tickN: 0
    property string myName: ""
    property variant notifPage: null
    property variant noteBox: null

    onLoggedInChanged: {
        if (loggedIn) startSession();
        else endSession();
    }

    onPopTransitionEnded: {
        if (suppressRepush) { suppressRepush = false; return; }
        // Phím Back không được thoát khỏi khung chính khi đã đăng nhập
        if (loggedIn && shell && page === shell) {
            pane.push(shell);
        }
    }

    // ---------- Trạng thái ----------
    function refresh() {
        Api.get(fbcore.port, "/api/status", function(r, s) {
            if (r) {
                pane.statusKnown = true;
                pane.loggedIn = !!r.logged_in;
                if (r.display_name) pane.myName = "" + r.display_name;
                if (shell && typeof r.notif_count === "number") shell.setBadgeNotificationsCount(r.notif_count);
            }
        });
    }

    function pollTick() {
        tickN = tickN + 1;
        if (fbcore.state == "running") {
            // hỏi trạng thái mỗi ~6 giây khi đã đăng nhập (mỗi 2 giây khi chưa hoặc đang mở công cụ)
            if (!pane.loggedIn || pane.toolsOpen || tickN % 3 === 0) pane.refresh();
            if (pane.toolsOpen) tools.probe();
        }
    }

    // ---------- Khung gốc ----------
    function startSession() {
        fbcore.log("[session] bat dau");
        if (!openShell()) {
            fallbackFeed.load("init");
        }
    }

    function endSession() {
        fbcore.log("[session] ket thuc");
        if (shell && shellPushed) {
            suppressRepush = true;
            shellPushed = false;
            pane.pop();
        }
        if (pageHome) pageHome.reset();
        if (pageVideos) pageVideos.reset();
        if (pageSearch) pageSearch.reset();
        if (pageGroupList) pageGroupList.reset();
        if (pageGroupPosts) pageGroupPosts.reset();
        if (notifPage) notifPage.reset();
        fallbackFeed.reset();
        bubbleKey = "";
    }

    function openShell() {
        if (shell) {
            if (!shellPushed) { pane.push(shell); shellPushed = true; }
            selectPage(currentKey);
            return true;
        }
        var p = navDef.createObject();
        if (!p) {
            shellError = navDef.hasErrors() ? navDef.errorMessage() : "Không tạo được khung điều hướng gốc.";
            console.log("FBNavigationPage: " + shellError);
            fbcore.log("[shell] " + shellError);
            return false;
        }
        var sb = sidebarDef.createObject();
        if (!sb) {
            shellError = sidebarDef.hasErrors() ? sidebarDef.errorMessage() : "Không tạo được thanh bên.";
            console.log("Sidebar: " + shellError);
            fbcore.log("[shell] " + shellError);
            return false;
        }
        var h = hostDef.createObject();
        if (!h) {
            shellError = hostDef.hasErrors() ? hostDef.errorMessage() : "Không tạo được vùng nội dung.";
            fbcore.log("[shell] " + shellError);
            return false;
        }
        shellError = "";
        host = h;
        sidebarObj = sb;
        shell = p;
        p.allowActive = true;
        p.setSidebar(sb);
        p.setNestedContent(h);
        sb.itemSelected.connect(pane.selectPage);
        p.sidebarButtonClicked.connect(pane.handleSidebarButton);
        p.notificationsButtonClicked.connect(pane.handleNotifsButton);
        p.friendRequestButtonClicked.connect(pane.handleFriendsButton);
        p.messagesButtonClicked.connect(pane.handleMessagesButton);
        p.backKeyClicked.connect(pane.handleBack);
        pane.push(p);
        shellPushed = true;
        selectPage("home");
        return true;
    }

    function handleSidebarButton() {
        shell.setSidebarVisibility(!shell.sidebarOpen, false);
    }

    function handleBack() {
        if (shell.sidebarOpen) shell.setSidebarVisibility(false);
    }

    function ensureNotifPage() {
        if (notifPage) return notifPage;
        var n = notifDef.createObject();
        if (n) {
            n.unreadCountChanged.connect(pane.setNotifBadge);
            n.notifOpened.connect(pane.openNotif);
            notifPage = n;
        }
        return n;
    }

    function setNotifBadge(count) {
        if (shell) shell.setBadgeNotificationsCount(count);
    }

    function handleNotifsButton() {
        if (!shell || !shell.active) { return; }
        var n = ensureNotifPage();
        if (!n) { showNote("Không mở được danh sách thông báo."); return; }
        if (bubbleKey != "notifs") {
            shell.setBubbleContainer(n);
            bubbleKey = "notifs";
        }
        n.load(true);
    }

    function showNote(text) {
        if (!noteBox) {
            noteBox = noteDef.createObject();
        }
        if (!noteBox) return;
        noteBox.text = text;
        fbcore.log("[note] " + text);
        if (!shell) return;
        if (bubbleKey != "note") {
            shell.setBubbleContainer(noteBox);
            bubbleKey = "note";
        }
    }

    function handleFriendsButton() {
        if (shell && shell.active) showNote("Lời mời kết bạn chưa được hỗ trợ trong bản này.");
    }

    function handleMessagesButton() {
        if (shell && shell.active) openMessX();
    }

    // ---------- Tin nhắn: chuyển sang ứng dụng MessengerX (cài riêng) ----------
    property variant messxOpener: null

    function launchMessX() {
        var msg = "Đang mở MessengerX...";
        if (!pane.messxOpener) {
            var qmlStr = 'import bb.cascades 1.4\n' +
                'Invocation {\n' +
                '    property bool want: true\n' +
                '    query: InvokeQuery {\n' +
                '        invokeTargetId: "com.vinhpassport.messengerxlite.chat"\n' +
                '        invokeActionId: "bb.action.OPEN"\n' +
                '        uri: "messengerxlite://open"\n' +
                '    }\n' +
                '    function fire() { trigger("bb.action.OPEN") }\n' +
                '    onArmed: { if (want) { want = false; trigger("bb.action.OPEN") } }\n' +
                '}';
            try {
                var inv = Qt.createQmlObject(qmlStr, pane, "dynMessXOpener");
                if (inv) {
                    pane.messxOpener = inv;
                    showNote(msg);
                    return;
                }
            } catch (e0) {
                fbcore.log("[messx] " + e0);
            }
        } else {
            try {
                pane.messxOpener.fire();
                showNote(msg);
                return;
            } catch (e1) {
                fbcore.log("[messx] " + e1);
            }
        }
        var ok = false;
        try { ok = Qt.openUrlExternally("messengerxlite://open"); } catch (e2) { ok = false; }
        if (ok) showNote(msg);
        else showNote("Chưa mở được MessengerX. Hãy cài MessengerX (gói riêng) trên máy.");
    }

    function openMessX() {
        // Báo lõi xoá yêu cầu mở chat cũ, rồi mở thẳng danh sách chat của MessengerX
        Api.post(fbcore.port, "/api/messx/clear-chat", {}, function(r, s) { pane.launchMessX(); });
    }

    // Mở cuộc chat với một người (dùng khi có nút nhắn tin trên trang cá nhân)
    function openMessXChat(fbId, profileUrl, displayName) {
        var payload = { "fb_id": fbId ? ("" + fbId) : "", "url": profileUrl ? ("" + profileUrl) : "",
                        "name": displayName ? ("" + displayName) : "" };
        Api.post(fbcore.port, "/api/messx/prepare-chat", payload, function(r, s) {
            if (!r || !r.ok) {
                showNote((r && r.error) ? r.error : "Chưa chuyển được yêu cầu nhắn tin sang MessengerX.");
                return;
            }
            pane.launchMessX();
        });
    }

    // ---------- Các trang nội dung ----------
    function pageFor(key) {
        var pg = null;
        if (key == "home") pg = pageHome;
        else if (key == "videos") pg = pageVideos;
        else if (key == "search") pg = pageSearch;
        else if (key == "groups") pg = pageGroupList;
        else if (key == "groupposts") pg = pageGroupPosts;
        if (pg) return pg;

        var def = feedDef;
        if (key == "search") def = searchDef;
        else if (key == "groups") def = groupsDef;
        pg = def.createObject();
        if (!pg) {
            var d = def;
            fbcore.log("[page:" + key + "] " + (d.hasErrors() ? d.errorMessage() : "createObject tra ve null"));
            return null;
        }
        if (key == "videos") { pg.endpoint = "videos"; pg.itemsKey = "items"; pg.stream = "videos"; }
        else if (key == "groupposts") { pg.endpoint = "groups"; pg.itemsKey = "posts"; pg.stream = "groups"; }
        pg.visible = false;
        host.add(pg);
        pg.sessionLost.connect(pane.refresh);
        if (key == "groups") {
            pg.groupRequested.connect(pane.openGroup);
        } else {
            pg.postRequested.connect(pane.openPost);
            if (key != "search") {
                pg.authorRequested.connect(pane.openAuthor);
                pg.videoRequested.connect(pane.openVideo);
            }
        }
        if (key == "home") pageHome = pg;
        else if (key == "videos") pageVideos = pg;
        else if (key == "groups") pageGroupList = pg;
        else if (key == "groupposts") pageGroupPosts = pg;
        else if (key == "search") pageSearch = pg;
        return pg;
    }

    function selectPage(key) {
        if (!shell) return;
        if (key == "tools") {
            shell.setSidebarVisibility(false);
            toolsSheet.open();
            return;
        }
        if (key == "logout") {
            shell.setSidebarVisibility(false);
            Api.post(fbcore.port, "/api/logout", {}, function(r, s) { pane.refresh(); });
            return;
        }
        if (key == "me") {
            shell.setSidebarVisibility(false);
            openProfile({ "id": "me", "self": true, "name": pane.myName });
            return;
        }
        var pg = pageFor(key);
        if (!pg) return;
        if (pageHome) pageHome.visible = (pageHome === pg);
        if (pageVideos) pageVideos.visible = (pageVideos === pg);
        if (pageGroupList) pageGroupList.visible = (pageGroupList === pg);
        if (pageGroupPosts) pageGroupPosts.visible = (pageGroupPosts === pg);
        if (pageSearch) pageSearch.visible = (pageSearch === pg);
        currentKey = key;
        fbcore.log("[page] " + key);
        if (!pg.loaded && !pg.loading) pg.load("init");
        shell.setSidebarVisibility(false);
    }

    function openPost(post) {
        var d = detailDef.createObject();
        if (!d) {
            fbcore.log("[detail] " + (detailDef.hasErrors() ? detailDef.errorMessage() : "createObject tra ve null"));
            return;
        }
        d.setup(post);
        d.open();
    }

    function wireEntity(d) {
        d.postRequested.connect(pane.openPost);
        d.authorRequested.connect(pane.openAuthor);
        d.videoRequested.connect(pane.openVideo);
    }

    function openProfile(info) {
        var d = entityDef.createObject();
        if (!d) {
            fbcore.log("[entity] " + (entityDef.hasErrors() ? entityDef.errorMessage() : "createObject tra ve null"));
            return;
        }
        wireEntity(d);
        d.setupProfile(info);
        d.open();
    }

    function openGroup(g) {
        var d = entityDef.createObject();
        if (!d) {
            fbcore.log("[entity] " + (entityDef.hasErrors() ? entityDef.errorMessage() : "createObject tra ve null"));
            return;
        }
        wireEntity(d);
        d.setupGroup(g);
        d.open();
    }

    function openAuthor(post) {
        if (!post) return;
        if (!post.author_id && !post.author_url) {
            fbcore.log("[author] bai khong co author_id/author_url");
            return;
        }
        openProfile({ "id": post.author_id ? ("" + post.author_id) : "", "url": post.author_url ? ("" + post.author_url) : "",
                      "name": post.author ? ("" + post.author) : "", "avatar": post.author_avatar_url ? ("" + post.author_avatar_url) : "" });
    }

    function openVideo(post) {
        var d = videoDef.createObject();
        if (!d) {
            fbcore.log("[video] " + (videoDef.hasErrors() ? videoDef.errorMessage() : "createObject tra ve null"));
            return;
        }
        d.play(post);
        d.open();
    }

    // Mở bài viết từ một thông báo
    function openNotif(n) {
        if (!n) return;
        var target = n.url ? ("" + n.url) : "";
        var qs = "url=" + encodeURIComponent(target);
        if (n.postId) qs += "&post_id=" + encodeURIComponent("" + n.postId);
        if (n.rawUrl && n.rawUrl !== target) qs += "&raw_url=" + encodeURIComponent("" + n.rawUrl);
        if (n.text) qs += "&notif_text=" + encodeURIComponent(("" + n.text).substring(0, 220));
        if (n.timeUnix) qs += "&notif_ts=" + Math.floor(n.timeUnix);
        fbcore.log("[notif] mo " + target);
        Api.get(fbcore.port, "/api/notif/open?" + qs, function(r, s) {
            if (r && r.ok && r.found && r.post) {
                openPost(r.post);
                return;
            }
            var why = (r && r.error) ? r.error : "Chưa mở thẳng được bài viết của thông báo này.";
            fbcore.log("[notif] " + why);
            openPost({ "author": "Thông báo", "text": n.text ? n.text : "", "full_text": n.text ? n.text : "",
                       "permalink": target, "time_unix": n.timeUnix ? n.timeUnix : 0, "images": [], "images_local": [] });
        });
    }

    function refreshCurrent() {
        var pg = null;
        if (shell) {
            if (currentKey == "home") pg = pageHome;
            else if (currentKey == "videos") pg = pageVideos;
            else if (currentKey == "groups") pg = pageGroupList;
            else if (currentKey == "groupposts") pg = pageGroupPosts;
            else if (currentKey == "search") pg = pageSearch;
        }
        if (pg) pg.load("refresh");
        else fallbackFeed.load("refresh");
    }

    // ---------- Trang gốc của NavigationPane: đăng nhập + dự phòng ----------
    Page {
        id: basePage

        Container {
            layout: DockLayout {}
            background: Color.create("#3b5998")

            Facebook10Login {
                id: login
                visible: pane.statusKnown && !pane.loggedIn
                loginFlow: pane.loginFlow
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                onLoggedIn: pane.refresh()
            }

            Container {
                visible: pane.loggedIn && pane.shell == null
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                Label {
                    visible: pane.shellError.length > 0
                    text: "Khung giao diện gốc không nạp được, đang dùng trang đơn giản. Chi tiết: " + pane.shellError
                    multiline: true
                    textStyle.color: Color.create("#C92A2A")
                }
                Facebook10Feed {
                    id: fallbackFeed
                    layoutProperties: StackLayoutProperties { spaceQuota: 1.0 }
                    onSessionLost: pane.refresh()
                    onPostRequested: pane.openPost(post)
                    onAuthorRequested: pane.openAuthor(post)
                    onVideoRequested: pane.openVideo(post)
                }
            }

        }
    }

    attachedObjects: [
        MenuDefinition {
            id: loginMenu
            settingsAction: SettingsActionItem {
                onTriggered: toolsSheet.open()
            }
        },
        ComponentDefinition { id: navDef; source: "asset:///qml/FBNavigationPage.qml" },
        ComponentDefinition { id: sidebarDef; source: "asset:///Facebook10Sidebar.qml" },
        ComponentDefinition { id: notifDef; source: "asset:///Facebook10Notifs.qml" },
        ComponentDefinition { id: feedDef; source: "asset:///Facebook10Feed.qml" },
        ComponentDefinition { id: searchDef; source: "asset:///Facebook10SearchPage.qml" },
        ComponentDefinition { id: groupsDef; source: "asset:///Facebook10GroupsPage.qml" },
        ComponentDefinition { id: entityDef; source: "asset:///Facebook10EntitySheet.qml" },
        ComponentDefinition { id: videoDef; source: "asset:///Facebook10VideoSheet.qml" },
        ComponentDefinition { id: detailDef; source: "asset:///Facebook10PostDetail.qml" },
        ComponentDefinition {
            id: hostDef
            content: Container {
                layout: DockLayout {}
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
            }
        },
        ComponentDefinition {
            id: noteDef
            content: Container {
                property alias text: noteLabel.text
                layout: DockLayout {}
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                minHeight: 200
                Label {
                    id: noteLabel
                    multiline: true
                    textStyle.textAlign: TextAlign.Center
                    horizontalAlignment: HorizontalAlignment.Center
                    verticalAlignment: VerticalAlignment.Center
                }
            }
        },
        Sheet {
            id: toolsSheet
            onOpened: { pane.toolsOpen = true; tools.probe(); }
            onClosed: pane.toolsOpen = false
            Page {
                titleBar: TitleBar {
                    title: "Công cụ & cài đặt"
                    dismissAction: ActionItem {
                        title: "Đóng"
                        onTriggered: toolsSheet.close()
                    }
                }
                Facebook10Diag {
                    id: tools
                    loginFlow: pane.loginFlow
                    onFlowSelected: pane.loginFlow = flow
                }
            }
        }
    ]

    onCreationCompleted: {
        Api.setSink(function(m) { fbcore.log(m); });
        fbcore.log("[main] main.qml da nap");
        fbcore.tick.connect(pane.pollTick);
        pane.pollTick();
    }
}
