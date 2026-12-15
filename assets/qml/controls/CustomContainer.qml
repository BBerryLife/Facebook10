import bb.cascades 1.0
import com.facebook.bb10 1.0

Container {
    id: container
    
    property bool isClicked: false
    property bool isClickable: true
    
    property int y: 0
    property int x: 0
    property int width: 0
    property int height: 0

    property alias tapHandler: tapHandler
    property alias a11yLoader: a11yLoader
    property string a11yName: ""
    property string a11yDescription: ""
    property bool a11yConsumeEvent: true //This is for any subcomponents that need to override the consume event
    property bool setA11ySettings: true
    
    signal clicked
    signal frameChanged(variant layoutFrame)
    
    onCreationCompleted: {
        if (setA11ySettings && (container.accessibility !== undefined)) {
            container.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11yCustomContainer.qml", container);
        }
    }

    onTouch: {
        if (!enabled || !isClickable) {
            return;
        }
        
        if (event.isDown()) {
            isClicked = true;
        } else if (event.isUp()) {
            isClicked = false;
        } else if (event.isCancel()) {
            isClicked = false;
        }
    }
    
    gestureHandlers: TapHandler {
        id: tapHandler
        onTapped: if (enabled && isClickable) container.clicked();
    }
    
    attachedObjects: [
        LayoutUpdateHandler {
            onLayoutFrameChanged: {
                container.y = layoutFrame.y;
                container.x = layoutFrame.x;
                container.height = layoutFrame.height;
                container.width = layoutFrame.width;
                
                container.frameChanged(layoutFrame);
            }
        },
        A11yLoader { id: a11yLoader }
    ]
}
