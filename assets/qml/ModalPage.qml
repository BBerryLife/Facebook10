import bb.cascades 1.0
import "navigation"
import "controls"
import "sidebar"

Page {
    id: page
    
    property bool blackout: false
    property alias contentBackground: content.background
    
    function setNestedContent(container) {
        content.removeAll();
        content.add(container);
        navigationBar.populateNavigation(container);
    }
    
    function setNavigationRight(control) {
        navigationBar.setNavigationRight(control);
    }
    
    function setNavigationLeft(control) {
        navigationBar.setNavigationLeft(control);
    }
    
    function setNavigationCenter(control) {
        navigationBar.setNavigationCenter(control);
    }
    
    function setTopNavigationVisibility(visible) {
        navigationBar.visible = visible;
    }
    
    function setBottomNavigationVisibility(visible) {
        //TODO: Implement...
    }
    
    Container {
        objectName: "root"
        layout: DockLayout {
            
        }
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        background: Color.Black

        ActivityIndicator {
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Center
            visible: blackout
            running: blackout
            
            preferredHeight: 100
            preferredWidth: 100
        }

        Container {
            id: middle
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            opacity: blackout ? 0.0 : 1.0
            
            background: Color.Black

            // Place holder navigation bar
            NavigationBar {
                id: navigationBar
                modal: true

                onHeightChanged: {
                    Qt.navigationHeight = height   
                }
            }
            
            Container { id: content
                background: Color.White
                layout: DockLayout {
                    
                }
                
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1.0
                }


                verticalAlignment: VerticalAlignment.Fill
                horizontalAlignment: HorizontalAlignment.Fill
            }
        }
    }
}
