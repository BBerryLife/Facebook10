import bb.cascades 1.0
import "../../constants.js" as Constants

Container {
    property variant textHighlightColor: Color.White
    property variant backgroundColor: Color.White
    property variant backgroundHighlightColor: Color.create(Constants.LIST_CELL_BACKGROUND_HIGHLIGHT)
    property string extra
    property variant valueFontColor: extra == "" ? Color.create(Constants.ABOUT_ITEM_VALUE_UNCLICKABLE_COLOR) : Color.create(Constants.ABOUT_ITEM_VALUE_CLICKABLE_COLOR)
    
    signal onClicked(string extra)
    
    background: backgroundColor
    property alias type: typeLabel.text;
    property alias value: valueLabel.text;

    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        topPadding: 32
        bottomPadding: topPadding
        leftPadding: 24
        rightPadding: leftPadding
        Label {
            id: typeLabel
            text: "Type"
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: Constants.ABOUT_ITEM_FONT_SIZE
            textStyle.fontWeight: FontWeight.W500
            textStyle.color: Color.create(Constants.ABOUT_ITEM_NAME_COLOR)
        }
        Label {
            id: valueLabel
            text: "Value"
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
            textStyle.textAlign: TextAlign.Right
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: Constants.ABOUT_ITEM_FONT_SIZE
            textStyle.fontWeight: FontWeight.W500
            textStyle.color: valueFontColor
            
        }
        
    }
    Container {
        preferredHeight: 2.0
        background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
        horizontalAlignment: HorizontalAlignment.Fill
    }
    
    property bool clicked: false
    onTouch: {
        if (event.isDown()) {
            background = backgroundHighlightColor;
            typeLabel.textStyle.color = textHighlightColor;
            valueLabel.textStyle.color = textHighlightColor;
            clicked = true
        } else if (event.isUp()) {
            background = backgroundColor;
            typeLabel.textStyle.color = Color.create(Constants.ABOUT_ITEM_NAME_COLOR);
            valueLabel.textStyle.color = valueFontColor;
            if (clicked == true) onClicked(extra);
            clicked = false
        } else if (event.isCancel()) {
            background = backgroundColor;
            typeLabel.textStyle.color = Color.create(Constants.ABOUT_ITEM_NAME_COLOR);
            valueLabel.textStyle.color = valueFontColor;
            clicked = false
        }
    }
}