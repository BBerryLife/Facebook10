import bb.cascades 1.4
import "qml/groups"
import "fb10api.js" as Api

// Danh sách nhóm của bạn: dùng GroupConnectionListItem gốc, chạm để mở trang nhóm.
Container {
    id: root
    signal groupRequested(variant group)
    signal sessionLost()

    property bool loading: false
    property bool loaded: false
    property string errorMsg: ""

    layout: DockLayout {}
    background: Color.White
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill

    function reset() {
        model.clear();
        loaded = false; loading = false; errorMsg = "";
    }

    function load(mode) {
        if (loading) return;
        loading = true; errorMsg = "";
        var path = (mode === "refresh") ? "/api/groups?refresh=1&fast=1&batch=10" : "/api/groups?fast=1&batch=10";
        Api.get(fbcore.port, path, function(r, s) {
            loading = false;
            if (!r || !r.ok) {
                errorMsg = (r && r.error) ? r.error : ("Could not load groups (HTTP " + s + ").");
                return;
            }
            loaded = true;
            model.clear();
            var groups = r.groups ? r.groups : [];
            var rows = [];
            for (var i = 0; i < groups.length; i++) {
                var g = groups[i];
                if (!g) continue;
                rows.push({
                    "name": g.name ? g.name : "Group",
                    "url": g.url ? g.url : "",
                    "gid": g.id ? ("" + g.id) : "",
                    "subtitle": g.subtitle ? ("" + g.subtitle).replace("Hoạt động", "Active") : ""
                });
            }
            if (rows.length > 0) model.append(rows);
            else errorMsg = "No groups yet (or the list could not be fetched).";
        });
    }

    ListView {
        dataModel: model
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        listItemComponents: [
            ListItemComponent {
                GroupConnectionListItem {
                    text: ListItemData.name
                }
            },
            ListItemComponent {
                type: "item"
                GroupConnectionListItem {
                    text: ListItemData.name
                }
            }
        ]
        onTriggered: {
            var d = model.data(indexPath);
            if (d) root.groupRequested({ "name": d.name, "url": d.url, "id": d.gid, "subtitle": d.subtitle });
        }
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
        if (errorMsg.length > 0) fbcore.log("[groups] " + errorMsg);
    }

    attachedObjects: ArrayDataModel { id: model }
}
