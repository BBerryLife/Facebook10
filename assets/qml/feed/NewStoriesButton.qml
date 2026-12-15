import bb.cascades 1.0
import "../.."
import "../controls"


CustomButton {
    id: button
    objectName: "newStoriesButton"

    minHeight: 75
    minWidth: 100

    topMargin: 15

    verticalAlignment: VerticalAlignment.Top
    horizontalAlignment: HorizontalAlignment.Center
    bgNormal: "asset:///images/feed/newStoriesPill.amd"
    bgPressed: "asset:///images/feed/newStoriesPillHighlighted.amd"

    imageSource: "asset:///images/feed/newStoriesPillArrow.png"
    imageTextPadding: 22.5

    shadowOffset: -1
    textOffsetY: -2

    paddingLeft: 32
    paddingRight: 32

    paddingTop: 20
    paddingBottom: 24

    textColor: Color.create("#566073")
    shadowColor: Color.DarkGray
    visible: false
    focusPolicy: FocusPolicy.None

    textStyle.fontSize: FontSize.PointValue
    textStyle.fontSizeValue: 6.5
    textStyle.fontWeight: FontWeight.W500
    
    onCreationCompleted: {
        compatibilityManager.setFocusable(button, false);  // no trackpad focus
    }
}
