import bb.cascades 1.0
import "../../constants.js" as Constants
import "../controls"

CustomButton {
	rightMargin: 10
	topPadding: 10
	bottomPadding: 10
	
	imageHeight: imageSource != "" ? 20 : 0
	imageWidth: imageSource != "" ? 25 : 0
	imageTextPadding: imageSource != "" ? 15 : 0
	
	bgNormal: "asset:///images/feed/SendButton.amd"
	bgPressed: "asset:///images/feed/SendButtonPressed.amd"
	
	textOffsetY: -3
	
	textColor: Color.create(Constants.PROFILE_BUTTON_TEXT_COLOR)
	textStyle.fontSize: FontSize.PointValue
	textStyle.fontSizeValue: Constants.PUBLISHER_BAR_FONT_SIZE + 1
	textStyle.fontWeight: FontWeight.W500
}
