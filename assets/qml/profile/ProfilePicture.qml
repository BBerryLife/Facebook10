import bb.cascades 1.0
import "../controls"
import "../.."

Container { id: root
    // BB Rendering issue. This breaks, causes it to show a black line if we do 1.0
    opacity: 0.9999
    property alias imageSource: profileImage.imageSource
    property alias profilePictureAvailable: profileImage.isClickable
    property real sidePadding: 1 + conMan.source.getPropertyByName("defaultSmallPadding")
    
    signal clicked
    
    attachedObjects: ConstantsManager { id: conMan }
    
    onCreationCompleted: {
        compatibilityManager.setFocusable(profileImage, true);
    }
    
    Container {
        background: Color.create(0, 0, 0, 0.2);
        topPadding: 1
        bottomPadding: 1
        leftPadding: 1
        rightPadding: 1
        
        Container {  id: profileImageContainer
            background: Color.White
            topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            
            ClickableImageView { id: profileImage; objectName: "profileImage"
                minWidth:        conMan.source.getPropertyByName("defaultLargeProfilePicSize")
                preferredWidth:  conMan.source.getPropertyByName("defaultLargeProfilePicSize")
                maxWidth:        conMan.source.getPropertyByName("defaultLargeProfilePicSize")
                minHeight:       conMan.source.getPropertyByName("defaultLargeProfilePicSize")
                preferredHeight: conMan.source.getPropertyByName("defaultLargeProfilePicSize")
                maxHeight:       conMan.source.getPropertyByName("defaultLargeProfilePicSize")
                
                imageSource: "asset:///images/personHuge.png"
                scalingImageMethod: ScalingMethod.AspectFill
                
                gestureHandlers: [
                    TapHandler { id: tapHandler
                        onTapped: {
                            root.clicked();
                        }
                    }
                ]
            }
        }
    }
}
