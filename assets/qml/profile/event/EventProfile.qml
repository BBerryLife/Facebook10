import bb.cascades 1.0
import "../../.."
import "../../controls"
import "../../publisher"
import "../../../constants.js" as Constants

Container {
    id: root
    
    property string name: ""
	property bool hasProfilePicture: false
    property int privacy: 0
    property string host: ""
    
    property bool isHost: false
    property bool replied: false
    property int rsvp: 1
    property bool canInviteFriends: false
    property bool canDecline: true
    property bool hideGuestList: false
    
    property bool isGroupEvent: false
    
    property alias when: eventDetails.when
    property alias where: eventDetails.where
    property alias details: eventDetails.details
    
    property alias goingCount: guestsSection.goingCount
    property alias maybeCount: guestsSection.maybeCount
    property alias invitedCount: guestsSection.invitedCount
    
    property real containerWidth: dd.screenWidth
    
    property real longitude: 360
    property real latitude: 360
    
    signal buttonClicked(int index)
	signal statusClicked

    signal guestSectionClicked(int index)
    
    signal mapClicked
    signal navClicked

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
        },
        ConstantsManager { id: conMan }
    ]
    
    background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
    horizontalAlignment: HorizontalAlignment.Fill
    
    minWidth:       containerWidth
    preferredWidth: containerWidth
    maxWidth:       containerWidth

    EventProfileHeader {
        id: profileHeader
        name: root.name
    }
    
    EventButtonBar {
        id: buttonBar
        
        isHost: root.isHost
        replied: root.replied
        rsvp: root.rsvp
        canInviteFriends: root.canInviteFriends
        canDecline: root.canDecline
        
        isGroupEvent: root.isGroupEvent
        
        onButtonClicked: {
            root.buttonClicked(index);
        }
        
        onStatusClicked: {
            root.statusClicked();
        }
    }
    
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        
        background: imagePaint.imagePaint
        preferredHeight: 6
        attachedObjects: [
            ImagePaintDefinition {
                id: imagePaint
                imageSource: "asset:///images/publisher/shadow.png"
                repeatPattern: RepeatPattern.X
            }
        ]
    }
    
    EventDetails {
        id: eventDetails 
        
        topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        
        host: root.host
        privacy: root.privacy
        
        longitude: root.longitude
        latitude: root.latitude
        
        onMapClicked: {
            root.mapClicked();
        }
        
        onNavClicked: {
            root.navClicked();
        }
    }

    EventGuests {
        id: guestsSection
        visible: !hideGuestList
        
        implicitLayoutAnimationsEnabled: false
        
        onSectionClicked: {
            root.guestSectionClicked(index);
        }
    }
}

