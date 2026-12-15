import bb.cascades 1.4
import bb.displayInfo 1.0
import bb.social.util.imageLoad 1.0

Container {
    
    id: imagePreviewerContainer
    objectName: "imagePreviewerContainer"
    
    property bool  showDelete: false
    property string imageToDelete: ""
    
    property string imagePath
    onImagePathChanged: {
        imageTracker.image = imageLoad.loadImage(imagePath, 0, 0);
    }
    
    attachedObjects: [
        
        DisplayInfo {
            id: display
        },
        
        ImageLoad {
            id: imageLoad
        }, 
        
        OrientationHandler {
            id: orientationHandler
        }
    ]
    
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    
    navigation {
        focusPolicy: NavigationFocusPolicy.NotFocusable
    }
    
    layout: DockLayout {
    }

    Container {
        
        visible: imageLoading.running
        
        layout: DockLayout {
        }
        
        minWidth: orientationHandler.orientation == UIOrientation.Landscape ?  display.pixelSize.height : display.pixelSize.width
        maxWidth: orientationHandler.orientation == UIOrientation.Landscape ?  display.pixelSize.height : display.pixelSize.width
        
        horizontalAlignment: HorizontalAlignment.Fill
        
        ActivityIndicator {
            id: imageLoading
            
            running: true
            minHeight: ui.du(35)
            
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Center
            
            accessibility {
                name: qsTr("Loading photo") + Retranslate.onLanguageChanged
            }
        }
    
    }
    
    ImageView {
        id: previewImageView
        objectName: "previewImageView"
        
        minWidth: orientationHandler.orientation == UIOrientation.Landscape ?  display.pixelSize.height : display.pixelSize.width
        maxWidth: orientationHandler.orientation == UIOrientation.Landscape ?  display.pixelSize.height : display.pixelSize.width
        
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        
        accessibility {
            name: ListItemData.a11yName
        }
        
        visible: !imageLoading.running
        
        // maintain aspect ratio...
        scalingMethod: ScalingMethod.AspectFill
        
        attachedObjects: [
            ImageTracker {
                id: imageTracker
                
                onStateChanged: {
                    if (state == ResourceState.Loaded) {
                        previewImageView.image = image;
                        imageLoading.running = false;
                    }
                }
            }
        ]
        
        navigation {
            focusPolicy: NavigationFocusPolicy.Focusable
        }
    }
    
    Container {
        
        id: imageDeleteButton
        objectName: "imageDeleteButton"
        
        layout: StackLayout {
            orientation: LayoutOrientation.RightToLeft
        }
        horizontalAlignment: HorizontalAlignment.Right
        verticalAlignment: VerticalAlignment.Top
        leftPadding: ui.du(1)
        
        visible: imagePreviewerContainer.showDelete
        
        ImageView {
            id: deletePhotoButton
            imageSource: "asset:///images/ic_photo_delete.png"
            
            onTouch: {
                imagePreviewerContainer.imageToDelete = imagePreviewerContainer.imagePath;
            }
        }
        
        navigation {
            focusPolicy: NavigationFocusPolicy.Focusable
        }
        
        eventHandlers: [
            TrackpadHandler {
                id: trackPadHand
                
                onTrackpad: {
                    
                    switch (event.trackpadEventType) {
                        
                        case 4: { //TrackpadEventType.Release:
                                imagePreviewerContainer.imageToDelete = imagePreviewerContainer.imagePath
                                break;
                        }
                    }
                }
            }
        ]
    }
}
