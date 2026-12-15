// FacebookX v0.4.36 - AboutSection (The thong tin co vach mau ben trai, tham khao MessengerX) - Cascades 1.4, ES5 JS only.
import bb.cascades 1.4

Container {
    id: sec
    property string accentColor: "#0866FF"
    property string title: ""
    property string body: ""

    horizontalAlignment: HorizontalAlignment.Fill
    leftPadding: ui.du(2.2)
    rightPadding: ui.du(2.2)
    topPadding: ui.du(1.6)

    Container {
        background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
        horizontalAlignment: HorizontalAlignment.Fill
        leftPadding: ui.du(2.6)
        rightPadding: ui.du(2.6)
        topPadding: ui.du(1.8)
        bottomPadding: ui.du(1.8)

        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            Container {
                background: Color.create(sec.accentColor)
                preferredWidth: ui.du(0.8)
                minWidth: ui.du(0.8)
                preferredHeight: ui.du(3.6)
                verticalAlignment: VerticalAlignment.Center
                rightMargin: ui.du(1.5)
            }
            Label {
                text: sec.title
                verticalAlignment: VerticalAlignment.Center
                textStyle.base: SystemDefaults.TextStyles.BodyText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                textStyle.fontWeight: FontWeight.Bold
                textStyle.color: Color.create(sec.accentColor)
            }
        }

        Label {
            topMargin: ui.du(1.0)
            text: sec.body
            multiline: true
            horizontalAlignment: HorizontalAlignment.Fill
            textStyle.base: SystemDefaults.TextStyles.BodyText
            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
            textStyle.color: m10.dark ? Color.create("#E4E6EB") : Color.create("#1C1E21")
        }
    }
}
