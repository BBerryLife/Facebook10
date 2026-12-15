import bb.cascades 1.0
import "../.."
import "../controls"

Container {
    id: bar
    
    layout: StackLayout {
        orientation: LayoutOrientation.RightToLeft
    }
    
    // Default values
    property variant navigationLeft : null
    property variant navigationCenter : null
    property variant navigationRight : null
    
    property variant navigationLeftModal : null
    property variant navigationCenterModal : null
    property variant navigationRightModal : null
    
    property bool modal : false
    
    signal heightChanged(int height)
    

    function populateNavigation(container) {
        if (container.navigationRight != null) {
            container.navigationRight.horizontalAlignment = HorizontalAlignment.Right;
        }
        
        if (container.navigationCenter != null) {
            container.navigationCenter.horizontalAlignment = HorizontalAlignment.Center;
        }
        
        if (modal) {
            if (container.navigationRightModal != null) {
                container.navigationRightModal.horizontalAlignment = HorizontalAlignment.Right;
            }
            
            if (container.navigationCenterModal != null) {
                container.navigationCenterModal.horizontalAlignment = HorizontalAlignment.Center;
            }
            setItem(left,   [container.navigationLeftModal,   container.navigationLeft,   bar.navigationLeft]);
            setItem(right,  [container.navigationRightModal,  container.navigationRight,  bar.navigationRight]);
            setItem(center, [container.navigationCenterModal, container.navigationCenter, bar.navigationCenter]);
        } else {
            setItem(left,   [container.navigationLeft,   bar.navigationLeft]);
            setItem(right,  [container.navigationRight,  bar.navigationRight]);
            setItem(center, [container.navigationCenter, bar.navigationCenter]);   
        }
    }
    
    function setNavigationRight(control) {
        if (control != null) {
            control.horizontalAlignment = HorizontalAlignment.Right;
        }
        setItem(right, [control,  bar.navigationRight]);
    }
    
    function setNavigationLeft(control) {
        if (control != null) {
            control.horizontalAlignment = HorizontalAlignment.Left;
        }
        setItem(left, [control, bar.navigationLeft]);
    }
    
    function setNavigationCenter(control) {
        if (control != null) {
            control.horizontalAlignment = HorizontalAlignment.Center;
        }
        setItem(center, [control, bar.navigationCenter]);
    }
    
    function setItem(container, targetList) {
        for (var i = 0; i < targetList.length; i++) {
            var control = targetList[i];
            if (control && control != null) {
                if (container.count() == 0) {
                    container.add(control);
                } else {
                    container.replace(0, control);
                }
                return;
            }
        }
    }

    // Min width is used when opening the sidebar
    minWidth: 0
    minHeight: conMan.source.getPropertyByName("navigationBarHeight")
    maxHeight: conMan.source.getPropertyByName("navigationBarHeight")

    rightPadding: 15
    leftPadding: 15
    
    horizontalAlignment: HorizontalAlignment.Fill
    background: background.imagePaint
  
  
    Container {
        id : right   
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Right
        leftPadding: 10
        minWidth: 150
    }
    
    Container {
        id : center
        layoutProperties: StackLayoutProperties{
            spaceQuota: 1.0       
        }
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Center
    }
    
    Container {
        id: left
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Left
        rightPadding: 10
        minWidth: 150
    }
  
  
    attachedObjects: [
        ImagePaintDefinition {
            id: background
            repeatPattern: RepeatPattern.Fill
            imageSource: "asset:///images/navigation/nav_background.amd"
        },
        LayoutUpdateHandler {
            onLayoutFrameChanged: {
                bar.heightChanged(layoutFrame.height);   
            }
        },
        ConstantsManager {  id: conMan  }
    ]
}
