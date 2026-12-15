import bb.cascades 1.0
import "../../constants.js" as Constants
import "../controls"
import "../.."

CustomContainer {
    property alias text: connectionLabel.text
    
    attachedObjects: ConstantsManager { id: conMan }
    
    background: isClicked ? Color.create(Constants.GROUP_INFO_HIGHLIGHT_COLOR) : Color.White
    
    minHeight:       conMan.source.getPropertyByName("defaultTextItemHeight");
    preferredHeight: conMan.source.getPropertyByName("defaultTextItemHeight");
    maxHeight:       conMan.source.getPropertyByName("defaultTextItemHeight");
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    layout: DockLayout {
    }

    Container {
        verticalAlignment: VerticalAlignment.Center
        leftPadding: 20
    
        Label {
            id: connectionLabel
            verticalAlignment: VerticalAlignment.Center
            
            textStyle.color: Color.create(Constants.PUBLISHER_BAR_TEXT_COLOR)
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: Constants.PUBLISHER_BAR_FONT_SIZE + 1
            textStyle.fontWeight: FontWeight.W500
        }
    }
    
    Container {
        minHeight: 1
        preferredHeight: 1
        maxHeight: 1
        
        background: Color.LightGray
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Bottom
    }
}