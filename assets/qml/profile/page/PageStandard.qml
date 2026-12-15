import bb.cascades 1.0
import ".."
import "../../.."
import "../../controls"
import "../../feed"
import "../../messages/info"
import "../../publisher"
import "../../../constants.js" as Constants

Container {
    id: pageProfile
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    pageProfile.containerWidth = dd.screenWidth;
                    pageProfile.coverPhotoAdjustment = 0;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    pageProfile.containerWidth = dd.screenHeight;
                    pageProfile.coverPhotoAdjustment = 0;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    pageProfile.containerWidth = dd.screenWidth;
                    pageProfile.coverPhotoAdjustment = 0;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    pageProfile.containerWidth = dd.screenHeight;
                    pageProfile.coverPhotoAdjustment = 0;
                }
            }
        }
    ]
    
    property int containerWidth: dd.screenWidth
    property int coverPhotoAdjustment: 0
    
    property alias name: profileImages.name
    
    property alias button1: buttonBar.button1Name
    property alias button2: buttonBar.button2Name
    
    property bool doesUserLike: false
    property alias canPost: publisherBar.visible
    
    property alias category: profileImages.description
    property alias description: descriptionContainer.description
    
    property bool photosVisible: true
    property bool eventsVisible: true
    property bool likesVisible: true
    
    property bool isVerified: false
    
    property alias profilePictureAvailable: profileImages.profilePictureAvailable
    property bool coverPhotoAvailable: false
    
    property bool isAdmin: false
    property bool adminView: isAdmin ? true : false
    
    property int photoCount: 1
    
    property int likesCount: 1
    property int talkingAboutCount: 0
    property int wereHereCount: 0
    property bool hasFriendLikes: true
    
    property alias friendLikesString: pageLikes.friendLikes
    
    signal profilePictureClicked
    signal coverPhotoClicked
    
    signal menuItemClicked(int index)
    signal actionButtonClicked(int index)
    
    signal statusClicked
    signal photoClicked
    signal checkinClicked
    
    signal adminItemClicked(int index)
    
    signal photosClicked
    signal multiPhotoClicked(string id)
    
    signal showFriendsLikeList
    signal setPeekEnabled(bool state)
    
    horizontalAlignment: HorizontalAlignment.Fill
    background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
    implicitLayoutAnimationsEnabled: false
    
    onCoverPhotoAvailableChanged: {
        if (pageProfile.coverPhotoAvailable) {
            coverImage.minHeight = conMan.source.getPropertyByName("pageCoverPhotoHeight") - coverPhotoAdjustment;
            coverImage.maxHeight = conMan.source.getPropertyByName("pageCoverPhotoHeight") - coverPhotoAdjustment;
        } else {
            coverImage.minHeight = conMan.source.getPropertyByName("pageEmptyCoverPhotoHeight");
            coverImage.maxHeight = conMan.source.getPropertyByName("pageEmptyCoverPhotoHeight");
        }
        profileImages.minHeight = coverImage.minHeight;
        profileImages.maxHeight = coverImage.maxHeight;
    }
    
    //    onCreationCompleted: {
    //        testLookAndFeel();
    //    }
    
    function testLookAndFeel() {
        pageProfile.name = "New York Times";
        pageProfile.category = "Newspaper";
        addFriend("asset:///images/profile.png");
        addFriend("asset:///images/profile.png");
    }
    
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        implicitLayoutAnimationsEnabled: false
        
        layout: DockLayout {
        
        }
        
        overlapTouchPolicy: OverlapTouchPolicy.Allow
        
        ClickableImageView {
            id: coverImage
            objectName: "coverImage"
            imageSource: "asset:///images/coverPhotoBackground.png"
            scalingImageMethod: ScalingMethod.AspectFill
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            
            overlapTouchPolicy: OverlapTouchPolicy.Allow
            
            minHeight: conMan.source.getPropertyByName("pageEmptyCoverPhotoHeight");
            maxHeight: conMan.source.getPropertyByName("pageEmptyCoverPhotoHeight");
            
            // we adjust the cover photo to match its Y-offset, but don't want to animate that translation
            attachedObjects: [
                ImplicitAnimationController {
                    propertyName: "translationY"
                    enabled: false
                }
            ]
            
            isClickable: pageProfile.coverPhotoAvailable
            
            onClicked: {
                pageProfile.coverPhotoClicked();
            }
        }
        
        ProfileImages {
            id: profileImages
            isVerified: pageProfile.isVerified
            overlapTouchPolicy: OverlapTouchPolicy.Allow
            minHeight: conMan.source.getPropertyByName("pageEmptyCoverPhotoHeight");
            maxHeight: conMan.source.getPropertyByName("pageEmptyCoverPhotoHeight");
            
            profileImageSource: "asset:///images/coverPhotoBackground.png"
            coverPhotoAvailable: pageProfile.coverPhotoAvailable
            
            onProfilePictureClicked: {
                pageProfile.profilePictureClicked();
            }
            
            onCoverClicked: {
                pageProfile.coverPhotoClicked();
            }
            
            onIsClickedChanged: {
                coverImage.isClicked = isClicked;
            }
        }
    }
    
    Container {
        visible: ! isAdmin
        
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
    
    Container {
        Container {
            id: bottomBackground
            implicitLayoutAnimationsEnabled: false
            
            PageAdmin {
                id: adminContainer
                background: bottomBackground.background
                
                visible: isAdmin
                bottomPadding: 0
                bottomMargin: 0
                
                onCreationCompleted: {
                    addOption("Admin", true);
                    addSeparator();
                    addOption("Public", false);
                }
                
                onClicked: {
                    if (index == 0) {
                        pageProfile.adminView = true;
                    } else if (index == 2) {
                        pageProfile.adminView = false;
                    }
                }
            }
            
            PageButtonBar {
                id: buttonBar
                
                visible: ! adminView
                
                topPadding: adminView ? 0 : 20
                implicitLayoutAnimationsEnabled: false
                
                leftPadding: 17
                rightPadding: 17
                
                button1Name: pageProfile.doesUserLike ? qsTrId("liked") : qsTrId("like__like_string_to_be_used_in_a_place_page_like_button")
                button1ImageSource: pageProfile.doesUserLike ? "asset:///images/pages/page-action-icon-liked.png" : "asset:///images/pages/page-action-icon-like.png"
                
                button2Visible: false // the Message/Call button
                
                onButton1Clicked: {
                    pageProfile.actionButtonClicked(0);
                }
                
                onButton2Clicked: {
                    pageProfile.actionButtonClicked(1);
                }
            }
            
            PageDescription {
                id: descriptionContainer
                
                implicitLayoutAnimationsEnabled: false
                visible: !adminView && pageProfile.description.length > 0 
            }
            
            PageLikes {
                id: pageLikes
                
                visible: pageProfile.likesCount > 0 || pageProfile.isAdmin
                implicitLayoutAnimationsEnabled: false
                
                hasFriendLikes: pageProfile.hasFriendLikes
                hasWereHere: pageProfile.wereHereCount > 0
                adminView: pageProfile.adminView
                
                numberLikes: pageProfile.likesCount
                talkingAboutThis: pageProfile.talkingAboutCount
                wereHere: pageProfile.wereHereCount
                
                onShowFriendsLikeList: {
                    pageProfile.showFriendsLikeList();
                }
            
            }
            
            StoryContainer {
                id: photos
                canComment: false
                canLike: false
                indirect: true
                header: true
                headerCount: {
                    if (pageProfile.photoCount > 10) {
                        "<html><span style=\"font-weight:500;\">10+</span></html>"
                    } else {
                        "<html><span style=\"font-weight:500;\">" + pageProfile.photoCount + "</span></html>"
                    }
                }
                
                story: {
                    if (pageProfile.photoCount > 10) {
                        "<html><span style=\"font-weight:500;\">" + qsTrId("photos") + "</span></html>"
                    } else {
                        "<html><span style=\"font-weight:500;\">" + qsTrId("photos") + "</span></html>"
                    }
                }
                implicitLayoutAnimationsEnabled: false
                
                visible: ! pageProfile.adminView && pageProfile.photoCount > 0 && multiPhotoStory.visible
                
                onHeaderClicked: {
                    pageProfile.photosClicked()
                }
                
                MultiPhotoStory {
                    id: multiPhotoStory
                    objectName: "photos"
                    onMultiPhotoClicked: {
                        pageProfile.multiPhotoClicked(id)
                    }
                }
            
            }
        }
    }
    
    //    bottomPadding: -95
    
    ProfilePublisherBar {
        id: publisherBar
        
        leftPadding: 12
        rightPadding: 12
        
        implicitLayoutAnimationsEnabled: false
        
        statusText: qsTrId("write_post")
        photoText: qsTrId("share_photo")
        
        onStatusClicked: {
            pageProfile.statusClicked();
        }
        
        onPhotoClicked: {
            pageProfile.photoClicked();
        }
    }
}
