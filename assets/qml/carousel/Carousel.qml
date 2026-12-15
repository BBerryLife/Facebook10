import bb.cascades 1.0
import "../.."

Container { id: root
    property variant controller: null

    property bool topNavigationVisible: false
    property bool bottomNavigationVisible: false

    property int containerWidth: dd.screenWidth
    property int containerHeight: dd.screenHeight

    layout: DockLayout {}
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    background: Color.Black

    Container {
        id: cellContainer
        objectName: "cellContainer"
        layout: DockLayout {}
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
    }

    function updateOrientation(orientation) {
        if (orientation == UIOrientation.Portrait) {
            // make some ui changes related to portrait
            root.containerWidth = dd.screenWidth;
            root.containerHeight = dd.screenHeight;
        } else if (orientation == UIOrientation.Landscape) {
            // make some ui changes related to landscape
            root.containerWidth = dd.screenHeight;
            root.containerHeight = dd.screenWidth;
        }
    }

    attachedObjects: [
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                updateOrientation(handler.orientation);
            }
            onOrientationAboutToChange: {
                updateOrientation(orientation);
            }
            onOrientationChanged: {
                updateOrientation(orientation);
                if (root.controller.adjustCellPosition) root.controller.adjustCellPosition();
            }
        }
    ]
}
