import bb.cascades 1.0
import "../controls"
import "../.."

Container {
    id: root
    objectName: "multiPhotoContainer"
    
    property bool isOverflow: true
    property string a11yName: ""
    property string a11yDescription: ""
    property int maxImageFrames: 5
    property int numberOfPhotos: 0
    property real proportion: 0.6         // use 60% of screen height
    property real containerHeight: proportion * dd.screenHeight 

    signal multiPhotoClicked(string id)
    

    function setNumberOfPhotos(number) {
        root.numberOfPhotos = (number > root.maxImageFrames ? root.maxImageFrames: number);
        
        photosContainer.removeAll();
        if (photosContainer.count() < root.numberOfPhotos) {
            for (var i = photosContainer.count(); i < root.numberOfPhotos; i++) {
                var newPhoto = photo.createObject(photosContainer);
                photosContainer.add(newPhoto);
            }
        }
        
        for (var j = 0; j < photosContainer.count(); ++j) {
            photosContainer.at(j).a11yName = qsTrId("multiphotostory_photo_screenreader_name", root.numberOfPhotos).arg(j+1)
        }
    }

    function assignImagesToFrames() {
        // This function transfers ClickableImageViews from the list of MultiPhotoStoryPhotoCells in photosContainer
        // to displayable containers in the photo layout. This can be modified to provide alternate assignments based 
        // on image and display characteristics. 
        
        // reset visibility of frames
        row1Cell2PhotoContainer.visible = false;
        row2Cell3PhotoContainer.visible = false;
        row2Cell2PhotoContainer.visible = false;
        
        switch (root.numberOfPhotos) {
            case 5:  // for 5 images, put second image in row1 not row2
                loadDisplayContainer(row2Cell3PhotoContainer, 4);
                loadDisplayContainer(row2Cell2PhotoContainer, 3);
                loadDisplayContainer(row2Cell1PhotoContainer, 2);
                loadDisplayContainer(row1Cell2PhotoContainer, 1);
                loadDisplayContainer(row1Cell1PhotoContainer, 0);
                break;
            case 4:
                loadDisplayContainer(row2Cell3PhotoContainer, 3);
                // fall through
            case 3:
                loadDisplayContainer(row2Cell2PhotoContainer, 2);
                // fall through
            case 2:
                loadDisplayContainer(row2Cell1PhotoContainer, 1);
                loadDisplayContainer(row1Cell1PhotoContainer, 0);
                break;
            default:
                // no action
                break;
        }
    }
    
    function loadDisplayContainer (displayContainer, photoIndex) {
        displayContainer.removeAll();
        displayContainer.add( photosContainer.at(photoIndex).imageView ); 
        displayContainer.visible = true;
    }
    

    Container {
        id: photoLayoutContainer
        objectName: "photoLayoutContainer"

        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        implicitLayoutAnimationsEnabled: false
        layout: StackLayout {}
        minHeight: containerHeight
        maxHeight: containerHeight
        preferredHeight: containerHeight

        Container {
            id: upperPhotoRow
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1  // vertical ratio
            }
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }

            Container {
                id: row1Cell1PhotoContainer
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1  // horizontal ratio
                }
            }
            Container {
                // spacing gap
                visible: row1Cell2PhotoContainer.visible
                verticalAlignment: VerticalAlignment.Fill
                minWidth: conMan.source.getPropertyByName("defaultSmallPadding")
                maxWidth: minWidth
                preferredWidth: minWidth
            }
            Container {
                id: row1Cell2PhotoContainer
                visible: false
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1  // horizontal ratio
                }
            }
        }  // upperPhotoRow
        
        Container {
            // row spacing gap
            minHeight: conMan.source.getPropertyByName("defaultSmallPadding")
            horizontalAlignment: HorizontalAlignment.Fill
            maxHeight: minHeight
            preferredHeight: minHeight
        }

        Container {
            id: lowerPhotoRow
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1  // vertical ratio
            }
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }

            Container {
                id: row2Cell1PhotoContainer
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1  // horizontal ratio
                }
            }
            Container {
                // spacing gap
                visible: row2Cell2PhotoContainer.visible
                verticalAlignment: VerticalAlignment.Fill
                minWidth: conMan.source.getPropertyByName("defaultSmallPadding")
                maxWidth: minWidth
                preferredWidth: minWidth
            }
            Container {
                id: row2Cell2PhotoContainer
                visible: false
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1  // horizontal ratio
                }
            }
            Container {
                // spacing gap
                visible: row2Cell3PhotoContainer.visible
                verticalAlignment: VerticalAlignment.Fill
                minWidth: conMan.source.getPropertyByName("defaultSmallPadding")
                maxWidth: minWidth
                preferredWidth: minWidth
            }
            Container {
                id: row2Cell3PhotoContainer
                visible: false
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1  // horizontal ratio
                }
            }

        }  // lowerPhotoRow
    }  // multiPhotoContainer


    // This container is not displayed. It is used to hold the images to be loaded and assigned.
    Container { 
        id: photosContainer
        objectName: "photosContainer"
        visible: false
    }


    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        ComponentDefinition {
            id: photo
            content : MultiPhotoStoryPhotoCell {
                id: photoStory

                onPhotoCellClicked: {
                    root.multiPhotoClicked(objectId);
                }
            }
        } //,     not using orientationHandler for this delivery
//        OrientationHandler {
//            id: handler
//            onCreationCompleted: {
//                if (orientation == UIOrientation.Portrait) {
//                    // make some ui changes related to portrait
//                    root.containerHeight = root.proportion * dd.screenHeight;
//                } else if (orientation == UIOrientation.Landscape) {
//                    // make some ui changes related to landscape
//                    root.containerHeight = root.proportion * dd.screenWidth;
//                }
//            }
//            onOrientationAboutToChange: {
//                if (orientation == UIOrientation.Portrait) {
//                    // make some ui changes related to portrait
//                    root.containerHeight = root.proportion * dd.screenHeight;
//                } else if (orientation == UIOrientation.Landscape) {
//                    // make some ui changes related to landscape
//                    root.containerHeight = root.proportion * dd.screenWidth;
//                }
//            }
//        }
    ]
}
