import bb.cascades 1.0
import "../../../constants.js" as Constants
import "../../controls"
import ".."
import "../../.."

Container { id: root
    property alias profileImageSource: profilePicture.imageSource
    property alias profilePictureAvailable: profilePicture.profilePictureAvailable
    property bool isCurrentUser: false

	property alias info1String: aboutInfo.info1String
	property alias info1Type: aboutInfo.info1Type
    property alias info2String: aboutInfo.info2String
    property alias info2Type: aboutInfo.info2Type
    property alias info3String: aboutInfo.info3String
    property alias info3Type: aboutInfo.info3Type

    signal profilePictureClicked
    signal actionChooseFromGalleryTriggered
    signal actionTakePhotoTriggered
    
    attachedObjects: ConstantsManager { id: conMan }
    
    layout: DockLayout {}
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        
        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            preferredHeight: 1
            background: Color.DarkGray
            opacity: 0.25
        }
        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            preferredHeight: 1
            background: Color.LightGray
            opacity: 0.25
        }

        Container {
            clipContentToBounds: false
            background: Color.White
            horizontalAlignment: HorizontalAlignment.Fill
            minHeight: conMan.source.getPropertyByName("profileInfoMinHeight")
            
            topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            
            layout: DockLayout {}
            
            ProfileAboutInfo { id: aboutInfo
                clipContentToBounds: false
                horizontalAlignment: HorizontalAlignment.Fill
                leftPadding: conMan.source.getPropertyByName("profileNameLeftPadding")
            }
        }
    }
    
    Container {
        objectName: "profilePictureContainer"
        topPadding: conMan.source.getPropertyByName("defaultLargePadding")
        leftPadding: conMan.source.getPropertyByName("defaultLargePadding")
        translationY: conMan.source.getPropertyByName("profileHeaderYTranslation")
        clipContentToBounds: false
        ProfilePicture {
            id: profilePicture
            clipContentToBounds: false
        }

        gestureHandlers: TapHandler {
            onTapped: root.profilePictureClicked();
        }

        contextActions: [
            ActionSet {
                ActionItem {
                    id: actionViewProfilePicture
                    title: qsTrId("view_profile_picture")
                    onTriggered: {
                        root.profilePictureClicked();
                    }
                    imageSource: "asset:///images/uib/ic_profile_photo.png"
                }
                ActionItem {
                    id: actionChooseFromGallery
                    enabled: isCurrentUser
                    title: qsTrId("choose_from_gallery__label_for_menu_item_that_prompts_user_to_choose_a_video_from_gallery")
                    onTriggered: {
                        root.actionChooseFromGalleryTriggered();
                    }
                    imageSource: "asset:///images/uib/ic_gallery.png"
                }
                ActionItem {
                    id: actionTakePhoto
                    enabled: isCurrentUser
                    title: qsTrId("capture_photo")
                    onTriggered: {
                        root.actionTakePhotoTriggered();
                    }
                    imageSource: "asset:///images/uib/ic_camera.png"
                }
            }
        ]
    }
}
