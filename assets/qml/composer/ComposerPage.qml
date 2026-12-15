import bb.cascades 1.0
import "../controls"
import "../navigation"
import "../.."

Container { id: root
    property alias title: title.text
    property alias publishTitle: publishButton.title
    property alias canPublish: publishButton.enabled
    property alias canCancel: cancelButton.enabled 
    
    property alias isUploading: uploadingHolder.visible
    
    property real containerWidth: dd.screenWidth
    property real containerHeight: dd.screenHeight
    
    property bool keyboardVisible: false
    
    signal publishClicked
    signal cancelClicked
    
    function addUploader(view) {
        uploadingHolder.removeAll();
        uploadingHolder.add(view);
    }
    
    property variant navigationRight: BarButton {
        id: publishButton
        title: qsTrId("post__post_button_title")
        enabled: false
        onClicked: {
            root.publishClicked();
        }
    }
    
    property variant navigationLeft: BarButton {
        id: cancelButton
        title: qsTrId("cancel")
        onClicked: {
            root.cancelClicked();
        }
    }
    
    property variant navigationCenter: BarTitle {
        id: title
        text: ""
    }
    
    function addEditContainer(view) {
        editorHolder.removeAll();
        editorHolder.add(view);
    }
    
    function addAttachmentContainer(view) {
        attachmentContainer.removeAll();
        attachmentContainer.add(view);
    }
    
    onCancelClicked: {
        editorHolder.dropFocus();
    }
    
    layout: DockLayout {
    }
    
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    
    Container {
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        
        Container { id: editorHolder
            signal holdFocus
            signal dropFocus

            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
            
            horizontalAlignment: HorizontalAlignment.Fill
            
            onControlAdded: {
                holdFocus.connect(control.holdFocus);
                dropFocus.connect(control.dropFocus);
            }
        }
        
        Container { id: attachmentContainer
            preferredWidth: containerWidth
            
            layout: DockLayout {}
            
            horizontalAlignment: HorizontalAlignment.Fill
        }
    }
    
    Container {
        id: uploadingHolder

        layout: DockLayout {
        }
        
        background: Color.DarkGray
        visible: false
        opacity: 0.7
        
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill 
    }
    
    attachedObjects: [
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
                    root.containerHeight = dd.screenHeight;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                    root.containerHeight = dd.screenWidth;
                }
            }
        }
    ]
}

