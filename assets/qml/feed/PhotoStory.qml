import bb.cascades 1.0
import com.facebook.bb10 1.0

import "../../constants.js" as Constants
import "../controls"
import "../.."

Container { id: root
    objectName: "photoStoryContainer"
    clipContentToBounds: false

    property int dispWidth: dd.screenWidth
    property int dispHeight: dd.screenHeight
    property int containerWidth: dd.screenWidth
    property alias prefWidth: photoImageView.preferredWidth
    property alias prefHeight: photoImageView.preferredHeight

    //TODO: don't show the shadow until we can fix it to display properly
    property bool shadowVisible: false
    
    property alias imageSource: photoImageView.imageSource
    
    property bool isOverflow: true
    property real overflowAdjustmentX: -1 * (conMan.source.getPropertyByName("storyBodyContainerSidePadding") + 20 - conMan.source.getPropertyByName("singlePhotoDisplayGap")/2)
    
    property real adjustmentX: root.isOverflow ? root.overflowAdjustmentX : 0.0
    
    property bool isVideo: false
    property bool isStickerComment: false

    property alias tapHandler: tapHandler
    property string a11yName: isVideo ? qsTrId("photostory_fbvideo_screenreader_name") : qsTrId("photostory_photo_screenreader_name")
    property string a11yDescription: ""
    
    signal photoClicked
    signal setOtherPortraitDimensions;
    signal setOtherLandscapeDimensions;
    
    layout: AbsoluteLayout {}
    horizontalAlignment: HorizontalAlignment.Center
    
    function reset() {
        photoImageView.resetImage();
    }
    
    implicitLayoutAnimationsEnabled: false

    onCreationCompleted: {
        if (root.accessibility !== undefined) {
            root.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11yCustomContainer.qml", root);
        }
    }

    onSetOtherPortraitDimensions: {
        //by default do nothing extra
    }

    onSetOtherLandscapeDimensions: {
        //by default do nothing extra
    }
    
    onIsStickerCommentChanged: {
        compatibilityManager.setFocusable(photoImageView,!isStickerComment);
    }


    attachedObjects: [
        ConstantsManager { id: conMan },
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
                    root.setOtherPortraitDimensions();
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                    root.setOtherLandscapeDimensions();
                }
            }
        },
        A11yLoader { id: a11yLoader }

    ]
    Container { id: imageViewContainer
        horizontalAlignment: HorizontalAlignment.Center
        maxHeight: dd.screenHeight * 0.75
        minWidth:        photoImageView.preferredWidth
        preferredWidth:  photoImageView.preferredWidth
        maxWidth:        photoImageView.preferredWidth
        implicitLayoutAnimationsEnabled: false
        layout: DockLayout { }
        layoutProperties: AbsoluteLayoutProperties {
            positionX: root.adjustmentX
            positionY: 0
        }

        ImageView { id: shadowImageView
            visible: shadowVisible
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            implicitLayoutAnimationsEnabled: false
            imageSource: "asset:///images/feed/PhotoStretchableShadow.amd"
            scalingMethod: ScalingMethod.Fill
        }
        
        Container {
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Center
            topPadding: 4 // the shadow nine slice top padding, left here until design units support nine slice

            layout: DockLayout { }

            Container { id: grayBackground
                verticalAlignment: VerticalAlignment.Top
                horizontalAlignment: HorizontalAlignment.Center
                minWidth:        photoImageView.preferredWidth
                preferredWidth:  photoImageView.preferredWidth
                maxWidth:        photoImageView.preferredWidth
                implicitLayoutAnimationsEnabled: false

                background: Color.create(Constants.EMPTY_PHOTO_BACKGROUND)
            }

            ImageView { id: photoImageView; objectName: "photoImageView"
                property real strictWidth: containerWidth - 
                (root.isOverflow ? conMan.source.getPropertyByName("singlePhotoDisplayGap") : 
                                   conMan.source.getPropertyByName("singleNestedPhotoDisplayGap"))

                preferredWidth: strictWidth
                horizontalAlignment: HorizontalAlignment.Center
                scalingMethod: ScalingMethod.AspectFit
                loadEffect: ImageViewLoadEffect.None
                implicitLayoutAnimationsEnabled: false
                imageSource: "asset:///images/albumPlaceholder.png" 

                gestureHandlers: [
                    TapHandler { id: tapHandler
                        onTapped: {
                            root.photoClicked();
                        }
                    }
                ]

                onImageChanged: {
                    grayBackground.visible = (image == null);
                    playButton.visible = isVideo && (image!=null);
                }

                onCreationCompleted: {
                    compatibilityManager.setFocusable(photoImageView, !isStickerComment);
                }
            }

            ImageView { id: playButton
                visible: false
                verticalAlignment: VerticalAlignment.Center
                horizontalAlignment: HorizontalAlignment.Center
                minWidth:        conMan.source.getPropertyByName("videoPlayButtonSize")
                preferredWidth:  conMan.source.getPropertyByName("videoPlayButtonSize")
                maxWidth:        conMan.source.getPropertyByName("videoPlayButtonSize")
                minHeight:       conMan.source.getPropertyByName("videoPlayButtonSize")
                preferredHeight: conMan.source.getPropertyByName("videoPlayButtonSize")
                maxHeight:       conMan.source.getPropertyByName("videoPlayButtonSize")

                overlapTouchPolicy: OverlapTouchPolicy.Allow
                touchPropagationMode: TouchPropagationMode.PassThrough

                imageSource: "asset:///images/feed/Play@2x.png"
                scalingMethod: ScalingMethod.AspectFit
            }
        }
    }
}
