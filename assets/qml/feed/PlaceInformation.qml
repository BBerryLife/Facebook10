import bb.cascades 1.0
import "../../constants.js" as Constants

Container {
    property alias name: nameLabel.text
    property alias category: categoryLabel.text
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
        
    ImageView {
        objectName: "mapPlaceOverlayImageView"
        verticalAlignment: VerticalAlignment.Center
        
        minWidth: 80
        maxWidth: 80
        minHeight: 80
        maxHeight: 80
    }
    
    Container {
        verticalAlignment: VerticalAlignment.Center
        translationY: -4
        
        leftMargin: 15
        
        Label {
            id: nameLabel
            
            textStyle.color: Color.create(Constants.TEXT_COLOR)
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: Constants.POST_HEADER_NAME_FONT_SIZE
            textStyle.fontWeight: FontWeight.W500

            bottomMargin: 0
        }
        
        Label {
            id: categoryLabel

            textStyle.color: Color.LightGray
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: Constants.POST_HEADER_NAME_FONT_SIZE

            topMargin: 0
        }
    }
}
