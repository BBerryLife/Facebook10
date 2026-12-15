import bb.cascades 1.0
import "../../.."

Container {
    id: root
    
    property alias name: nameLabel.text
    property alias privacyHost: privacyHostLabel.text 

    property alias isUpdating: eventButtonBar.isUpdating

    property alias isHost: eventButtonBar.isHost
    property alias replied: eventButtonBar.replied
    property alias rsvp: eventButtonBar.rsvp
    property alias canInviteFriends: eventButtonBar.canInviteFriends
    property alias canDecline: eventButtonBar.canDecline

    property alias isGroupEvent: eventButtonBar.isGroupEvent

	property real containerWidth: dd.screenWidth

    signal buttonClicked(int index)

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

    minWidth:       containerWidth
    preferredWidth: containerWidth
    maxWidth:       containerWidth

    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }

    leftPadding: 20
    topPadding: 20
    rightPadding: 20
    
    ImageView {
        objectName: "headerImageView"
        
        minWidth: 180
        preferredWidth: 180
        maxWidth: 180

        minHeight: 180
        preferredHeight: 180
        maxHeight: 180

        imageSource: "asset:///images/events/eventplaceholder.png"
        scalingMethod: ScalingMethod.AspectFill
    }
    
    Container {
        leftMargin: 15
        translationY: -5
        
        Label {
            id: nameLabel
            multiline: true
            
            textStyle.color: Color.Black
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 9
            textStyle.fontWeight: FontWeight.W500
            
            bottomMargin: 0
        }
        
        Label {
            id: privacyHostLabel
            objectName: "privacyHostLabel"
            
            topMargin: 0
            
            multiline: true
            
            textStyle.color: Color.Gray
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 7
        }
        
        EventButtonBar {
            id: eventButtonBar
            
            onButtonClicked: {
                root.buttonClicked(index);
            }
        }
    }
}
