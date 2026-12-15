import bb.cascades 1.0
import "../.."
import "../controls"
import "../../constants.js" as Constants

CustomContainer {
    id: customContainer
    attachedObjects: [
        TextStyleDefinition {
            id: loadMoreStyle
            color: Color.Black
            fontWeight: FontWeight.W500
            fontSize: FontSize.PointValue
            fontSizeValue: Constants.COMMENT_LOAD_MORE_FONT_SIZE
        }
    ]
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }

    function showLoading() {
        activityIndicator.start();
    }
    
    function hideLoading() {
        activityIndicator.stop();
    }

    minHeight: 70
    preferredHeight: 70
    maxHeight: 70

    Container {
    	verticalAlignment: VerticalAlignment.Center
    	
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }

        layout: DockLayout {
        }
        
        Container {
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            
            leftMargin: 0
            visible: !activityIndicator.running
    
            Label {
                id: loadMoreLabel
                textStyle.base: loadMoreStyle.style
                multiline: true
                verticalAlignment: VerticalAlignment.Center
                horizontalAlignment: HorizontalAlignment.Left
                text: qsTrId("view_previous_commentsu2026")
                leftMargin: 10
            }
            
        }
        
        ActivityIndicator {
            id: activityIndicator
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Center
            
            visible: running
        }
    }
    
    onCreationCompleted: {
        compatibilityManager.setFocusable(customContainer,true);
        compatibilityManager.setNavigationRightAllowed(customContainer,false);
        compatibilityManager.setNavigationLeftAllowed(customContainer,false);
    }
}

