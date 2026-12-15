import bb.cascades 1.0
import "../../controls"
import "../../../constants.js" as Constants

CustomButton {
    id: root
    
    property bool replied: false
    
    horizontalAlignment: HorizontalAlignment.Fill
    textColor: Color.create(Constants.PROFILE_BUTTON_TEXT_COLOR)

    bgNormal: replied ? "asset:///images/feed/SendButton.amd" : "asset:///images/navigation/bar_button.amd"
    bgPressed: replied ? "asset:///images/feed/SendButtonPressed.amd" : "asset:///images/navigation/bar_button_pressed.amd"

    textOffsetY: -3

    textStyle.color: root.replied ? Color.create(Constants.TIMELINE_PUBLISHER_BAR_TEXT_COLOR) : Color.White
    textStyle.fontSize: FontSize.PointValue
    textStyle.fontSizeValue: 6
    textStyle.fontWeight: FontWeight.W500
}
