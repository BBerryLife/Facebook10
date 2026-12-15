import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../.."

Container { id: root
    objectName: "chatSettingsContainer"
    property bool pressed: false
    property bool chatIsOn: true
 
    property string a11yName: qsTrId("chatsetting_button_screenreader_name")
    property string a11yDescription: ""
    property alias tapHandler: tapHandler
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        A11yLoader {
            id: a11yLoader
        }
    ]
    
    signal clicked()
    layout: DockLayout { }
    
    onCreationCompleted: {
        if (root.accessibility != undefined) {
            root.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/a11yCustomButton.qml", root);
        }
    }
    
    ImageView {
        id: settingsBackground
        imageSource: root.pressed ? "asset:///images/sidebar/cancel_button_pressed.amd" : "asset:///images/sidebar/cancel_button.amd"
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
    }
    ImageView { id: settingsIcon
        objectName: "chatSettingsIcon"
        imageSource: "asset:///images/sidebar/FBBookmarkSettings.png"
        verticalAlignment: VerticalAlignment.Center
        preferredWidth: conMan.source.getPropertyByName("divebarSettingsIconSize")
        preferredHeight: conMan.source.getPropertyByName("divebarSettingsIconSize")
    }
    
    onTouch: {
        if (event.touchType == TouchType.Down) {
            root.pressed = true;
        } else if (event.touchType == TouchType.Up && root.pressed == true) {
            root.pressed = false;
        } else if (event.touchType == TouchType.Cancel) {
            root.pressed = false;
        }
    }
    
    gestureHandlers: [
        TapHandler {
            id: tapHandler
            onTapped: {
                if (root.enabled) {
                    clicked();
                }
            }
        }
    ]
}