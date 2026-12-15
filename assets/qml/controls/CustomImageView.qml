import bb.cascades 1.0
import "../.."

Container { id: root
    
    attachedObjects: [
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            
            onCreationCompleted: {
                changedOrientation();
            }
            onOrientationAboutToChange: {
                changedOrientation();
            }
            onOrientationChanged: {
                changedOrientation();
            }
            
            function changedOrientation() {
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
        }
    ]
    
    property real containerWidth: dd.screenWidth
    property real containerHeight: dd.screenHeight
    
    property real strictWidth: containerWidth - 20
    property real strictHeight: containerWidth - 20
    property real actualHeight: containerWidth - 20
    
    property real selectedOpacity: 0.3
    
    property alias imageSource: imageView.imageSource
    property alias image: imageView.image
    
    function resetImage() {
        imageView.resetImage();
    }
    
    signal imageChanged
    signal clicked
    
    property bool isClicked: false
    
    minWidth: strictWidth
    maxWidth: strictWidth
    
    minHeight: actualHeight
    maxHeight: actualHeight
    
    implicitLayoutAnimationsEnabled: false
    layout: DockLayout {}
    
    ImageView {
        id: imageView
        objectName: "photoImageView"
        
        implicitLayoutAnimationsEnabled: false

        minWidth: root.strictWidth
        maxWidth: root.strictWidth
        
        minHeight: root.actualHeight
        maxHeight: root.actualHeight
        
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        
        onImageChanged: {
            root.imageChanged(image);
        }
        
        scalingMethod: ScalingMethod.AspectFill
        loadEffect: ImageViewLoadEffect.None        
    }
    
    Container {
        implicitLayoutAnimationsEnabled: false

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        
        background: Color.Black
        opacity: selectedContainer.isClicked ? root.selectedOpacity : 0
    }
    
    CustomContainer {
        id: selectedContainer
        
        implicitLayoutAnimationsEnabled: false

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        
        onClicked: {
            root.clicked();
        }
    }
}
