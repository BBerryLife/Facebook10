import bb.cascades 1.4
import "fb10api.js" as Api

// Khung chính tạm thời (bước 2a): đăng nhập bằng UI gốc.
// Menu vuốt từ cạnh trên xuống: công cụ, xuất log, lưu mẫu API, cài đặt luồng đăng nhập.
Page {
    id: page
    property bool statusKnown: false
    property bool loggedIn: false
    property string loginFlow: "ios"
    property bool toolsOpen: false

    Menu.definition: MenuDefinition {
        settingsAction: SettingsActionItem {
            onTriggered: toolsSheet.open()
        }
        actions: [
            ActionItem {
                title: "Xuất log"
                onTriggered: { toolsSheet.open(); tools.doExport(); }
            },
            ActionItem {
                title: "Lưu mẫu API"
                onTriggered: { toolsSheet.open(); tools.saveSamples(); }
            },
            ActionItem {
                title: "Khởi động lại fbcore"
                onTriggered: fbcore.restart()
            }
        ]
    }

    function refresh() {
        Api.get(fbcore.port, "/api/status", function(r, s) {
            if (r) {
                page.statusKnown = true;
                page.loggedIn = !!r.logged_in;
            }
        });
    }

    function pollTick() {
        if (fbcore.state == "running") {
            page.refresh();
            if (page.toolsOpen) tools.probe();
        }
    }

    Container {
        layout: DockLayout {}

        Facebook10Login {
            id: login
            visible: page.statusKnown && !page.loggedIn
            loginFlow: page.loginFlow
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            onLoggedIn: page.refresh()
        }

        Container {
            visible: page.loggedIn
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Center
            leftPadding: 40
            rightPadding: 40
            Label {
                text: "Đã đăng nhập thành công."
                textStyle.fontWeight: FontWeight.Bold
                horizontalAlignment: HorizontalAlignment.Center
            }
            Label {
                text: "Giao diện News Feed sẽ được dựng ở bước 2b. Vuốt từ cạnh trên màn hình xuống để mở menu (xuất log, lưu mẫu API)."
                multiline: true
                horizontalAlignment: HorizontalAlignment.Center
            }
        }

        Label {
            visible: !page.statusKnown
            text: "Đang khởi động lõi fbcore... (" + fbcore.state + ")"
            horizontalAlignment: HorizontalAlignment.Center
            verticalAlignment: VerticalAlignment.Center
            multiline: true
        }
    }

    attachedObjects: [
        Sheet {
            id: toolsSheet
            onOpened: { page.toolsOpen = true; tools.probe(); }
            onClosed: page.toolsOpen = false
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
                    loginFlow: page.loginFlow
                    onFlowSelected: page.loginFlow = flow
                }
            }
        }
    ]

    onCreationCompleted: {
        fbcore.tick.connect(page.pollTick);
        page.pollTick();
    }
}
