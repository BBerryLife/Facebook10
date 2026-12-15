import bb.cascades 1.0
import "../../constants.js" as Constants
import "../.."

Container { id: root
    attachedObjects: [
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
        }
    ]

    property real containerWidth: dd.screenWidth

    property alias showMembers: membersListItem.visible
    property alias membersText: membersListItem.text
    
    property alias showPhotos: photosListItem.visible
    property alias photosText: photosListItem.text 
    
    property alias showEvents: eventsListItem.visible
    property alias showDocs: docsListItem.visible
    
    signal membersClicked
    signal photosClicked
    signal eventsClicked
    signal docsClicked
    
    background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
    horizontalAlignment: HorizontalAlignment.Fill
    
    minWidth:       containerWidth
    preferredWidth: containerWidth
    maxWidth:       containerWidth

    topPadding: 20
    bottomPadding: 20
    leftPadding: 20
    rightPadding: 20
    
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
    
        leftPadding: 1
        topPadding: 1
        rightPadding: 1
        
        background: Color.LightGray
        
        GroupConnectionListItem {
            id: membersListItem
            visible: false
            onClicked: {
                root.membersClicked();
            }
        }
        
        GroupConnectionListItem {
            id: photosListItem
            visible: false
            onClicked: {
                root.photosClicked();
            }
        }
        
        GroupConnectionListItem {
            id: eventsListItem
            text: qsTrId("upcoming_events")
            
            onClicked: {
                root.eventsClicked();
            }
        }
        
        GroupConnectionListItem {
            id: docsListItem
            text: qsTrId("docs")
            
            onClicked: {
                root.docsClicked();
            }
        }   
    }
}
