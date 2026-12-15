import bb.cascades 1.0
import "../.."

Container {
    property real minSize: conMan.source.getPropertyByName("defaultSmallImageSize")
    property real maxSize: conMan.source.getPropertyByName("threadStickerSize")
    property string stickerId: ""
    property string thumbsUpId: "227878347358915"

    attachedObjects: ConstantsManager { id: conMan }
    
    implicitLayoutAnimationsEnabled: false

    layout: DockLayout {}
    
    ImageView { objectName: "shareImage"
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
        implicitLayoutAnimationsEnabled: false
        
        preferredWidth: (imageSource == "asset:///images/messages/photoPlaceholder.png" || stickerId == thumbsUpId) ? minSize : maxSize
        preferredHeight: (imageSource == "asset:///images/messages/photoPlaceholder.png" || stickerId == thumbsUpId) ? minSize : maxSize

        imageSource: "asset:///images/messages/photoPlaceholder.png"
        scalingMethod: ScalingMethod.AspectFit
    }
}