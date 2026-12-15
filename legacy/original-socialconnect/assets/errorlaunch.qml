import bb.cascades 1.4
import "layoutProps/layoutProperties.js" as LayoutProps

Container {
    id: containerID
    layout: StackLayout {
    }
    topPadding: ui.du(3.0)
    leftPadding: ui.du(2.5)
    rightPadding: ui.du(2.5)
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    
    preferredHeight: ui.du(128.0)
    
    background: LayoutProps.mainBackgroundColor
    
    TextArea {
        backgroundVisible: false
        textStyle.base: SystemDefaults.TextStyles.BodyText
        text: qsTr("This account has become invalid and you are unable to use it to share. Please open the Accounts screen to re-validate the account and try again.") + Retranslate.onLanguageChanged
        textStyle.color: LayoutProps.primaryTextColor
    }
}


