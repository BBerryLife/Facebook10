import bb.cascades 1.0
import "../controls"

CustomButton {
    bgNormal: "asset:///images/login/login_button.amd"
    bgPressed: "asset:///images/login/login_button_pressed.amd"
    textColor: Color.create("#555555")
    shadowColor: Color.White
    
    forceShadow: true
    shadowOffset: -1
    textOffsetY: -2
    paddingLeft: 25
    paddingRight: 25
    paddingTop: 15
    paddingBottom: 15
    textStyle.fontSize: FontSize.PointValue
    textStyle.fontSizeValue: 8
    textStyle.fontWeight: FontWeight.W500
    title: qsTrId("sign_in");
}
