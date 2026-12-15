import bb.cascades 1.0
import com.facebook.bb10 1.0

import "../../constants.js" as Constants
import "../.."
import "../controls"
import "../profile"

Container {
    id: likeStoryContainer
    objectName: "likeStoryContainer"
    
    property alias coverImageSource: likeImageView.imageSource
    property alias profileImageSource: profilePicture.imageSource
    
    property alias nameText: nameLabel.text
    property alias fanText: fanCountLabel.text
    property alias talkingText: talkingAboutLabel.text
    
    property bool isVerified: false
    
    signal profilePictureClicked();
    signal likeClicked();
    
    property real containerWidth: dd.screenWidth
    property real storySidePadding: conMan.source.getPropertyByName("storySidePadding") + conMan.source.getPropertyByName("storyBodyContainerSidePadding")
    minWidth: containerWidth
    preferredWidth: containerWidth
    maxWidth: containerWidth
    bottomPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
    
    //onCreationCompleted: {
     //   compatibilityManager.setFocusable(profilePicture, true);
    //}
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    likeStoryContainer.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    likeStoryContainer.containerWidth = dd.screenHeight;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    likeStoryContainer.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    likeStoryContainer.containerWidth = dd.screenHeight;
                }
            }
        }
    ]
    
    layout: AbsoluteLayout {
        
    }
        
    CustomContainer {
        id: coverImage
        horizontalAlignment: HorizontalAlignment.Fill
        
        layoutProperties: AbsoluteLayoutProperties {
            positionX: 0
            positionY: 0
        }
        
        minHeight: conMan.source.getPropertyByName("likeStoryCoverPhotoHeight")
        maxHeight: conMan.source.getPropertyByName("likeStoryCoverPhotoHeight")
        
        //accounts for the side borders you see on News Feed stories
        maxWidth: containerWidth - 2*storySidePadding
        
        layout: DockLayout {
        }
        
        Container {
            
            objectName: "coverImage"
            layout: AbsoluteLayout { }
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            
            ImageView {
                property int offsetY: 0
                id: likeImageView
                minHeight: conMan.source.getPropertyByName("likeStoryCoverPhotoHeight"); maxHeight: conMan.source.getPropertyByName("likeStoryCoverPhotoHeight")
                minWidth: containerWidth - 2*storySidePadding; maxWidth: containerWidth - 2*storySidePadding
                objectName: "likeImageView"
                scalingMethod: ScalingMethod.AspectFill
                layoutProperties: AbsoluteLayoutProperties {
                    id: imageLayoutProperties
                    
                    //Note: this formula is taken from UserProfile.qml, and is used to properly zoom and crop the cover photo
                    property real zoom: imageTracker.height && imageTracker.width ? Math.max(coverImage.height / imageTracker.height, coverImage.width / imageTracker.width) : 1
                    property int zoomedHeight: Math.floor(imageTracker.height * zoom)
                    property int zoomedWidth: Math.floor(imageTracker.width * zoom)
                    positionX: (coverImage.width - zoomedWidth) / 2 // Center the image horizontally
                    positionY: offsetY * (zoomedHeight / imageTracker)
                }
                imageSource: "asset:///images/coverPhotoBackground.png"
                attachedObjects: ImageTracker {
                    id: imageTracker
                    image: likeImageView.image
                }
                implicitLayoutAnimationsEnabled: false
            }
        }
    }
    
    Container {
        //used to make a spacing effect below the cover photo
        id: belowCoverContainer
        
        layoutProperties: AbsoluteLayoutProperties {
            positionX: 0
            positionY: conMan.source.getPropertyByName("likeStoryCoverPhotoHeight")
        }
        horizontalAlignment: HorizontalAlignment.Fill
        
        minHeight: conMan.source.getPropertyByName("likeStoryCoverPhotoHeight")/2
        maxHeight: conMan.source.getPropertyByName("likeStoryCoverPhotoHeight")/2
        
        background: Color.White
    }
    
    Container {  id: profilePicContainer
    
        layoutProperties: AbsoluteLayoutProperties {
            positionX: 0
            positionY: conMan.source.getPropertyByName("likeStoryCoverPhotoHeight")/2 - profilePicture.sidePadding
        }
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
    
        leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        
        verticalAlignment: VerticalAlignment.Center
        overlapTouchPolicy: OverlapTouchPolicy.Allow
        
        ProfilePicture { 
            id: profilePicture
            
            onClicked: {
                likeStoryContainer.profilePictureClicked();
            }
        }
        
        
    }
    
    Container {
        
        id: nameContainer
        
        layoutProperties: AbsoluteLayoutProperties {
            positionX: conMan.source.getPropertyByName("defaultLargeProfilePicSize") + profilePicture.sidePadding + conMan.source.getPropertyByName("defaultMediumPadding")*2
            positionY: conMan.source.getPropertyByName("likeStoryCoverPhotoHeight")/2 - profilePicture.sidePadding
        }
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        maxWidth: containerWidth - conMan.source.getPropertyByName("defaultLargeProfilePicSize") - profilePicture.sidePadding*2 - storySidePadding*2 - conMan.source.getPropertyByName("defaultMediumPadding")*2
        
        CustomLabel { id: nameLabel
            bottomMargin: 0
            multiline: true
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            
            horizontalAlignment: HorizontalAlignment.Fill
            shadowColor: Color.Black
            shadowOffset: 2
            
            maxLineCount: 2
            
            overlapTouchPolicy: OverlapTouchPolicy.Allow
            
            textStyle.fontWeight: FontWeight.W500
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 9
            textStyle.color: Color.White
            
            //nameContainer.maxWidth - verifiedCheck.maxWidth
            maxWidth: containerWidth - conMan.source.getPropertyByName("defaultLargeProfilePicSize") - profilePicture.sidePadding*2 - storySidePadding*2 - conMan.source.getPropertyByName("defaultMediumPadding")*2 - conMan.source.getPropertyByName("pageVerifiedCheckImageHeight");
        
        }
        ImageView {
            id: verifiedCheck
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: -1
            }
            
            visible: likeStoryContainer.isVerified
            imageSource: "asset:///images/pages/page_verified.png"
            
            scalingMethod: ScalingMethod.AspectFit
            
            leftPadding: conMan.source.getPropertyByName("defaultSmallPadding");
            
            minHeight: conMan.source.getPropertyByName("pageVerifiedCheckImageHeight");
            maxHeight: conMan.source.getPropertyByName("pageVerifiedCheckImageHeight");
            minWidth: conMan.source.getPropertyByName("pageVerifiedCheckImageHeight");
            maxWidth: conMan.source.getPropertyByName("pageVerifiedCheckImageHeight");
            
            verticalAlignment: VerticalAlignment.Bottom
            horizontalAlignment: HorizontalAlignment.Left
        }
    
    }
    
    Container {
        
        layoutProperties: AbsoluteLayoutProperties {
            positionX: conMan.source.getPropertyByName("defaultLargeProfilePicSize") + profilePicture.sidePadding + conMan.source.getPropertyByName("defaultMediumPadding")*2
            positionY: conMan.source.getPropertyByName("likeStoryCoverPhotoHeight") + profilePicture.sidePadding
        }
        
        leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        minHeight: conMan.source.getPropertyByName("likeStoryCoverPhotoHeight")/2
        maxHeight: conMan.source.getPropertyByName("likeStoryCoverPhotoHeight")/2
        
        
        Container {
            verticalAlignment: VerticalAlignment.Bottom
            horizontalAlignment: HorizontalAlignment.Fill
            
            layout: StackLayout {
                orientation: LayoutOrientation.TopToBottom
            }
            
            CustomLabel { id: fanCountLabel
                topMargin: 0
                multiline: true
                
                overlapTouchPolicy: OverlapTouchPolicy.Allow
                
                bottomMargin: 0
                
                textStyle.fontWeight: FontWeight.W500
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 5
                textStyle.color: Color.LightGray
                
                //topPadding: conMan.source.getPropertyByName("defaultLargePadding")
                
                visible: text.length > 0
            }
            CustomLabel { id: talkingAboutLabel
                topMargin: 0
                multiline: true
                
                overlapTouchPolicy: OverlapTouchPolicy.Allow
                
                bottomMargin: 0
                
                textStyle.fontWeight: FontWeight.W500
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 5
                textStyle.color: Color.LightGray
                
                topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                
                visible: text.length > 0
            }
        }
    
    }
    
    Container {
        
        //TODO: Update layout location when Like button support is added
        //Note: This is set to visible=false at all times as the back-end has not been completed
        
        layoutProperties: AbsoluteLayoutProperties {
            positionX: containerWidth - storySidePadding*2 - conMan.source.getPropertyByName("defaultLargeProfilePicSize")/2 - profilePicture.sidePadding*2;
            positionY: conMan.source.getPropertyByName("defaultLargeProfilePicSize")
        }
        
        CustomButton { 
            id: likeButton; 
            
            visible: false
            
            minWidth:        conMan.source.getPropertyByName("defaultLargeProfilePicSize")/2 + profilePicture.sidePadding*2
            maxWidth:        conMan.source.getPropertyByName("defaultLargeProfilePicSize")/2 + profilePicture.sidePadding*2
            minHeight:       conMan.source.getPropertyByName("defaultLargeProfilePicSize")/2 + profilePicture.sidePadding*2
            maxHeight:       conMan.source.getPropertyByName("defaultLargeProfilePicSize")/2 + profilePicture.sidePadding*2
            
            imageSource: "asset:///images/pages/page-action-icon-like.png"
            //bgNormal: "asset:///images/pages/page-action-buttons.amd"
            //bgPressed: "asset:///images/pages/page-action-buttons-active.amd"
            
            onClicked: {
                likeStoryContainer.likeClicked();
            }
        }
    }
        
    
}
