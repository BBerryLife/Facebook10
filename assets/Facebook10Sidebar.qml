import bb.cascades 1.4
import "qml/sidebar"

// Thanh bên: dùng SidebarListItem gốc cho từng mục, nền và kích thước theo Sidebar gốc.
Container {
    id: root
    property bool searchEnabled: false
    signal itemSelected(string key)

    background: Color.create("#33384A")
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    layout: StackLayout {}

    attachedObjects: ConstantsManager { id: conMan }

    // QML Cascades không có findChild, nên nhờ C++ đặt biểu tượng cho ImageView con
    function setIcon(item, path) {
        compatibilityManager.setChildImage(item, "imageView", path);
    }

    // chừa chỗ cho thanh jewel phía trên (thanh bên nằm dưới khối trượt)
    Container {
        preferredHeight: conMan.source.getPropertyByName("navigationBarHeight")
        minHeight: conMan.source.getPropertyByName("navigationBarHeight")
        horizontalAlignment: HorizontalAlignment.Fill
    }

    ScrollView {
        scrollViewProperties.scrollMode: ScrollMode.Vertical
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                SidebarListItem {
                    id: itemHome
                    gearVisible: false
                    onCreationCompleted: { setText("Bảng tin"); root.setIcon(itemHome, "asset:///images/sidebar/newsfeedButton.png"); }
                }
                gestureHandlers: TapHandler { onTapped: root.itemSelected("home") }
            }
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                SidebarListItem {
                    id: itemVideos
                    gearVisible: false
                    onCreationCompleted: { setText("Video"); root.setIcon(itemVideos, "asset:///images/sidebar/photosButton.png"); }
                }
                gestureHandlers: TapHandler { onTapped: root.itemSelected("videos") }
            }
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                SidebarListItem {
                    id: itemGroups
                    gearVisible: false
                    onCreationCompleted: { setText("Nhóm của tôi"); root.setIcon(itemGroups, "asset:///images/sidebar/FBGroupSquare.png"); }
                }
                gestureHandlers: TapHandler { onTapped: root.itemSelected("groups") }
            }
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                SidebarListItem {
                    id: itemGroupPosts
                    gearVisible: false
                    onCreationCompleted: { setText("Bài viết từ nhóm"); root.setIcon(itemGroupPosts, "asset:///images/sidebar/eventsButton.png"); }
                }
                gestureHandlers: TapHandler { onTapped: root.itemSelected("groupposts") }
            }
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                SidebarListItem {
                    id: itemSearch
                    gearVisible: false
                    onCreationCompleted: { setText("Tìm kiếm"); root.setIcon(itemSearch, "asset:///images/sidebar/search_icon.png"); }
                }
                gestureHandlers: TapHandler { onTapped: root.itemSelected("search") }
            }
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                SidebarListItem {
                    id: itemMe
                    gearVisible: false
                    onCreationCompleted: { setText("Hồ sơ của tôi"); root.setIcon(itemMe, "asset:///images/sidebar/FBPersonSquare.png"); }
                }
                gestureHandlers: TapHandler { onTapped: root.itemSelected("me") }
            }
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                SidebarListItem {
                    id: itemTools
                    gearVisible: false
                    onCreationCompleted: { setText("Công cụ & cài đặt"); root.setIcon(itemTools, "asset:///images/sidebar/FBBookmarkSettings.png"); }
                }
                gestureHandlers: TapHandler { onTapped: root.itemSelected("tools") }
            }
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                SidebarListItem {
                    id: itemLogout
                    gearVisible: false
                    onCreationCompleted: { setText("Đăng xuất"); root.setIcon(itemLogout, "asset:///images/sidebar/logout_icon.png"); }
                }
                gestureHandlers: TapHandler { onTapped: root.itemSelected("logout") }
            }
        }
    }
}
