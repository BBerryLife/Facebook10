import bb.cascades 1.0
import "../.."

Container { id: root
    property int numPhotosPerRow : 1
    property variant currentRow: null
    property variant imageViews: []
    
    property int defaultHeight : 0
    property int defaultWidth: 0
    
    function updatePhotosPerRow(num) {
        numPhotosPerRow = num;
        
        if (num == 1) {
            defaultWidth = conMan.source.getPropertyByName("dimensionForSinglePhotoInMessage");
            defaultHeight = conMan.source.getPropertyByName("dimensionForSinglePhotoInMessage");
        } else if (num == 2) {
            defaultWidth = conMan.source.getPropertyByName("dimensionForTwoPhotosInMessage");
            defaultHeight = conMan.source.getPropertyByName("dimensionForTwoPhotosInMessage");
        } else {
            defaultWidth = conMan.source.getPropertyByName("dimensionForMoreThanTwoPhotosInMessage");
            defaultHeight =  conMan.source.getPropertyByName("dimensionForMoreThanTwoPhotosInMessage");
        }
    }
    
    function addPhoto() {
        if (!currentRow || currentRow.controls.length % numPhotosPerRow == 0) {
            currentRow = row.createObject();
            root.add(currentRow);
        }
        
        var photo = photoDefinition.createObject();
        photo.width = defaultWidth;
        photo.height = defaultHeight;
        currentRow.add(photo);

        var views = imageViews;
        views.push(photo);
        imageViews = views;
    }   
    
    function removePhoto() {
        var views = imageViews;
        var view = views.pop();
        currentRow.remove(view);
        
        if (currentRow.controls.length == 0) {
            root.remove(currentRow);
            
            var count = root.controls.length;
            
            if (count > 0) {
                currentRow = root.controls[count - 1];
            } else {
                currentRow = null;
            }
        }
        
        imageViews = views;
    }
    
    function addPhotos(size) {
        // We have to use an intermediary variable
        // to prevent momentics from crashing 
        var currentSize = imageViews.length;
        
        if (currentSize == size) {
            return imageViews;
        }
        
        while (currentSize > size) {
            removePhoto();
            currentSize--;
        }
        
        while (currentSize < size) {
            addPhoto();
            currentSize++;
        }
        
        return imageViews;
    }
    
    topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
    bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
    
    onCreationCompleted: {
        updatePhotosPerRow(1);
    }
    
    attachedObjects: [
        ComponentDefinition { id: photoDefinition
            MessagePhoto {
            }
        },
        
        ComponentDefinition { id: row
            Container {
                bottomMargin: conMan.source.getPropertyByName("defaultXSmallPadding")
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
            }
        },
        
        ConstantsManager { id: conMan }
    ]
}
