import bb.cascades 1.0
import "../.."

Container {
    id: root
    
    property bool isCard: false
    
    property real containerWidth: dd.screenWidth
    property real containerHeight: dd.screenHeight
    property real bottomNavigationBarHeight: conMan.source.getPropertyByName("systemNavigationBarHeightPortrait")
    
    property alias audienceContainerOpen: audienceContainer.visible
    
    property alias friendsActive: bar.friendsActive
    property alias friendsVisible: bar.friendsVisible
    property alias placesActive: bar.placesActive
    property alias placesVisible: bar.placesVisible
    property alias cameraActive: bar.cameraActive
    property alias cameraVisible: bar.cameraVisible
    property alias albumActive: bar.albumActive
    property alias albumVisible: bar.albumVisible
    
    property alias audienceSource: bar.audienceSource
    
    property alias audienceVisible: bar.audienceVisible
    property alias audienceEditable: bar.audienceEditable
    property alias audienceLoaded: bar.audienceLoaded
    
    signal friendsClicked
    signal placesClicked
    signal cameraClicked
    signal albumClicked
    signal audienceClicked
    
    signal audienceContainerOpened
    
    signal shareTargetTypeChanged(int type)
    
    signal takePhotoClicked
    signal photoLibraryClicked
    
    signal barVisibilityChanged(bool visible)
    
    function addAudienceList(view) {
        audienceContainer.removeAll();
        audienceContainer.add(view);
    }
    
    function showBar() {
        attachmentBarFadeIn.play();
        root.barVisibilityChanged(true);
    }
    
    function showAudienceList() {
        audienceListFadeIn.play();
        root.barVisibilityChanged(false);
    }
    
    function requestAudienceButtonFocus() {
        bar.requestAudienceButtonFocus();
    }
    
    function showPhotoOptions() {
        // TODO: allow animation to be disabled when we don't want it
        photoOptionsFadeIn.play();
        root.barVisibilityChanged(false);
    }
    
    attachedObjects: [
        DisplayDimensions { id: dd },
        ConstantsManager { id: conMan },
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
                    root.containerHeight = dd.screenHeight;
                    root.bottomNavigationBarHeight = conMan.source.getPropertyByName("systemNavigationBarHeightPortrait")
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                    root.containerHeight = dd.screenWidth;
                    root.bottomNavigationBarHeight = conMan.source.getPropertyByName("systemNavigationBarHeightLand")
                }
            }
        },
        ParallelAnimation {
            id: attachmentBarFadeIn
            animations: [
                FadeTransition {
                    target: audienceContainer
                    fromOpacity: audienceContainer.opacity
                    toOpacity: 0.0
                    duration: 250
                },
                FadeTransition {
                    target: photoOptionsContainer
                    fromOpacity: photoOptionsContainer.opacity
                    toOpacity: 0.0
                    duration: 250
                },
                FadeTransition {
                    target: bar
                    fromOpacity: bar.opacity
                    toOpacity: 1.0
                    duration: 250
                }
            ]
        },
        ParallelAnimation {
            id: audienceListFadeIn
            animations: [
                FadeTransition {
                    target: bar
                    fromOpacity: bar.opacity
                    toOpacity: 0.0
                    duration: 250
                },
                FadeTransition {
                    target: photoOptionsContainer
                    fromOpacity: photoOptionsContainer.opacity
                    toOpacity: 0.0
                    duration: 250
                },
                FadeTransition {
                    target: audienceContainer
                    fromOpacity: audienceContainer.opacity
                    toOpacity: 1.0
                    duration: 250
                }
            ]
        },
        ParallelAnimation {
            id: photoOptionsFadeIn
            animations: [
                FadeTransition {
                    target: bar
                    fromOpacity: bar.opacity
                    toOpacity: 0.0
                    duration: 250
                },
                FadeTransition {
                    target: audienceContainer
                    fromOpacity: audienceContainer.opacity
                    toOpacity: 0.0
                    duration: 250
                },
                FadeTransition {
                    target: photoOptionsContainer
                    fromOpacity: photoOptionsContainer.opacity
                    toOpacity: 1.0
                    duration: 250
                }
            ]
        }
    ]
    
    minHeight: conMan.source.getPropertyByName("composerAttachmentBarHeight")
    
    minWidth: containerWidth
    preferredWidth: containerWidth
    maxWidth: containerWidth
    
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    
    layout: DockLayout {
    }
    
    ImageView {
        imageSource: "asset:///images/composer/background.amd"
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
    }
    
    ComposerAttachmentBar {
        id: bar
        
        visible: opacity != 0.0
        topPadding: 2
        
        verticalAlignment: VerticalAlignment.Top
        
        onFriendsClicked: {
            root.friendsClicked(); 
        }
        
        onPlacesClicked: {
            root.placesClicked(); 
        }
        
        onCameraClicked: {
            root.cameraClicked(); 
        }
        
        onAlbumClicked: {
            root.albumClicked();
        }
        
        onAudienceClicked: {
            root.audienceClicked(); 
        }
    }
    
    Container {
        id: audienceContainer
        horizontalAlignment: HorizontalAlignment.Fill
        
        topPadding: 5
        opacity: 0.0
        visible: opacity != 0.0
        
        preferredHeight: conMan.source.getPropertyByName("composerAudienceMinHeight") - (isCard ? bottomNavigationBarHeight : 0)
        onOpacityChanged: {
            //This is a piece of the connection going from the Composer/ShareAttachmentContainer and the
            //individual list items that make it up. 
            //
            //See src/composer/AudienceCell.cpp constructor for full explanation
            if(opacity == 1.0) {
                //after this audience container has been opened, we send a trigger to set
                //the focus to the currently selected item
                root.audienceContainerOpened();
            }
        }
    }
    
    Container {
        id: photoOptionsContainer
        horizontalAlignment: HorizontalAlignment.Fill
        
        topPadding: 5
        bottomPadding: 10
        
        opacity: 0.0
        visible: opacity != 0.0
        
        PhotoActions {
            id: photoActions
            onTakePhotoClicked: {
                root.takePhotoClicked();
            }
            
            onPhotoLibraryClicked: {
                root.photoLibraryClicked();
            }
        }
        onVisibleChanged: {
            if (visible === true) {
                photoActions.requestFocus();
            }
        }
    }
}

