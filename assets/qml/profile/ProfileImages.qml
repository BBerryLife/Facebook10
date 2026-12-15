import bb.cascades 1.0
import "../../constants.js" as Constants
import "../controls"
import "../.."

Container { id: root
    property alias profileImageSource: profilePicture.imageSource
    property alias profilePictureAvailable: profilePicture.profilePictureAvailable
    property alias name: nameLabel.text
    property alias description: descriptionLabel.text

    property alias isClicked: coverPhotoContainer.isClicked
    property alias coverPhotoAvailable: coverPhotoContainer.isClickable
    
    property bool isVerified: false

    signal profilePictureClicked
    signal coverClicked
    
    attachedObjects: ConstantsManager { id: conMan }

    layout: DockLayout {}

    overlapTouchPolicy: OverlapTouchPolicy.Allow

    horizontalAlignment: HorizontalAlignment.Fill

    Container {
        horizontalAlignment: HorizontalAlignment.Fill

        CustomContainer { id: coverPhotoContainer
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill

            onClicked: {
                if (coverPhotoAvailable) {
                    root.coverClicked();
                }
            }
        }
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
    }

    ClickableImageView { id: textGradient
        imageSource: "asset:///images/carousel/photo_carousel_gradient.png"

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill

        opacity: 0.5

        overlapTouchPolicy: OverlapTouchPolicy.Allow

        isClickable: root.coverPhotoAvailable

        onClicked: {
            root.coverClicked();
        }

    }
    
    Container { id: profilePicAndNameContainer
        verticalAlignment: VerticalAlignment.Center
        leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        topPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        
        overlapTouchPolicy: OverlapTouchPolicy.Allow
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        ProfilePicture { id: profilePicture
            onClicked: {
                root.profilePictureClicked();
            }
        }
        
        Container {  id: nameLabelContainer
            leftPadding: conMan.source.getPropertyByName("defaultLargePadding")
            rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            
            verticalAlignment: VerticalAlignment.Center
            overlapTouchPolicy: OverlapTouchPolicy.Allow
            Container {
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                CustomLabel { id: nameLabel
                    bottomMargin: 0
                    multiline: true
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: -1
                    }
                    shadowColor: Color.Black
                    shadowOffset: 2
                    
                    maxLineCount: 2
                    
                    overlapTouchPolicy: OverlapTouchPolicy.Allow
                    
                    textStyle.fontWeight: FontWeight.W500
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: Constants.PROFILE_HEADER_NAME_FONT_SIZE
                    textStyle.color: Color.White
                }
                 ImageView {
                     id: verifiedCheck
                    
                     visible: root.isVerified
                     imageSource: "asset:///images/pages/page_verified.png"
                     
                     scalingMethod: ScalingMethod.AspectFit
                     
                     leftMargin: conMan.source.getPropertyByName("defaultMediumPadding");
                     
                     minHeight: conMan.source.getPropertyByName("pageVerifiedCheckImageHeight");
                     maxHeight: conMan.source.getPropertyByName("pageVerifiedCheckImageHeight");
                     minWidth: conMan.source.getPropertyByName("pageVerifiedCheckImageHeight");
                     maxWidth: conMan.source.getPropertyByName("pageVerifiedCheckImageHeight");
                     
                     verticalAlignment: VerticalAlignment.Bottom
                     horizontalAlignment: HorizontalAlignment.Left
                 }
                
            }
            CustomLabel { id: descriptionLabel
                topMargin: 0
                multiline: true
                
                overlapTouchPolicy: OverlapTouchPolicy.Allow
                
                bottomMargin: 0
                
                shadowColor: Color.Black
                shadowOffset: 2
                
                textStyle.fontWeight: FontWeight.W500
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 6
                textStyle.color: Color.White
                
                topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                
                visible: text.length > 0
            }
            
            onTouch: {
                if (event.isUp()) {
                    coverPhotoContainer.clicked();
                }
            }
        }
        
        
        
    }
}
