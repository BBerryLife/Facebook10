import bb.cascades 1.0
import "../.."

Container {
    id: root
    
    property int thumbnailCount: 0
    
    property bool uploadMultiplePhotos: true
    
    property int photoSize: 200
    property int photoSpacing: 20
    
    property bool showDeleteButtons: false
    
    signal photoAdded(string imageUrl)
    signal photoRemoved(string imageUrl);
    signal photoTapped(string imageUrl);
    
    function addPhoto(imageUrl, focusable) {
        if(!uploadMultiplePhotos && thumbnailCount > 0) {
            removeAllPhotos();
        } 
        
        var photoThumbnail = thumbnailComponent.createObject(thumbnails);
        photoThumbnail.imageUrl = imageUrl;
        if(!focusable) {
            compatibilityManager.setFocusable(photoThumbnail.photoThumb, false);
        }

		thumbnailCount += 1;
        thumbnails.add(photoThumbnail);
        
        root.photoAdded(imageUrl);
    }
    
    function addNoEditPhoto(imageUrl) {
        if(!uploadMultiplePhotos && thumbnailCount > 0) {
            removeAllPhotos();
        } 
        
        var photoNoEditThumbnail = thumbnailNoEditComponent.createObject(thumbnails);
        photoNoEditThumbnail.imageUrl = imageUrl;

		thumbnailCount += 1;
        thumbnails.add(photoNoEditThumbnail);
        
        root.photoAdded(imageUrl);
    }
    
    function removePhoto(thumbnail) {
        thumbnailCount -= 1;
        root.photoRemoved(thumbnail.imageUrl);
        thumbnails.remove(thumbnail);
    }
    
    function removeAllPhotos() {
        thumbnailCount = 0;
        while (thumbnails.count()) {
            root.photoRemoved(thumbnails.at(0).imageUrl);
            thumbnails.remove(thumbnails.at(0));
        }
    }
    
    attachedObjects: [
        ComponentDefinition {
            id: thumbnailComponent
            
            content: Container {
                id: thumbnail
                property alias imageUrl: photo.imageUrl
                property alias photoThumb: photo
                
                layout: DockLayout {}
	            PhotoThumbnail {
	                id: photo
                    objectName: "photo"
	                width: root.photoSize
	                height: root.photoSize
	                
	                leftMargin: 0
	                rightMargin: root.photoSpacing
	                
                    onImageTapped: root.photoTapped(photo.imageUrl);
	                
	                contextActions: [
	                    ActionSet {
	                        actions: [
	                            DeleteActionItem {
	                                onTriggered: {
	                                    root.removePhoto(thumbnail);
	                                }
	                            }
	                        ]
	                    }
	                ]
	            }
	            ImageView {
	                id: deleteButton
                    objectName: "deleteButton"
	                visible: root.showDeleteButtons
	                imageSource: "asset:///images/messages/attach_remove.png"
	                horizontalAlignment: HorizontalAlignment.Right
	                verticalAlignment: VerticalAlignment.Top
	                
	                onCreationCompleted: {
	                    compatibilityManager.setFocusable(deleteButton, true);
	                }
	                
	                gestureHandlers: TapHandler {
	                    onTapped: root.removePhoto(thumbnail)
	                }
	            }
	        }
        },
        ComponentDefinition {
            id: thumbnailNoEditComponent
            
            content: Container {
                id: thumbnailNoEdit
                property alias imageUrl: photoNoEdit.imageUrl
                
                layout: DockLayout {}
                PhotoThumbnail {
                    id: photoNoEdit
                    width: root.photoSize
                    height: root.photoSize
                    
                    leftMargin: 0
                    rightMargin: root.photoSpacing
                }
            }
        }
    ]
    
    ScrollView {
        id: scrollView
        horizontalAlignment: HorizontalAlignment.Fill
        
        scrollViewProperties {
            scrollMode: ScrollMode.Horizontal
        }

        property int rightmostScrollPosition: thumbnailsLayoutInfo.layoutFrame.width - scrollViewLayoutInfo.layoutFrame.width

        onRightmostScrollPositionChanged: {
            scrollView.scrollToPoint(rightmostScrollPosition, 0);
        }

        attachedObjects: LayoutUpdateHandler {
            id: scrollViewLayoutInfo
        }

        content: Container {
            id: thumbnails
            objectName: "thumbnails"            
            
            horizontalAlignment: HorizontalAlignment.Fill
            
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }

            attachedObjects : LayoutUpdateHandler {
                id: thumbnailsLayoutInfo
            }
        }   
    }
}
