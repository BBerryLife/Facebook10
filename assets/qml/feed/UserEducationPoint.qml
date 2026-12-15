import bb.cascades 1.0
import "../controls"

Container {
    id: root
    property alias text: label.text
    property bool isRtl : false

    layout: StackLayout {
        id: stackLayout
        orientation: isRtl ? LayoutOrientation.RightToLeft : LayoutOrientation.LeftToRight
    }
    Label {
        text: "•"
        rightMargin: 5
        textStyle {
            fontSize: FontSize.PointValue
            fontSizeValue: 7
        }
        layoutProperties: StackLayoutProperties {
            spaceQuota: -1
        }
    }
    Label {
        text: "Hello"
        id: label
        leftMargin: 0
        multiline: true
        horizontalAlignment: HorizontalAlignment.Fill
        textStyle {
            fontSize: FontSize.PointValue
            fontSizeValue: 6.5
            fontWeight: FontWeight.W400
        }
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }
    }
}
