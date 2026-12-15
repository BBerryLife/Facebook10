import bb.cascades 1.0
import "../controls"
import "../../constants.js" as Constants
import "../.."

CustomContainer {
    id: root
    
    property alias text: item.text
    property alias selected: checkmark.visible
    
    attachedObjects: ConstantsManager { id: conMan }
    
    onCreationCompleted: {
        compatibilityManager.setFocusable(root, true);
    }
    
    minHeight:       conMan.source.getPropertyByName("composerItemHeight")
    preferredHeight: conMan.source.getPropertyByName("composerItemHeight")
    maxHeight:       conMan.source.getPropertyByName("composerItemHeight")
    
    background: isClicked ? Color.create(Constants.LIST_CELL_BACKGROUND_HIGHLIGHT) : Color.Transparent
    
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Center
    
    layout: DockLayout {
        
    }
    Container {
        leftPadding: 25
        rightPadding: 25
        topPadding: 25
        bottomPadding: 25
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        CustomLabel {
            id: item
            textStyle.fontWeight: FontWeight.W500
            textStyle.color: root.isClicked ? Color.White : Color.create(Constants.DARK_DESCRIPTION_TEXT_COLOR)
            shadowOffset: 2
            shadowColor: Color.White
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
        
        ImageView { id: checkmark
            imageSource: "asset:///images/checkmark.png"
            preferredWidth: conMan.source.getPropertyByName("defaultCheckmarkSize")
            preferredHeight: conMan.source.getPropertyByName("defaultCheckmarkSize")
        }
    }
    Container {
        id: bottomDivider
        
        preferredHeight: 1
        minHeight: 1
        maxHeight: 1
        
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Bottom
        
        background: Color.create(Constants.LIST_DIVIDER_COLOR)
    }
}
