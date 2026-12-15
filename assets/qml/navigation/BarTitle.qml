import bb.cascades 1.0
import "../controls"

CustomLabel {
    id: titleLabel
    
    property int textSize: 10

    textColor: Color.White
    shadowColor: Color.Black
    shadowOffset: 1

    horizontalAlignment: HorizontalAlignment.Center
    textStyle.fontWeight: FontWeight.W500
    textStyle.fontSize: FontSize.PointValue
    textStyle.fontSizeValue: titleLabel.textSize
    textStyle.textAlign: TextAlign.Center
}