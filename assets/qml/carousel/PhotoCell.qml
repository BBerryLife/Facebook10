import bb.cascades 1.0
import "../../constants.js" as Constants
import "../.."
import "../controls"

Container { id: root
    // == TESTING ==

    function testLookAndFeel() {
        photoImageView.imageSource = "asset:///test/images/test_photo.jpg";
    }

    // == IN PARAMETERS ==

    property variant controller: null

    property real containerHeight: dd.screenHeight
    property real containerWidth: dd.screenWidth

    property bool tapToPop: false
    property alias doneButtonVisible: doneButton.visible

    // == INTERFACE ==

    signal doneClicked()
    signal backKeyClicked()

    function reset() {
        zoom = 1.0;
        offsetX = offsetY = 0.0;
    }

    function showLoadingIndicator() {
        loadingIndicator.start();
    }
    function hideLoadingIndicator() {
        loadingIndicator.stop();
    }

    property bool useDefaultImage: true
    property bool blockImageMovement: false

    property real zoom: 1
    property real offsetX: 0.0
    property real offsetY: 0.0

    property alias isPinching: thePhotoCellPinchHandler.isPinching

    property real imageViewWidthBeforeZooming: jpgPixelWidth * jpgFitFactor
    property real imageViewHeightBeforeZooming: jpgPixelHeight * jpgFitFactor
    property real imageViewWidthAfterZooming: imageViewWidthBeforeZooming * zoom
    property real imageViewHeightAfterZooming: imageViewHeightBeforeZooming * zoom

    // == IMPLEMENTATION ==

    property bool topNavigationVisible : false
    property bool bottomNavigationVisible : false

    property double initialImageZoom : 1
    property double initialImageOffsetX: 0.0
    property double initialImageOffsetY: 0.0

    property real jpgFitFactor: Math.min(containerWidth / jpgPixelWidth, containerHeight / jpgPixelHeight)

    property real jpgPixelWidth: (tracker.width) ? tracker.width : 100
    property real jpgPixelHeight: (tracker.height) ? tracker.height : 100

    property int centerOfContainerX: containerWidth / 2.0
    property int centerOfContainerY: containerHeight / 2.0

    property int leftOfImage: centerOfContainerX - (imageViewWidthAfterZooming / 2.0) + offsetX
    property int topOfImage: centerOfContainerY - (imageViewHeightAfterZooming / 2.0) + offsetY
    property int rightOfImage: centerOfContainerX + (imageViewWidthAfterZooming / 2.0) + offsetX
    property int bottomOfImage: centerOfContainerY + (imageViewHeightAfterZooming / 2.0) + offsetY

    property int width
    property int height

    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill

    function updateOrientation(orientation) {
        if (orientation == UIOrientation.Portrait) {
            // make some ui changes related to portrait
            root.containerWidth = dd.screenWidth;
            root.containerHeight = dd.screenHeight;
        } else if (orientation == UIOrientation.Landscape) {
            // make some ui changes related to landscape
            root.containerWidth = dd.screenHeight;
            root.containerHeight = dd.screenWidth;
        }
    }

    attachedObjects: [
        DisplayDimensions { id: dd },
        LayoutUpdateHandler {
            onLayoutFrameChanged: {
                root.height = layoutFrame.height;
                root.width = layoutFrame.width;
            }
        },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                updateOrientation(handler.orientation);
            }
            onOrientationAboutToChange: {
                updateOrientation(orientation);
            }
            onOrientationChanged: {
                updateOrientation(orientation);
                if (root.controller.settleImage) root.controller.settleImage(photoImageView);
            }
        }
    ]

    layout: DockLayout {
    }

    background: Color.Black

    ImageView {
        id: defaultPhotoImageView
        visible: useDefaultImage

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill

        scalingMethod: ScalingMethod.AspectFit
        imageSource: "asset:///images/photoDefault.png"
    }

    ImageView {
        id: photoImageView
        visible: !useDefaultImage
        objectName: "photoImageView"
        imageSource: "asset:///images/photoDefault.png"

//        visible: !image.isNull()

        scaleX: root.zoom
        scaleY: root.zoom
        translationX: centerOfContainerX - (imageViewWidthBeforeZooming / 2.0) + offsetX
        translationY: centerOfContainerY - (imageViewHeightBeforeZooming / 2.0) + offsetY

        horizontalAlignment: HorizontalAlignment.Left
        verticalAlignment: VerticalAlignment.Top

        scalingMethod: ScalingMethod.AspectFit

        minWidth: imageViewWidthBeforeZooming
        maxWidth: imageViewWidthBeforeZooming
        minHeight: imageViewHeightBeforeZooming
        maxHeight: imageViewHeightBeforeZooming

        implicitLayoutAnimationsEnabled: false

        attachedObjects: [
            ImplicitAnimationController {
                enabled: false
            },
            ImageTracker {
                id: tracker
                image: photoImageView.image
            }
        ]

        onImageChanged: {
            loadingIndicator.stop();
        }

        contextActions: [
            ActionSet {
                objectName: "actionSet"
                actions: [
                    ActionItem {
                        enabled: !useDefaultImage
                        title: qsTrId("save_photo")
                        onTriggered: {
                            controller.savePhoto();
                        }
                        imageSource: "asset:///images/carousel/ic_save.png"
                    }
                ]
            }
        ]

        onCreationCompleted: {
            compatibilityManager.setFocusable(photoImageView, true);
            compatibilityManager.setDefaultHighlightEnabled(photoImageView,false);
        }
    }

    ActivityIndicator {
        id: loadingIndicator
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Center
        visible: running
        preferredWidth: 100
        preferredHeight: 100
    }

    Container {  // For positioning doneButton
        verticalAlignment: VerticalAlignment.Top
        horizontalAlignment: HorizontalAlignment.Right
        topPadding: 40
        rightPadding: 40

        CustomButton { id: doneButton
            objectName: "doneButton"
            visible: true
            overlapTouchPolicy: OverlapTouchPolicy.Allow
            title: qsTrId("done_title_for_generic_done_button_that_dismisses_a_view_this_needs_to_be_a_short_string_to_avoid_truncation_1")
            textColor: Color.White
            bgNormal: "asset:///images/carousel/photoviewer_DoneButton_Normal.amd"
            bgPressed: "asset:///images/carousel/photoviewer_DoneButton_Pressed.amd"
            preferredHeight: 60
            paddingLeft: 20
            paddingRight: 20
            textOffsetY: -2

            onClicked: {
                root.doneClicked();
            }
        }
    }

    // == GESTURE HANDLERS ==
    property variant photoCellPinchHandler : PhotoCellPinchHandler {
        id: thePhotoCellPinchHandler
        enabled: !blockImageMovement
    }

    onCreationCompleted: {
        compatibilityManager.emitSignalOnBackKey(root);
    }
}

