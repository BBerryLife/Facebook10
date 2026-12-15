import bb.cascades 1.0
import "../../.."
import "../../controls"
import "../../feed"

Container {
    id: bar
    
    attachedObjects: [
        ConstantsManager { id: conMan }
    ]
    
    property bool isHost: false
    property bool replied: false
    property int rsvp: 1
    
    property bool canDecline: true
    property bool canInviteFriends: true
    
    property bool isGroupEvent: false
    
    signal statusClicked
    signal buttonClicked (int index)
    
    layout: DockLayout {}
    
    background: Color.Transparent
    clipContentToBounds: false
    
    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        CustomButton {
            id: button1
            visible: !root.isHost
            title: {
                if(root.replied) {
                    switch(root.rsvp) {
                        case 1:
                            qsTrId("going");
                            break;
                        case 2:
                            qsTrId("maybe");
                            break;
                        case 3:
                            qsTrId("not_going_rsvp");
                            break;
                    }
                } else {
                    qsTrId("join")
                } 
            }
            textColor: Color.create("#566073")
            shadowColor: Color.White
            shadowOffset: 2
            bgNormal: "asset:///images/publisher/publisherBar_Button_Background_Normal@2x.png"
            bgPressed: "asset:///images/publisher/publisherBar_Button_Background_highlighted@2x.png"
            
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight");
            textOffsetY: -1
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 7
            textStyle.fontWeight: FontWeight.W500
            
            onClicked: {
                bar.buttonClicked(0);
            }
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
        ImageView {
            imageSource: "asset:///images/publisher/publisherBar_Button_Separator@2x.png"
            leftMargin: 0
            rightMargin: 0
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
            visible: button1.visible
        }
        CustomButton {
            id: button2
            title: root.replied ? qsTrId("post") : qsTrId("maybe")
            textColor: Color.create("#566073")
            shadowColor: Color.White
            shadowOffset: 2
            bgNormal: "asset:///images/publisher/publisherBar_Button_Background_Normal@2x.png"
            bgPressed: "asset:///images/publisher/publisherBar_Button_Background_highlighted@2x.png"
            
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
            textOffsetY: -1
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 7
            textStyle.fontWeight: FontWeight.W500
            
            visible: !root.replied || root.rsvp != 3
            
            onClicked: {
                if(root.replied) {
                    bar.statusClicked();
                } else {
                    bar.buttonClicked(1);
                }
            }
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
        ImageView {
            imageSource: "asset:///images/publisher/publisherBar_Button_Separator@2x.png"
            leftMargin: 0
            rightMargin: 0
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
            visible: button2.visible && button3.visible
        }
        CustomButton {
            id: button3
            title: root.replied ? (isGroupEvent ? qsTrId("invite_members") : qsTrId("invite_friends")) : qsTrId("decline")
            textColor: Color.create("#566073")
            shadowColor: Color.White
            shadowOffset: 2
            bgNormal: "asset:///images/publisher/publisherBar_Button_Background_Normal@2x.png"
            bgPressed: "asset:///images/publisher/publisherBar_Button_Background_highlighted@2x.png"
            
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
            textOffsetY: -1
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 7
            textStyle.fontWeight: FontWeight.W500
            
            visible: root.canDecline && (root.canInviteFriends || !root.replied) 
            
            onClicked: {
                bar.buttonClicked(2);
            }
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
    }
    
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Top
        background: imagePaint.imagePaint
        preferredHeight: 6
        translationY: conMan.source.getPropertyByName("publisherBarHeight")
        attachedObjects: [
            ImagePaintDefinition {
                id: imagePaint
                imageSource: "asset:///images/publisher/shadow.png"
                repeatPattern: RepeatPattern.X
            }
        ]
    }
}
