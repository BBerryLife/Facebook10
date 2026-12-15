import bb.cascades 1.0
import "../controls"

Container {
    id: facemashFace

    property alias a11yName: imageView.a11yName

    property string profileId: "0"
    signal faceClicked(string profileId) 
    
    ClickableImageView {
        id: imageView
        imageSource: "asset:///images/personHuge.png"
        
        minWidth: 140
        maxWidth: 140
        
        minHeight: 140
        maxHeight: 140
        
        onClicked: {
            facemashFace.faceClicked(facemashFace.profileId);
        }
    }
}