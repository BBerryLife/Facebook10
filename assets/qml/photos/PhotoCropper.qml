import bb.cascades 1.0
import "../controls/"
import "../.."

Container { id: root
    signal cropRegionSelected(int left, int top, int right, int bottom)
    signal cancelClicked

    property bool topNavigationVisible : false
    property bool bottomNavigationVisible : false

    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill

    implicitLayoutAnimationsEnabled: false

    layout: DockLayout {
    }
    background: Color.Black

    property real width
    property real height

    property int touchOriginX
    property int touchOriginY
    property int lastFingerPosX
    property int lastFingerPosY
    property bool canMove: false
    property bool isPinching: false
    property bool isUploading: false

    property bool tapValid

    onTouchCapture: {
        tapValid = false;
    }

    function uploadingPhoto() {
        isUploading = true;
        prompt.text = isCoverPhoto ? qsTrId("uploading_cover_photo") : qsTrId("uploading_profile_picture");
        prompt.show();
        doneButton.buttonEnabled = false;
        cancelButton.buttonEnabled = false;
        activitySpinner.start();
    }

    function uploadingFailed() {
        isUploading = false;
        prompt.text = isCoverPhoto ? qsTrId("failed_to_upload_cover_photo") : qsTrId("failed_to_upload_profile_picture");
        prompt.show();
        reset();
    }

    function savingFailed() {
        isUploading = false;
        prompt.text = qsTrId("unable_to_save_photo_to_filesystem");
        prompt.show();
        reset();
    }
    
    function reset() {
        doneButton.buttonEnabled = true;
        cancelButton.buttonEnabled = true;
        activitySpinner.stop();
    }

    property bool isCoverPhoto: false

    property real cropWidth: isCoverPhoto ? width : conMan.source.getPropertyByName("photoCropperFrameSize")
    property real cropHeight: isCoverPhoto ? width / 2.7 : conMan.source.getPropertyByName("photoCropperFrameSize") // The ratio for the cover photo is about 2.7

    property real zoom: startingZoom

    property real minZoom: startingZoom
    property real maxZoom: Math.max(startingZoom * 10, 10)
    property real startingZoom: imageTracker.height && imageTracker.width ? Math.max(cropHeight / imageTracker.height, cropWidth / imageTracker.width) : 1

    property real imageHeightBeforeZoom: imageTracker.height
    property real imageWidthBeforeZoom: imageTracker.width
    property real imageHeightAfterZoom: imageHeightBeforeZoom * zoom
    property real imageWidthAfterZoom: imageWidthBeforeZoom * zoom

    // These are in the same units as the image
    property real centerOfCroppedImageX: (imageWidthBeforeZoom / 2.0) - (image.translationX / zoom)
    property real centerOfCroppedImageY: (imageHeightBeforeZoom / 2.0) - (image.translationY / zoom)
    property real leftOfCroppedImage: centerOfCroppedImageX - (cropWidth / 2) / zoom
    property real topOfCroppedImage: centerOfCroppedImageY - (cropHeight / 2) / zoom
    property real rightOfCroppedImage: centerOfCroppedImageX + (cropWidth / 2) / zoom
    property real bottomOfCroppedImage: centerOfCroppedImageY + (cropHeight / 2) / zoom

    onCreationCompleted: {
        if (!imageTracker.image) {
            activitySpinner.start();
            prompt.text = qsTrId("processing_image");
            prompt.show();
        }
    }

    gestureHandlers: PinchHandler {
        property real initialZoom;
        property real initialTranslationX;
        property real initialTranslationY;

        onPinchStarted: {
            if (isUploading || isCoverPhoto) {
                return;
            }
            initialZoom = zoom;
            initialTranslationX = image.translationX;
            initialTranslationY = image.translationY;
            isPinching = true;
        }
        onPinchUpdated: {
            if (isUploading || isCoverPhoto) return;
            zoom = initialZoom * event.pinchRatio;
            zoom = clamp(zoom, minZoom, maxZoom);

            var newTranslationX = initialTranslationX * event.pinchRatio;
            var newTranslationY = initialTranslationY * event.pinchRatio;

            var maxHorzTranslationMagnitude = Math.max(0, ((imageWidthBeforeZoom * zoom) - cropWidth) / 2);
            var maxVertTranslationMagnitude = Math.max(0, ((imageHeightBeforeZoom * zoom) - cropHeight) / 2);

            image.translationX = clamp(newTranslationX, -maxHorzTranslationMagnitude, +maxHorzTranslationMagnitude);
            image.translationY = clamp(newTranslationY, -maxVertTranslationMagnitude, +maxVertTranslationMagnitude);
        }
        onPinchEnded: {
            isPinching = false;
        }
        onPinchCancelled: {
            isPinching = false;
        }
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
                    root.width = dd.screenWidth;
                    root.height = dd.screenHeight;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.width = dd.screenHeight;
                    root.height = dd.screenWidth;
                }
            }
        }
    ]

    onTouch: {
        if (isUploading || imageTracker.width == 0 || event.isDown() && (!tapValid || isPinching)) {
            canMove = false;
            return;
        }

        if (event.isDown()) {
            lastFingerPosX = touchOriginX = event.windowX;
            lastFingerPosY = touchOriginY = event.windowY;
            canMove = true
        } else if (event.isMove() && canMove) {
            var newTranslationX = image.translationX + event.windowX - lastFingerPosX;
            var newTranslationY = image.translationY + event.windowY - lastFingerPosY;

            var maxHorzTranslationMagnitude = Math.max(0, (imageWidthAfterZoom - cropWidth) / 2);
            var maxVertTranslationMagnitude = Math.max(0, (imageHeightAfterZoom - cropHeight) / 2);

            image.translationX = clamp(newTranslationX, -maxHorzTranslationMagnitude, +maxHorzTranslationMagnitude);
            image.translationY = clamp(newTranslationY, -maxVertTranslationMagnitude, +maxVertTranslationMagnitude);

            lastFingerPosX = event.windowX;
            lastFingerPosY = event.windowY;
        } else if (event.isUp() || event.isCancel()) {
            canMove = false;
        }
    }

    function clamp(value, min, max) {
        if (value < min) {
            return min;
        } else if (value > max) {
            return max;
        }
        return value;
    }

    Container {
        id: photoAlignmentBox
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        layout: AbsoluteLayout { }
        ImageView {
            id: image
            scaleX: zoom
            scaleY: zoom
            layoutProperties: AbsoluteLayoutProperties {
                positionX: (root.width - imageTracker.width) / 2.0
                positionY: (root.height - imageTracker.height) / 2.0
            }
            image: imageTracker.image
            onTouch: {
                tapValid = true;
            }
            attachedObjects: [
                ImplicitAnimationController {
                    enabled: false
                },
                ImageTracker {
                    id: imageTracker
                    objectName: "imageTracker"
                    onImageChanged: {
                        activitySpinner.stop();
                        prompt.text = isCoverPhoto ? qsTrId("reposition_cover_photo") : qsTrId("move_and_scale_photo");
                        prompt.show();
                    }
                }
            ]
            implicitLayoutAnimationsEnabled: false
        }
        implicitLayoutAnimationsEnabled: false
    }

    Container { id: shadeContainer  // This is used to show the crop area for cover photo.
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        onTouch: {
            tapValid = true;
        }
        
        Container { id: leftShade
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            background: Color.Black
            opacity: 0.6
        }
        
        Container { id: centerShade
            verticalAlignment: VerticalAlignment.Fill
            preferredWidth: isCoverPhoto ? root.width : cropWidth
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: -1
            }
            
            Container { id: topCenterShade
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                background: Color.Black
                opacity: 0.6
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
            }
            
            Container { id: middleCenterShade
                layoutProperties: StackLayoutProperties {
                    spaceQuota: -1
                }
                horizontalAlignment: HorizontalAlignment.Fill
                layout: DockLayout { }
                preferredHeight: cropHeight
                
                Container { id: topWhiteLine
                    minHeight: 1
                    background: Color.White
                    horizontalAlignment: HorizontalAlignment.Fill
                    verticalAlignment: VerticalAlignment.Top
                }
                Container { id: bottomWhiteLine
                    minHeight: 1
                    background: Color.White
                    horizontalAlignment: HorizontalAlignment.Fill
                    verticalAlignment: VerticalAlignment.Bottom
                }
                Container { id: leftWhiteLine
                    minWidth: 1
                    background: Color.White
                    horizontalAlignment: HorizontalAlignment.Left
                    verticalAlignment: VerticalAlignment.Fill
                }
                Container { id: rightWhiteLine
                    minWidth: 1
                    background: Color.White
                    horizontalAlignment: HorizontalAlignment.Right
                    verticalAlignment: VerticalAlignment.Fill
                }
            }
            
            Container { id: bottomCenterShade
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                background: Color.Black
                opacity: 0.6
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
            }
        }
        
        Container { id: rightShade
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            background: Color.Black
            opacity: 0.6
        }
    }
    
    ActivityIndicator {
        id: activitySpinner
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
        minWidth: 100 // This is the second smallest size.
        visible: running
    }

    Prompt {
        id: prompt
        visible: false
        opacity: 0
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Center
        overlapTouchPolicy: OverlapTouchPolicy.Allow
    }

    Container {  // For positioning doneButton
        verticalAlignment: VerticalAlignment.Top
        horizontalAlignment: HorizontalAlignment.Right
        topPadding: conMan.source.getPropertyByName("defaultOverlayButtonScreenGap")
        rightPadding: conMan.source.getPropertyByName("defaultOverlayButtonScreenGap")
        CustomButton { id: doneButton
            visible: true
            title: qsTrId("done_title_for_generic_done_button_that_dismisses_a_view_this_needs_to_be_a_short_string_to_avoid_truncation_1")
            textColor: Color.White
            bgNormal: "asset:///images/carousel/photoviewer_DoneButton_Normal.amd"
            bgPressed: "asset:///images/carousel/photoviewer_DoneButton_Pressed.amd"
            preferredHeight: conMan.source.getPropertyByName("defaultOverlayButtonHeight")
            paddingLeft: conMan.source.getPropertyByName("defaultOverlayButtonSidePadding")
            paddingRight: conMan.source.getPropertyByName("defaultOverlayButtonSidePadding")
            textOffsetY: -2
            property bool buttonEnabled: true
            onClicked: {
                if (!buttonEnabled) {
                    return;
                }

                buttonEnabled = false;  // Prevent double tap.
                root.cropRegionSelected(Math.round(leftOfCroppedImage), Math.round(topOfCroppedImage), Math.round(rightOfCroppedImage), Math.round(bottomOfCroppedImage));
            }
        }
    }
    Container {
        verticalAlignment: VerticalAlignment.Top
        horizontalAlignment: HorizontalAlignment.Left
        topPadding: conMan.source.getPropertyByName("defaultOverlayButtonScreenGap")
        leftPadding: conMan.source.getPropertyByName("defaultOverlayButtonScreenGap")
        
        CustomButton { id: cancelButton
            visible: true
            title: qsTrId("back")
            textColor: Color.White
            bgNormal: "asset:///images/carousel/photoviewer_DoneButton_Normal.amd"
            bgPressed: "asset:///images/carousel/photoviewer_DoneButton_Pressed.amd"
            preferredHeight: conMan.source.getPropertyByName("defaultOverlayButtonHeight")
            paddingLeft: conMan.source.getPropertyByName("defaultOverlayButtonSidePadding")
            paddingRight: conMan.source.getPropertyByName("defaultOverlayButtonSidePadding")
            textOffsetY: -2
            property bool buttonEnabled: true
            onClicked: {
                if (!buttonEnabled) {
                    return;
                }

                buttonEnabled = false;  // Prevent double tap.
                root.cancelClicked();
            }
        }
    }
}
