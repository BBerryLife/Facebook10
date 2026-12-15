import bb.cascades 1.0
import "../controls"
import "../.."

CustomContainer {
    id: root
    
    property bool isUser: false
    property bool isTyping: false
    property bool isSending: false
    property bool isFailed: false
    property bool isFlipped: false
    
    property alias text : body.text
    property bool noBubble: false
    
    layout: DockLayout { }
    
    function addBelow(control) {
        container.add(control);
    }
    
    implicitLayoutAnimationsEnabled: false
    
    minHeight: 60
    minWidth: 40
        
	attachedObjects: [
	    ConstantsManager { id: conMan },
        ImagePaintDefinition {
            id: bubble
            imageSource: {
                if(isTyping) {
                    "asset:///images/messages/bubbles/bubble_left_typing.amd"
                } else if (isSending || isFailed) {
                    "asset:///images/messages/bubbles/bubble_right_sending.amd"
                } else if (isUser) {
                    if(!isFlipped) {
                        "asset:///images/messages/bubbles/bubble_right_sent.amd"
                    } else {
                        "asset:///images/messages/bubbles/bubble_left_sent.amd"                    
                    }
                } else {
                    "asset:///images/messages/bubbles/bubble_left_received.amd"
                }
                
            }
        },
        ImagePaintDefinition {
            id: pressedBubble
            imageSource: {
                if(isUser) {
                    "asset:///images/messages/bubbles/bubble_right_clicked.amd"                       
                } else {
                    "asset:///images/messages/bubbles/bubble_left_clicked.amd"   
                }
            }
        }
    ]

	Container {  // Background
        background: root.isClicked ? pressedBubble.imagePaint : bubble.imagePaint
	    verticalAlignment: VerticalAlignment.Fill
	    horizontalAlignment: HorizontalAlignment.Fill
	    
	    visible: !noBubble
	}
	
    Container { id:  container
        verticalAlignment: VerticalAlignment.Center
        leftPadding: root.isUser ^ root.isFlipped ? conMan.source.getPropertyByName("defaultMediumPadding") : conMan.source.getPropertyByName("defaultLargePadding")
        rightPadding: root.isUser ^ root.isFlipped ? conMan.source.getPropertyByName("defaultLargePadding") : conMan.source.getPropertyByName("defaultMediumPadding")
        
        topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")

        implicitLayoutAnimationsEnabled: false

        Label {
            id: body
            objectName: "bodyText"
            visible : body.text.length > 0
            multiline: true
            translationY: -2
            
            implicitLayoutAnimationsEnabled:  false
            content.flags: TextContentFlag.Emoticons
            textStyle {
                fontSize: FontSize.PointValue
                fontSizeValue: 7
                fontWeight: FontWeight.W400
                color: root.isTyping ? Color.Gray : Color.Black
            }
        }
    }
}
