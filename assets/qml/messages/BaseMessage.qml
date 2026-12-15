import bb.cascades 1.0
import "../controls"
import "../.."

Container { id: root
    signal copyActionItemTriggered(string text)
    signal messageTapped(variant indexPath)
    signal retryClicked(variant indexPath)
    
    property alias senderName: sender.text
    property alias body : bodyMessage.text
    
    property alias statusText: statusMessage.text
    property alias readReceiptReceived: readReceiptCheckmark.visible
    property alias failed: failedIcon.visible
    
    property alias isTyping: bodyMessage.isTyping
    property alias isSending: bodyMessage.isSending
    property alias bubbleEnabled: bodyMessage.enabled
    
    property variant indexPath
    
    property bool isUser: true
    property bool isRightAligned: isUser
    property bool showSender: true
    property alias isFlipped: bodyMessage.isFlipped
    
    property variant shareView : null
    property variant photosView: null
    property variant attachmentsView: null
    property variant stickerView : null

	property real containerWidth: dd.screenWidth

    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
        },
        ImagePaintDefinition {
            id: profilePicShadow
            imageSource: "asset:///images/messages/chrome-photo-shadow.amd";
        }
    ]

    rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
    leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
    bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
    
    preferredWidth: containerWidth

//    onCreationCompleted: {
//        root.body = "Hello"
//        root.senderName = "Bam"
//        root.isUser = true;
//        
//        addPhotos(3);
//        photosView.addPhotos(6);
//        failedIcon.visible = true
//        
//        addShare();
//        addAttachments();
//        attachmentsView.addAttachment("Hame", "", "asset:///images/messages/file_richtext.png");
//        attachmentsView.addAttachment("Hame", "", "asset:///images/messages/file_richtext.png");
//        attachmentsView.addAttachment("Hame", "", "asset:///images/messages/file_richtext.png");
//    }

    function addShare() {
        var component = Qt.createComponent("MessageShareView.qml");
        shareView = component.createObject(root);
        shareView.topMargin = 10;
        bodyMessage.addBelow(shareView);
    }
    
    function addPhotos(numPhotosPerRow) {
        var component = component = Qt.createComponent("MessagePhotosView.qml");
        photosView = component.createObject(root);
        photosView.updatePhotosPerRow(numPhotosPerRow);
        photosView.topMargin = conMan.source.getPropertyByName("defaultSmallPadding");
        bodyMessage.addBelow(photosView);
    }
    
    function addSticker() {
        var component = Qt.createComponent("MessageStickerView.qml");
        stickerView = component.createObject(root);
        stickerView.topMargin = conMan.source.getPropertyByName("defaultSmallPadding");
        bodyMessage.noBubble = true;
        bodyMessage.addBelow(stickerView);
    }
    
    function addAttachments() {
        var component = Qt.createComponent("MessageAttachmentsView.qml");
        attachmentsView = component.createObject(root);
        attachmentsView.topMargin = conMan.source.getPropertyByName("defaultSmallPadding");
        bodyMessage.addBelow(attachmentsView);
    }
    
    CustomLabel {
        id: sender
        textColor: Color.create("#6D7280")
        shadowColor: Color.White
        shadowOffset: 1

        visible : root.showSender && !root.isUser && text.length > 0

        textStyle.fontSize: FontSize.PointValue
        textStyle.fontSizeValue: 6
    }
    
    Container {
        topMargin: sender.text.length > 0 ? 5 : 0

        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }

        Container {
            background: profilePicShadow.imagePaint
            visible : !isRightAligned
            leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            
            layout: DockLayout { }
            
            ImageView {
                minHeight: conMan.source.getPropertyByName("defaultSmallProfilePicSize")
                minWidth:  conMan.source.getPropertyByName("defaultSmallProfilePicSize")
                maxHeight: conMan.source.getPropertyByName("defaultSmallProfilePicSize")
                maxWidth:  conMan.source.getPropertyByName("defaultSmallProfilePicSize")
                objectName: "profileImageView"
                imageSource: "asset:///images/personHuge.png"
                scalingMethod: ScalingMethod.AspectFill
            }
        }
    
        Container {
            preferredWidth: containerWidth
            implicitLayoutAnimationsEnabled: false
            topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            Container {
                horizontalAlignment: isRightAligned ? HorizontalAlignment.Right : HorizontalAlignment.Left
                
                layout : StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                
                implicitLayoutAnimationsEnabled: false
                
                ImageButton {
                    id: failedIcon
                    visible: false
                    defaultImageSource: "asset:///images/messages/error.png"
                    pressedImageSource: "asset:///images/messages/error.png"
                    verticalAlignment: VerticalAlignment.Center
                    
                    onClicked: {
                        root.retryClicked(root.indexPath);
                    }
                    
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: -1.0
                    }
                }
                
                MessageBubble {
                    id: bodyMessage
                    verticalAlignment: VerticalAlignment.Center
                    
                    maxWidth: containerWidth * 4 / 5
                    
                    isUser: root.isUser
                    isTyping: root.isTyping
                    isSending: root.isSending
                    isFailed: root.failed
                    isFlipped: root.isFlipped
                    
                    noBubble: false
                    
                    isClickable: !bodyMessage.noBubble && !isFailed && !isTyping && !isSending
                    
                    contextActions: ActionSet {
                        ActionItem {
                            title: qsTrId("copy")
                            imageSource: "asset:///images/messages/ic_copy.png"
                            onTriggered: {
                                root.copyActionItemTriggered(unescape(encodeURIComponent(bodyMessage.text)));
                            }
                            enabled: !bodyMessage.noBubble && (bodyMessage.text.length != 0)
                        }
                    }
                    
                    onClicked: {
                        root.messageTapped(root.indexPath);
                    }
                }
            }
            
            Container {
                visible : statusMessage.text.length > 0
                layout: StackLayout {orientation: LayoutOrientation.LeftToRight}
                horizontalAlignment: isRightAligned ? HorizontalAlignment.Right : HorizontalAlignment.Left
                
                Container {
                    ImageView {
                        id: readReceiptCheckmark
                        visible: false
                        imageSource: "asset:///images/messages/ConvoSeenCheckmark.png"
                    }
                    verticalAlignment: VerticalAlignment.Center
                    topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                    rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                }
                
                CustomLabel {
                    id: statusMessage
                    textColor: Color.create("#6D7280")
                    shadowColor: Color.White
                    shadowOffset: 1
                    
                    verticalAlignment: VerticalAlignment.Center
                    
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 6
                }
            }
        }
    }
    
    onCreationCompleted: {
        compatibilityManager.setFocusable(root, false);
    }

}
