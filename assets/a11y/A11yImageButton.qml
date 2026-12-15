import bb.cascades 1.0
import com.facebook.bb10 1.0

Container { id: root
    property alias defaultImageSource: imageButton.defaultImageSource
    property alias pressedImageSource: imageButton.pressedImageSource
    property alias imageWidth: imageButton.preferredWidth
    property alias imageHeight: imageButton.preferredHeight
    property string a11yName: ""
    property string a11yDescription: ""
    property alias tapHandler: tapHandler

    layout: DockLayout {}

    onCreationCompleted: {
        if (root.accessibility != undefined) {
            root.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/a11yCustomButton.qml", root);
        }
    }
    
    signal clicked()
    
    ImageButton { id: imageButton
        onClicked: {
            root.clicked();
        }
    }
    
    gestureHandlers: [
        TapHandler {
            id: tapHandler
            onTapped: {
                root.clicked();
            }
        }
    ]
    
    attachedObjects: [
        A11yLoader {
            id: a11yLoader
        }
    ]
}        
