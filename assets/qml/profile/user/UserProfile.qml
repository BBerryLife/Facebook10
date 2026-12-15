import bb.cascades 1.0
import ".."
import "../../publisher"
import "../../controls"
import "../../.."
import "../../../constants.js" as Constants

Container { id: root

    property real coverPhotoAdjustment: 0

    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                    root.coverPhotoAdjustment = conMan.source.getPropertyByName("coverPhotoAdjustmentPortrait");
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                    root.coverPhotoAdjustment = conMan.source.getPropertyByName("coverPhotoAdjustmentLandscape");
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                    root.coverPhotoAdjustment = conMan.source.getPropertyByName("coverPhotoAdjustmentPortrait");
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                    root.coverPhotoAdjustment = conMan.source.getPropertyByName("coverPhotoAdjustmentLandscape");
                }
            }
        }
    ]

    property bool simpleProfile: false

    property alias name: nameLabel.text

    property alias info1: profilePicAndInfo.info1String
    property alias info1Type: profilePicAndInfo.info1Type
    property alias info2: profilePicAndInfo.info2String
    property alias info2Type: profilePicAndInfo.info2Type
    property alias info3: profilePicAndInfo.info3String
    property alias info3Type: profilePicAndInfo.info3Type
    
    property bool aboutVisible: true
    property bool friendsVisible: true
    property bool photosVisible: true
    property bool likesVisible: true

    property bool profilePictureAvailable: false
    property bool coverPhotoAvailable: false

    property alias buttonBarVisible: profileButtonBar.visible
    property alias friendStatus: profileButtonBar.button1Name
    property bool isFriend: true

    property bool canUserPost: true
    property bool isCurrentUser: false

    property real containerWidth: dd.screenWidth

    signal profilePictureClicked
    signal coverPhotoClicked

    signal actionChooseProfilePictureFromGalleryTriggered
    signal actionTakeProfilePicturePhotoTriggered

    signal actionChooseCoverPhotoFromGalleryTriggered
    signal actionTakeCoverPhotoPictureTriggered

    signal menuItemClicked(int index)
    signal actionButtonClicked(int index)

    signal statusClicked
    signal photoClicked
    signal setPeekEnabled(bool state)

    horizontalAlignment: HorizontalAlignment.Fill

    minWidth: containerWidth
    preferredWidth: containerWidth
    maxWidth: containerWidth
    bottomPadding: conMan.source.getPropertyByName("defaultXSmallPadding")

    background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)

    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        bottomPadding: conMan.source.getPropertyByName("profileHeaderYTranslation")

        CustomContainer { id: coverImage
            isClickable: root.coverPhotoAvailable && !root.simpleProfile
            horizontalAlignment: HorizontalAlignment.Fill

            minHeight: conMan.source.getPropertyByName("userCoverPhotoHeight") - coverPhotoAdjustment
            maxHeight: conMan.source.getPropertyByName("userCoverPhotoHeight") - coverPhotoAdjustment

            layout: DockLayout {
            }

            onClicked: {
                root.coverPhotoClicked();
            }

            contextActions: [
                ActionSet {
                    ActionItem {
                        title: qsTrId("view_cover_photo")
                        enabled: coverImage.isClickable
                        onTriggered: {
                            root.coverPhotoClicked();
                        }
                        imageSource: "asset:///images/uib/ic_cover_photo.png"
                    }
                    ActionItem {
                        title: qsTrId("choose_from_gallery")
                        enabled: isCurrentUser && !root.simpleProfile
                        onTriggered: {
                            root.actionChooseCoverPhotoFromGalleryTriggered();
                        }
                        imageSource: "asset:///images/uib/ic_gallery.png"
                    }
                    ActionItem {
                        title: qsTrId("capture_photo")
                        enabled: isCurrentUser && !root.simpleProfile
                        onTriggered: {
                            root.actionTakeCoverPhotoPictureTriggered()
                        }
                        imageSource: "asset:///images/uib/ic_camera.png"
                    }
                }
            ]
            Container {
                objectName: "coverImage"
                layout: AbsoluteLayout { }
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                ImageView {
                    property int offsetY: 0
                    id: imageView
                    minHeight: imageLayoutProperties.zoomedHeight; maxHeight: imageLayoutProperties.zoomedHeight
                    minWidth: imageLayoutProperties.zoomedWidth; maxWidth: imageLayoutProperties.zoomedWidth
                    objectName: "imageView"
                    layoutProperties: AbsoluteLayoutProperties {
                        id: imageLayoutProperties

                        property real zoom: imageTracker.height && imageTracker.width ? Math.max(coverImage.height / imageTracker.height, coverImage.width / imageTracker.width) : 1
                        property int zoomedHeight: Math.floor(imageTracker.height * zoom)
                        property int zoomedWidth: Math.floor(imageTracker.width * zoom)
                        positionX: (coverImage.width - zoomedWidth) / 2 // Center the image horizontally
                        positionY:
                        {
                            var offset = Math.max(zoomedHeight * (imageView.offsetY / 100), 0);
                            var remainder = zoomedHeight - offset;
                            if (remainder < coverImage.height) {
                                offset = offset - (coverImage.height - remainder);
                            }
                            return -offset;
                        }
                    }
                    imageSource: "asset:///images/coverPhotoBackground.png"
                    attachedObjects: ImageTracker {
                        id: imageTracker
                        image: imageView.image
                    }
                    implicitLayoutAnimationsEnabled: false
                }
                implicitLayoutAnimationsEnabled: false
            }

            ImageView {
                id: textGradient

                imageSource: "asset:///images/carousel/photo_carousel_gradient.png"
                scalingMethod: ScalingMethod.Fill

                horizontalAlignment: HorizontalAlignment.Fill

                minHeight: conMan.source.getPropertyByName("userCoverPhotoHeight") - coverPhotoAdjustment
                maxHeight: conMan.source.getPropertyByName("userCoverPhotoHeight") - coverPhotoAdjustment

                opacity: 0.3
            }
            
            Container {
                verticalAlignment: VerticalAlignment.Bottom
                leftPadding: conMan.source.getPropertyByName("profileNameLeftPadding")
                topPadding: conMan.source.getPropertyByName("profileNameTopPadding")
                bottomPadding: conMan.source.getPropertyByName("defaultLargePadding")
                
                CustomLabel {
                    id: nameLabel
                    
                    bottomMargin: 0
                    multiline: true
                    
                    shadowColor: Color.Black
                    shadowOffset: 2
                    
                    textStyle.fontWeight: FontWeight.W500
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: Constants.PROFILE_HEADER_NAME_FONT_SIZE
                    textStyle.color: Color.White
                }
            }
        }

        Container { id: profilePicAndInfoAndButtonsAndMenuContainer
            horizontalAlignment: HorizontalAlignment.Fill
            clipContentToBounds: false

            ProfileHeader { id: profilePicAndInfo
                clipContentToBounds: false
                profileImageSource: "asset:///images/personHuge.png"

                horizontalAlignment: HorizontalAlignment.Fill
                bottomMargin: 0
                bottomPadding: conMan.source.getPropertyByName("defaultXLargePadding")

                isCurrentUser: root.isCurrentUser
                profilePictureAvailable: root.profilePictureAvailable && !root.simpleProfile

                onProfilePictureClicked: {
                    root.profilePictureClicked();
                }

                onActionChooseFromGalleryTriggered: {
                    root.actionChooseProfilePictureFromGalleryTriggered();
                }

                onActionTakePhotoTriggered: {
                    root.actionTakeProfilePicturePhotoTriggered();
                }
            }

            Container { id: profileButtonsAndMenuContainer
                background: Color.White
                horizontalAlignment: HorizontalAlignment.Fill
                clipContentToBounds: false
                translationY: conMan.source.getPropertyByName("profileHeaderYTranslation")
                visible: !root.simpleProfile

                topMargin: 0

                ProfileButtonBar { id: profileButtonBar
                    visible: false
                    clipContentToBounds: false

                    button1Name: qsTrId("friends__label_for_the_friends_button_in_the_timeline_header")
                    button1ImageSource: root.isFriend ? "asset:///images/checkmark_profile.png" : ""

                    button2Name: qsTrId("message");

                    leftPadding: conMan.source.getPropertyByName("defaultLargePadding")
                    rightPadding: conMan.source.getPropertyByName("defaultLargePadding")

                    bottomMargin: conMan.source.getPropertyByName("defaultSmallPadding")

                    onButton1Clicked: {
                        root.actionButtonClicked(0);
                    }

                    onButton2Clicked: {
                        root.actionButtonClicked(1);
                    }
                }

                ProfileMenu {
                    onTouch: {
                        setPeekEnabled(event.isUp() || event.isCancel());
                    }
                    horizontalAlignment: HorizontalAlignment.Fill
                    topMargin: conMan.source.getPropertyByName("defaultSmallPadding")

                    onCreationCompleted: {
                        addItem(qsTrId("about__user_profile_about_button_that_will_link_to_their_about_screen"), 0);
                        addItem(qsTrId("friends__user_profile_about_button_that_will_link_to_their_friends_screen"), 1);
                        addItem(qsTrId("photos__user_profile_photos_button_that_will_link_to_their_photosalbums_screen"), 0);
                        addItem(qsTrId("likes"), 0);
                        addItem(qsTrId("followers"), 2);
                        addItem(qsTrId("following"), 0);
                    }

                    onItemClicked: {
                        root.menuItemClicked(index);
                    }
                }
            }

            Container {
                visible: !root.simpleProfile
                translationY: conMan.source.getPropertyByName("profileHeaderYTranslation")
                horizontalAlignment: HorizontalAlignment.Fill
                background: imagePaint.imagePaint
                preferredHeight: 6
                attachedObjects: [
                    ImagePaintDefinition {
                        id: imagePaint
                        imageSource: "asset:///images/publisher/shadow.png"
                        repeatPattern: RepeatPattern.X
                    }
                ]
            }
        }

    }

    ProfilePublisherBar { id: publisherBar
        visible: !root.simpleProfile && root.canUserPost

        leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        topMargin: conMan.source.getPropertyByName("defaultSmallPadding")

        statusText: qsTrId("write_post")
        photoText: qsTrId("share_photo")

        onStatusClicked: {
            root.statusClicked();
        }

        onPhotoClicked: {
            root.photoClicked();
        }
    }
}
