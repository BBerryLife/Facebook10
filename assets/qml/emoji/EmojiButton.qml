import bb.cascades 1.0
import "../.."

Container { id: emojiButton
    property string chars: ""
    property alias imageSource: image.imageSource
    property real buttonWidth: conMan.source.getPropertyByName("emojiButtonSize")
    property real buttonHeight: conMan.source.getPropertyByName("emojiButtonSize")
    
    layout: DockLayout {}
    minWidth: buttonWidth
    maxWidth: buttonWidth
    minHeight: buttonHeight
    maxHeight: buttonHeight
    
    signal tapped(string chars)
    
    onCreationCompleted: {
        compatibilityManager.setFocusable(emojiButton, true);
    }
    
    ImageView { id: image
        minWidth: conMan.source.getPropertyByName("emojiButtonIconSize")
        maxWidth: conMan.source.getPropertyByName("emojiButtonIconSize")
        minHeight: conMan.source.getPropertyByName("emojiButtonIconSize")
        maxHeight: conMan.source.getPropertyByName("emojiButtonIconSize")
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Center
    }

    gestureHandlers: [
        TapHandler {
            onTapped: {
                emojiButton.tapped(emojiButton.chars)
            }
        }
    ]

    attachedObjects: ConstantsManager { id: conMan }
}