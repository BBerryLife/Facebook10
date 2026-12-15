import bb.cascades 1.0
import "../.."

Container { id: emojiTabButton
    property alias imageSource: button.defaultImageSource
    property string sourceDirectory: ""
    property bool selected: false
    
    signal emojiTabClicked(string tabName);

    topPadding: conMan.source.getPropertyByName("emojiTabButtonTopBottomPadding")
    bottomPadding: conMan.source.getPropertyByName("emojiTabButtonTopBottomPadding")
    leftMargin: conMan.source.getPropertyByName("defaultXSmallPadding")
    rightMargin: conMan.source.getPropertyByName("defaultXSmallPadding")
    background: selected?  colors.selectedColor : colors.defaultColor

    layoutProperties: StackLayoutProperties {
        spaceQuota: 1.0
    }
    
    onCreationCompleted: {
        compatibilityManager.setFocusable(emojiTabButton, true);
    }
    
    gestureHandlers: [
        TapHandler {
            onTapped: {
                emojiTabButton.requestFocus();
                emojiTabButton.emojiTabClicked(sourceDirectory);
            }
        }
    ]
    
    ImageButton { id: button
        minWidth: conMan.source.getPropertyByName("emojiTabIconButtonImageSize")
        minHeight: conMan.source.getPropertyByName("emojiTabIconButtonImageSize")
        horizontalAlignment: HorizontalAlignment.Center
        pressedImageSource: defaultImageSource
        
        onCreationCompleted: {
            compatibilityManager.setFocusable(button, false);
        }
        
        touchPropagationMode: TouchPropagationMode.PassThrough
    }
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        QtObject { id: colors
            property variant selectedColor: Color.create("#415f9f")
            property variant defaultColor: Color.create("#ff333333")
        }
    ]
}
