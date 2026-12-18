import bb.cascades 1.4
import "fb10api.js" as Api

// Danh sách thông báo (hiển thị trong bong bóng của khung gốc), dùng NotificationCell gốc.
Container {
    id: root
    property bool loading: false
    property bool loaded: false
    property string errorMsg: ""
    signal unreadCountChanged(int count)
    signal notifOpened(variant notif)

    layout: DockLayout {}
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill

    function two(n) { return (n < 10 ? "0" : "") + n; }
    function fmtUnix(ts) {
        if (!ts || ts <= 0) return "";
        var d = new Date(ts * 1000);
        return two(d.getDate()) + "/" + two(d.getMonth() + 1) + " " + two(d.getHours()) + ":" + two(d.getMinutes());
    }

    function reset() {
        model.clear();
        loaded = false; loading = false; errorMsg = "";
    }

    function load(refresh) {
        if (loading) return;
        loading = true; errorMsg = "";
        var path = refresh ? "/api/notifs?refresh=1" : "/api/notifs";
        Api.get(fbcore.port, path, function(r, s) {
            loading = false;
            if (!r || !r.ok) {
                errorMsg = (r && r.error) ? r.error : ("Could not load notifications (HTTP " + s + ").");
                return;
            }
            loaded = true;
            model.clear();
            var items = r.items ? r.items : [];
            var unread = 0;
            var rows = [];
            for (var i = 0; i < items.length; i++) {
                var it = items[i];
                if (!it) continue;
                if (it.unread) unread++;
                rows.push({
                    "text": it.text ? it.text : "",
                    "timeLabel": fmtUnix(it.time_unix),
                    "unread": !!it.unread,
                    "url": it.url ? it.url : "",
                    "rawUrl": it.raw_url ? it.raw_url : "",
                    "postId": it.post_id ? it.post_id : "",
                    "kind": it.kind ? it.kind : "",
                    "timeUnix": it.time_unix ? it.time_unix : 0
                });
            }
            if (rows.length > 0) model.append(rows);
            root.unreadCountChanged(unread);
            if (items.length === 0) errorMsg = "No notifications yet.";
        });
    }

    ListView {
        dataModel: model
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        onTriggered: {
            var d = model.data(indexPath);
            if (d) root.notifOpened(d);
        }
        listItemComponents: [
            ListItemComponent {
            NotificationCell {
                text: ListItemData.text
                time: ListItemData.timeLabel
                unread: ListItemData.unread
            }
            },
            ListItemComponent {
                type: "item"
            NotificationCell {
                text: ListItemData.text
                time: ListItemData.timeLabel
                unread: ListItemData.unread
            }
            }
        ]
    }

    ActivityIndicator {
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
        preferredWidth: 100
        preferredHeight: 100
        running: root.loading && !root.loaded
        visible: running
    }

    Label {
        visible: root.errorMsg.length > 0 && !root.loading
        text: root.errorMsg
        multiline: true
        textStyle.textAlign: TextAlign.Center
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
    }

    onErrorMsgChanged: {
        if (errorMsg.length > 0) fbcore.log("[notifs] " + errorMsg);
    }

    attachedObjects: ArrayDataModel { id: model }
}
