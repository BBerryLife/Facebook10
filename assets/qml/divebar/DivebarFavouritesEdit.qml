import bb.cascades 1.0
import "../sidebar"

Container {
    id: sidebarContainer
    background: Color.create("#33384A")
    SidebarSearchBar {
        hintText: "Hello"
        searchEnabled: true
    }

    Container {
        layout : DockLayout { }
        ListView {
            id: friendsList
            objectName: "friendsList"
            layout: StackListLayout {
                headerMode: ListHeaderMode.None
            }
            onEnabledChanged: {
                searchBar.allowFocus = enabled;
            }
            onTouch: {
                if (event.touchType == TouchType.Up) {
                    searchBar.loseFocus();
                    overlay.opacity = 0.0;
                    overlay.touchPropagationMode = TouchPropagationMode.None;
                }
            }
        }
        Container {
            attachedObjects: ImagePaintDefinition {
                property string l2r: "asset:///images/sidebar/shadow_l2r.png"
                property string r2l: "asset:///images/sidebar/shadow_r2l.png"
                id: shadow
                imageSource: isDivebar ? l2r : r2l
                repeatPattern: RepeatPattern.Y
            }
            minWidth: 3
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: isDivebar ? HorizontalAlignment.Left : HorizontalAlignment.Right
            background: shadow.imagePaint
        }
        
        Container {
            id: overlay
            touchPropagationMode: TouchPropagationMode.None
            opacity: 0.0
            background: Color.Black
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            visible: true
        }
        
        Container {
            id: searchResults
            visible: false
        }
    }
}
