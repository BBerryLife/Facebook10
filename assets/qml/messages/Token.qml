import bb.cascades 1.0
import "../controls"
import "../.."

Container { id: root
    property alias text: label.text
    property variant tokenId : ""

    signal remove

    function placeFocus() {
        textArea.requestFocus();
    }

    onRemove: {
        console.log("should remove");
    }
    layout: DockLayout { }
    Container {
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Center
        layout: DockLayout { }
        background: bg.imagePaint
        leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")

        CustomLabel {
            id: label
            textColor: textArea.focused ? Color.White : Color.create("#15181e")
            shadowColor: Color.create("#88ffffff")
            shadowOffset: textArea.focused ? 0 : 2
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 7.5
            textStyle.fontWeight: FontWeight.W400
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Center
        }
        attachedObjects: LayoutUpdateHandler {
            id: tokenLayoutUpdateHandler
        }
    }
    Container {
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Center
        maxWidth: tokenLayoutUpdateHandler.layoutFrame.width;
        TextArea {
            // This text area is used so that when the user hits backspace it will give it focus.
            // Moreover when it is 0 and focused the token will look selected by turning dark blue.
            // Then when they hit backspace again it will cause us to delete this token by emitting a signal.
            // Hitting any other keys will reset this to any character in this case 0. Which will not delete it.
            id: textArea
            text: "0"
            opacity: 0
            topPadding: 0
            bottomPadding: 0
            leftPadding: 0
            rightPadding: 0
            editable: root.enabled
            onTextChanging: {
                if (text.length == 0) {
                    root.remove();
                } else {
                    text = "0";
                }
            }
        }
    }
    attachedObjects: [
        ConstantsManager { id: conMan },
        ImagePaintDefinition {
            id: bg
            imageSource: textArea.focused ? "asset:///images/messages/new_message_token_pressed.amd" : 
                                            "asset:///images/messages/new_message_token.amd"
        }
    ]
}