import bb.cascades 1.0
import "../controls"

CustomButton {
    bgNormal: "asset:///images/composer/button.amd"
    bgPressed: "asset:///images/composer/button_pressed.amd"
    
    textColor: Color.create("#6d8099");
    shadowColor: Color.White
    
    shadowOffset: 1
    textOffsetY: -2
    
    paddingLeft: 25
    paddingRight: 25
    paddingTop: 15
    paddingBottom: 15
    
    textStyle.fontSize : FontSize.PointValue
    textStyle.fontSizeValue : 8
    textStyle.fontWeight: FontWeight.W500
}
