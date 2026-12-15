import bb.cascades 1.0
import "../../.."
import "../../controls"

ClickableImageView {
    id: root
    property string uid: ""
    
    attachedObjects: [
        ConstantsManager { id: conMan }
    ]
    
    signal friendClicked(string uid)
    
    minWidth: conMan.source.getPropertyByName("defaultProfilePicSize")
    maxWidth: conMan.source.getPropertyByName("defaultProfilePicSize")

    minHeight: conMan.source.getPropertyByName("defaultProfilePicSize")
    maxHeight: conMan.source.getPropertyByName("defaultProfilePicSize")
    
    leftMargin: 2
    rightMargin: 2
    
    scalingImageMethod: ScalingMethod.AspectFit
    imageSource: "asset:///images/personHuge.png"
    
    onClicked: {
        friendClicked(uid);
    }
}
