import bb.cascades 1.0
import "../controls"

Container {
    id: root

    property alias currentLocation: currentLocationLabel.text
    signal remove

    visible: currentLocation.length > 0

    minHeight: 80
    preferredHeight: 80
    maxHeight: 80

    background: Color.create("#AA000000")
    verticalAlignment: VerticalAlignment.Bottom
    horizontalAlignment: HorizontalAlignment.Fill

    layout: DockLayout {
    }

    leftPadding: 15
    rightPadding: 15

    Label {
        id: currentLocationLabel
        
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Left
        
        textStyle.color: Color.White
        textStyle.fontSize: FontSize.PointValue
        textStyle.fontSizeValue: 8
    }

    ClickableImageView {
        imageSource: "asset:///images/x.png"

        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Right

        minWidth: 22
        maxWidth: 22
        minHeight: 22
        maxHeight: 22

        onClicked: {
            root.remove();
        }
    }
}