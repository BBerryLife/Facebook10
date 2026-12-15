import bb.cascades 1.0

Container {
    id: entry
    property alias email: email.text
    property alias password: password.text
    layout: DockLayout {
    }
    ImageView {
        imageSource: "asset:///images/login/login_text_background.amd"
        horizontalAlignment: HorizontalAlignment.Fill
    }
    Container {
        topPadding: 5
        leftPadding: 10
        rightPadding: 10
        TextField {
            id: email
            hintText: qsTrId("email__login_screen_user_hint_hint_text_for_username_textbox")
            backgroundVisible: false
            focusHighlightEnabled: false
            inputMode: TextFieldInputMode.EmailAddress
            bottomMargin: 0
            enabled: entry.enabled
            onFocusedChanged: {
                if (! password.focused && ! focused) entry.focusedChanged(focused); else if (focused) entry.focusedChanged(focused);
            }
        }
        TextField {
            id: password
            topMargin: 0
            backgroundVisible: false
            focusHighlightEnabled: false
            hintText: qsTrId("password__login_screen_password_hint_hint_text_for_password_textbox")
            inputMode: TextFieldInputMode.Password
            enabled: entry.enabled
            onFocusedChanged: {
                if (! email.focused && ! focused) entry.focusedChanged(focused); else if (focused) entry.focusedChanged(focused);
            }
        }
    }
}
