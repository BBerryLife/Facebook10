import bb.cascades 1.0
import "../.."

Container { id: root

    signal emojiTapped(string chars);
    
    attachedObjects: ConstantsManager { id: conMan }
    
    topPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
    
    background: Color.create("#ff181818")

    Container { id: emojiTabsContainer; objectName: "emojiTabsContainer"
        horizontalAlignment: HorizontalAlignment.Fill
        implicitLayoutAnimationsEnabled: false
        layout: StackLayout {}
    }
    Container {
        background: Color.Gray
        horizontalAlignment: HorizontalAlignment.Fill
        minHeight: 2
        preferredHeight: 2
    }
    Container {  objectName: "emojiTabButtonsContainer"
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        horizontalAlignment: HorizontalAlignment.Center
    }
}
