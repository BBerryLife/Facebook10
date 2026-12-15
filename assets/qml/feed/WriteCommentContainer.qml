import bb.cascades 1.0

import "../../constants.js" as Constants
import "../composer"
import "../controls"
import "../.."

Container { id: root
    clipContentToBounds: false
    
    property bool transparentBackground: false
    property variant postTextColor: Constants.POST_BUTTON_TEXT_COLOR
    property alias text: editTextArea.text
    property int cursorIndex: editTextArea.editor.cursorPosition
    property bool isSending: false
    property bool isSameText: true
    property bool isPhotoAllowed: false
    property bool hasPhoto: photoSet.thumbnailCount > 0
    
    property alias paddingLeft: commentsContainer.leftPadding
    property alias paddingRight: commentsContainer.rightPadding
    property alias paddingTop: commentsContainer.topPadding
    property alias paddingBottom: commentsContainer.bottomPadding
    
    property alias buttonPaddingLeft: sendButton.paddingLeft
    property alias buttonPaddingRight: sendButton.paddingRight
    property alias buttonPaddingTop: sendButton.paddingTop
    property alias buttonPaddingBottom: sendButton.paddingBottom
    
    property int postButtonFontSize: Constants.COMMENT_POST_BUTTON_FONT_SIZE

    signal pictureButtonClicked
    signal postClicked(string comment)
    signal messageChanging(string text)
    signal matchString(string text)
    signal commentBarSizeChanged(int width, int height)
    signal photoAdded(string imageUrl)
    signal photoRemoved(string imageUrl)
    
    function setText(text) {
        editTextArea.text = text;
    }
    
    function setFormatLayer(formattingText) {
        formatLayer.text = formattingText;
    }
    
    function setCursorPosition(cursorPosition) {
        editTextArea.editor.cursorPosition = cursorPosition;
    }
    
    function clearText() {
        editTextArea.text = "";
    }
    
    function addPhoto(url, focusable) {
        photoSet.addPhoto(url, focusable);
    }
    
    function removePhoto() {
        photoSet.removeAllPhotos();
    }
    
    function setDomain(domain) {
        mirroringDomainURL.text = domain;
        mirroringDomainContainer.visible = true;
    }
    
    function clearDomain() {
        if ( mirroringDomainContainer.visible ) {
            mirroringDomainURL.text = "";
            mirroringDomainContainer.visible = false;
        }
    }

    horizontalAlignment: HorizontalAlignment.Fill

    preferredHeight: textAreasContainer.height + commentsContainer.topPadding + commentsContainer.bottomPadding + photoCommentsDividerContainer.height + mirroringDomainContainer.preferredHeight
    maxHeight: conMan.source.getPropertyByName("commentBarMaxHeight") + conMan.source.getPropertyByName("defaultMediumImageSize") + ( 2 * conMan.source.getPropertyByName("defaultSmallPadding") )

    attachedObjects: [
        ConstantsManager { id: conMan },
        LayoutUpdateHandler {
            onLayoutFrameChanged: {
                root.commentBarSizeChanged(layoutFrame.width, layoutFrame.height);
            }
        }
    ]

    layout: StackLayout {
        orientation: LayoutOrientation.TopToBottom
    }

    function setWriteCommentFocus() {
        editTextArea.requestFocus();
        if(editTextArea.textLength  <= 0 || isSameText || isSending) {
            compatibilityManager.setNavigationRightAllowed(textAreasContainer, false);
            compatibilityManager.setNavigationRightAllowed(editTextArea, false);
        }
    }
    
    Container { id: photoCommentsDividerContainer
        visible: transparentBackground
        
        property real height: 0.0
        
        bottomPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
        topMargin: 0
        bottomMargin: 0
        horizontalAlignment: HorizontalAlignment.Fill
        
        Container {
            background: Color.create(Constants.PHOTO_BUBBLE_DIVIDER_COLOR)
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Top
            
            minHeight: 2
            preferredHeight: 2
            maxHeight: 2
        }
        
        attachedObjects: LayoutUpdateHandler {
            onLayoutFrameChanged: {
                photoCommentsDividerContainer.height = layoutFrame.height;
            }
        }
    }

    Container{ id: commentsContainer
        background: transparentBackground ? Color.Transparent : Color.create("#eeeeee")
        
        leftPadding:   transparentBackground ? 0 : conMan.source.getPropertyByName("commentBarPadding")
        topPadding:    transparentBackground ? 0 : conMan.source.getPropertyByName("commentBarPadding")
        rightPadding:  transparentBackground ? 0 : conMan.source.getPropertyByName("commentBarPadding")
        bottomPadding: transparentBackground ? 0 : conMan.source.getPropertyByName("commentBarPadding")
        
        preferredHeight: Infinity
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        // The camera icon button for adding a picture to a comment
        Container { id: pictureButtonContainer
            visible: isPhotoAllowed
            verticalAlignment: VerticalAlignment.Bottom
            
            CustomButton { id: pictureButton
                objectName: "pictureButton"
                enabled: true

                paddingTop:    conMan.source.getPropertyByName("commentBarPadding")
                paddingBottom: conMan.source.getPropertyByName("commentBarPadding")
                
                imageSource: "asset:///images/comment/photo.png"
                imageWidth: conMan.source.getPropertyByName("commentBarPictureButtonIconSize")
                imageHeight: conMan.source.getPropertyByName("commentBarPictureButtonIconSize")
                
                onClicked: {
                    root.pictureButtonClicked();
                }
            
            }
            
            onCreationCompleted: {
                compatibilityManager.setNavigationLeftAllowed(pictureButtonContainer, false);
                compatibilityManager.setNavigationDownAllowed(pictureButtonContainer, false);
            }
        }
        
        Container { id: photoAndEditTextContainer
        
            layout: StackLayout {
                orientation: LayoutOrientation.TopToBottom
            }
            
            PhotoSet { id: photoSet
                horizontalAlignment: HorizontalAlignment.Fill
                visible: root.hasPhoto
                uploadMultiplePhotos: false
                
                showDeleteButtons: true
                minHeight: conMan.source.getPropertyByName("defaultMediumImageSize")
                
                leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                
                photoSize: conMan.source.getPropertyByName("defaultMediumImageSize")
                photoSpacing: conMan.source.getPropertyByName("defaultXSmallPadding")
                
                onPhotoAdded: {
                    root.photoAdded(imageUrl);
                    editTextArea.requestFocus();
                }
                
                onPhotoRemoved: {
                    root.photoRemoved(imageUrl);
                    editTextArea.requestFocus();
                }
            }
            
            Container { id: photoTextDivider
                visible: root.hasPhoto
                leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                horizontalAlignment: HorizontalAlignment.Fill
                CustomDivider { }
            }
        
            ScrollView {
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                
                topPadding:    transparentBackground ? 0 : conMan.source.getPropertyByName("commentBarPadding")
                bottomPadding: transparentBackground ? 0 : conMan.source.getPropertyByName("commentBarPadding")
                
                minHeight: conMan.source.getPropertyByName("commentBarTextFieldMinHeight")
                
                content: Container { id: messageContainer
                    
                    Container { id: textAreasContainer
                        layout: DockLayout { }
                        background: Color.White
                        property int width: 0
                        property int height: 0
    
                        attachedObjects: [
                            LayoutUpdateHandler {
                                onLayoutFrameChanged: {
                                    textAreasContainer.width = layoutFrame.width;
                                    textAreasContainer.height = layoutFrame.height;
                                }
                            }
                        ]
    
                        TextArea { id: formatLayer
                            focusPolicy: FocusPolicy.None
                            focusHighlightEnabled: false
                            editable: false
                            
                            horizontalAlignment: HorizontalAlignment.Fill
                            backgroundVisible: false
                            
                            hintText: ""
                            
                            inputMode: TextAreaInputMode.Text
                            input {
                                flags: TextInputFlag.SpellCheckOff | TextInputFlag.PredictionOff | TextInputFlag.AutoCorrectionOff | TextInputFlag.AutoCapitalizationOff | TextInputFlag.WordSubstitutionOff
                            }
                            content {
                                flags: TextContentFlag.ActiveTextOff
                            }
                        }
                        
                        TextArea { id: editTextArea; objectName: "editTextArea";
                            enabled: !isSending
                            horizontalAlignment: HorizontalAlignment.Fill
                            hintText: qsTrId("write_a_commentu2026")
                            focusHighlightEnabled: false
                            backgroundVisible: false
                            property int textLength: 0
                            
                            inputMode: TextAreaInputMode.Text
                            
                            content {
                                flags: TextContentFlag.ActiveTextOff
                            }
                            
                            onTextChanging: {
                                editTextArea.textLength = text.trim().length;
                                root.messageChanging(text);
                                root.matchString(text.substr(0, editor.cursorPosition));
                                if(sendButtonContainer.enabled) {
                                    compatibilityManager.setNavigationRightAllowed(textAreasContainer, true);
                                    compatibilityManager.setNavigationRightAllowed(editTextArea, true);
                                } else {
                                    compatibilityManager.setNavigationRightAllowed(textAreasContainer, false);
                                    compatibilityManager.setNavigationRightAllowed(editTextArea, false);
                                }
                            }
    
                            onCreationCompleted: {
                                compatibilityManager.setNavigationDownAllowed(editTextArea, false);
                                compatibilityManager.setNavigationRightAllowed(editTextArea, false);
                            }
                        }
                        onCreationCompleted: {
                            compatibilityManager.setNavigationDownAllowed(textAreasContainer, false);
                            compatibilityManager.setNavigationRightAllowed(textAreasContainer, false);
                        }
                    }    
                }        
    
            }
        }

         Container { id: sendButtonContainer
             leftMargin: conMan.source.getPropertyByName("defaultSmallPadding")
             bottomPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
             verticalAlignment: VerticalAlignment.Bottom
             
             layoutProperties: StackLayoutProperties {
                 spaceQuota: 0
             }
             
             CustomButton { id: sendButton
                 objectName: "sendButton"
                 enabled: !isSending && ( ( editTextArea.textLength > 0 && !isSameText ) || root.hasPhoto )
                         
                 paddingLeft:   conMan.source.getPropertyByName("defaultLargePadding")
                 paddingRight:  conMan.source.getPropertyByName("defaultLargePadding")
                 paddingTop:    conMan.source.getPropertyByName("defaultMediumPadding")
                 paddingBottom: conMan.source.getPropertyByName("defaultMediumPadding")
                 
                 title: qsTrId("post")
                 
                 textColor: enabled ? Color.create(root.postTextColor) : Color.DarkGray
                 textStyle.fontWeight: FontWeight.W500
                 textStyle.fontSize: FontSize.PointValue
                 textStyle.fontSizeValue: root.postButtonFontSize
         
                 shadowColor: Color.White
                 shadowOffset: 1
                 textOffsetY: -2
                 
                 bgNormal: "asset:///images/feed/SendButton.amd"
                 bgPressed: "asset:///images/feed/SendButtonPressed.amd"
                 
                 onClicked: {
                     root.postClicked(editTextArea.text);
                 }
    
             }
    
             onCreationCompleted: {
                 compatibilityManager.setNavigationRightAllowed(sendButtonContainer, false);
                 compatibilityManager.setNavigationDownAllowed(sendButtonContainer, false);
             }
         }
        
    }
    
    Container { id: mirroringDomainContainer
        visible: false
        
        property int padding: 5
        
        leftPadding: padding
        rightPadding: padding
        topPadding: padding
        bottomPadding: padding

        // We have to use two separate labels due to issues with multiline not resizing the container properly.
        //TODO: try to fix multiline issue. Might be a height constraint set outside this file. Maybe LikesAndCommentsBubble.qml?
        Label { id: mirroringDomainLabel
            textStyle.fontSize: FontSize.XSmall
            textStyle.color: Color.Gray
            bottomMargin: 0  // default margin is greater than zero and causes extra space between these labels
            
            //: Text to notify the user that their comment will also be posted to an external site. The ending space is intentional - the URL will display after this string. e.g. "This comment will also be posted to www.espn.com"
            //% "This comment will also be posted to "
            text: qsTrId("this_comment_will_also_be_posted_to_space")
        }
        
        Label { id: mirroringDomainURL
            textStyle.fontSize: FontSize.XSmall
            textStyle.color: Color.Gray
            topMargin: 0  // default margin is greater than zero and causes extra space between these labels
        }
    }

}