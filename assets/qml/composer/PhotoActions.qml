import bb.cascades 1.0
import "../.."

Container { id: root
    signal takePhotoClicked
    signal photoLibraryClicked
    
    attachedObjects: ConstantsManager { id: conMan }

    horizontalAlignment: HorizontalAlignment.Fill

    leftPadding:   conMan.source.getPropertyByName("defaultSmallPadding")
    rightPadding:  conMan.source.getPropertyByName("defaultSmallPadding")
    topPadding:    conMan.source.getPropertyByName("defaultSmallPadding")
    bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")

    minHeight:       conMan.source.getPropertyByName("composerPhotoActionsContainerHeight")
    preferredHeight: conMan.source.getPropertyByName("composerPhotoActionsContainerHeight")
    maxHeight:       conMan.source.getPropertyByName("composerPhotoActionsContainerHeight")
    
    ComposerButton {
        title: qsTrId("capture_a_photo")
        horizontalAlignment: HorizontalAlignment.Fill
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }        

        onClicked: {
            root.takePhotoClicked();
        }
    }
    
    ComposerButton {
        id: galleryButton
        title: qsTrId("choose_from_gallery")
        horizontalAlignment: HorizontalAlignment.Fill
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
                
        onClicked: {
            root.photoLibraryClicked();   
        }
    }

    onFocusedChanged: {
        if (focused === true) {
            galleryButton.requestFocus();
        }
    }
}
