import bb.cascades 1.4
import "fbconstants.js" as Constants


Container {
    background: Color.create(Constants.COMPOSER_BACKGROUND_COLOR)

    layout: DockLayout {
    }

    preferredWidth: _maxWidth
    preferredHeight: ui.du(102.4)

    Container {
        layout: StackLayout {
        }

        TextArea {
            objectName: "comment"
            minHeight: ui.du(20.0)
            hintText: qsTr("Write a comment...") + Retranslate.onLanguageChanged
            text: ""
            textStyle.base: SystemDefaults.TextStyles.BodyText
        }
    }
}
