import bb.cascades 1.0

import "../../constants.js" as Constants
import "../controls"
import "../.."

Container { id: root

    property alias imageSource: photoImageView.imageSource
    property alias imageView: photoImageView
    property bool isVideo: false
    property string objectId;

    property alias a11yName: photoImageView.a11yName
    property alias a11yDescription: photoImageView.a11yDescription

    signal photoCellClicked(string objectId)

    implicitLayoutAnimationsEnabled: false


    ClickableImageView {
        id: photoImageView
        objectName: "photoImageView"

        scalingImageMethod: ScalingMethod.AspectFill
        implicitLayoutAnimationsEnabled: false

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill

        onCreationCompleted: {
            compatibilityManager.setFocusable(photoImageView, true)
        }

        gestureHandlers: [
            TapHandler { id: tapHandler
                onTapped: {
                    root.photoCellClicked(root.objectId);
                }
            }
        ]
    }

}