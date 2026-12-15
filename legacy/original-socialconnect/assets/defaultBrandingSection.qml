import bb.cascades 1.4
import "layoutProps/layoutProperties.js" as LayoutProps

Container {
    layout: StackLayout {
        orientation: Orientation.LeftToRight
    }
    Label {
        id: usernameLabel
        objectName: "usernameLabel"
        text: _username
        textStyle.base: SystemDefaults.TextStyles.TitleText
        textStyle.color: LayoutProps.mainBackgroundColor
        verticalAlignment: VerticalAlignment.Center
    }
}
	
