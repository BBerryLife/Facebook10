import bb.cascades 1.0
import "../../../constants.js" as Constants
import "../../.."

Container {
    id: root
    
    property alias header: headerLabel.text
    property alias count: countLabel.text
    property alias friendListObjectName: friendsList.objectName
    
    signal sectionClicked
    
    gestureHandlers: TapHandler {
        onTapped: {
            root.sectionClicked();
        }
    }
    
    attachedObjects: [
        ConstantsManager { id: conMan }
    ]
    
    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }

        Label {
            id: headerLabel
            verticalAlignment: VerticalAlignment.Center
            
            text: "Going"
            
            textStyle{
                color: Color.Black
                fontSize: FontSize.PointValue
                fontSizeValue: Constants.POST_HEADER_NAME_FONT_SIZE
                fontWeight: FontWeight.W500
            }
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }        
        }
            
        verticalAlignment: VerticalAlignment.Center

        Container{
            layout: DockLayout {}
                
            bottomPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
            rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                    
            Label {
                id: countLabel
                text: "5"
                
                textStyle{
                    color: Color.LightGray
                }
            }
        }
        
        ImageView { id: navArrow
            horizontalAlignment: HorizontalAlignment.Right
            verticalAlignment: VerticalAlignment.Center
            
            imageSource: "asset:///images/timeline/timeline_NavArrowRight.png"
        }
    }
    
    Container {
        id: friendsContainer
        visible: friendsList.count > 0
        topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        EventFriendList {
            id: friendsList
        }
        
// Test code for QML previewer
//        layout: StackLayout {
//            orientation: LayoutOrientation.LeftToRight
//        }
//
//        Container{
//            rightPadding: 10   
//            ImageView {
//                minWidth: 80
//                maxWidth: 80
//                
//                minHeight: 80
//                maxHeight: 80
//                
//                leftMargin: 2
//                rightMargin: 2
//                
//                imageSource: "asset:///images/personHuge.png"
//            }
//        }
//        
//        Container{
//            
//            rightPadding: 10   
//            ImageView {
//                minWidth: 80
//                maxWidth: 80
//                
//                minHeight: 80
//                maxHeight: 80
//                
//                leftMargin: 2
//                rightMargin: 2
//                
//                imageSource: "asset:///images/personHuge.png"
//            }
//        }
    }
}
