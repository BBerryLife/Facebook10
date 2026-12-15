import bb.cascades 1.0

import "../.."

Container { id: root
    property alias type: typeLabel.text
    property alias value: valueLabel.text
    
    attachedObjects: ConstantsManager { id: conMan }
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    topPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    
    minHeight:       conMan.source.getPropertyByName("defaultTextItemHeight")
    preferredHeight: conMan.source.getPropertyByName("defaultTextItemHeight")
    maxHeight:       conMan.source.getPropertyByName("defaultTextItemHeight")
    
    Label {
        id: typeLabel
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }

		verticalAlignment: VerticalAlignment.Center

        text: "{title}"
        textStyle.fontSize: FontSize.PointValue
        textStyle.fontSizeValue: 7
        textStyle.color: Color.Gray
        textStyle.fontWeight: FontWeight.Normal
        
        bottomMargin: 0
    }
    
    Label {
        id: valueLabel
        
        verticalAlignment: VerticalAlignment.Center
        
        text: "{description}"
        textStyle.fontSize: FontSize.PointValue
        textStyle.fontSizeValue: 7
        textStyle.color: Color.Black
        textStyle.fontWeight: FontWeight.W500
        
        topMargin: 0
    }
}
