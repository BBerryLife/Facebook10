import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../controls"
import "../composer"
import "../.."

Container { id: root
    property alias hintText: textField.hintText
    property alias text: textField.text
    
    property bool editable: true
    property bool clearOnSend: true
    
    property bool canAttach: true
    
    property int textFieldLength: 0
    
    property bool hasPhoto: photoSet.thumbnailCount > 0
    
    property bool isLastMyMessage: false
    property bool isAlreadyLiked: false
    
    property bool isLikeButton: root.textFieldLength == 0 && !root.hasPhoto && !root.isLastMyMessage && !root.isAlreadyLiked
    
    property bool isTouched: false
    property bool isFloatingActionBar: false
    property int actionBarHeight: 0
    property bool actionBarVisible: true

    signal send(string message)
    signal add()
    
    signal photoRemoved(string imageUrl)
    
    signal textChanged
    signal textChanging
    
    function requestTextFocus() {
        textField.requestFocus();
    }
    
    function loseTextFocus() {
        textField.loseFocus();
    }
    
    property alias textFieldFocused: textField.focused
    
    function doSend(text) {
        root.send(text);
        if (clearOnSend) {
            textField.resetText();
            photoSet.removeAllPhotos();
        } 
    }
    
    function addPhoto(url, focusable) {
        photoSet.addPhoto(url, focusable);
    }
    
    function parentTouched(event) {
        if (event.propagationPhase == PropagationPhase.Bubbling ) {
            if (!isTouched && emojiInput.keyboardVisible ) {
                textField.dropFocus();
                emojiInput.toggleVisibility()
                textField.toggleInputFlags()
            }
            isTouched = false;
        }
    }

    background: Color.White

    onTouch: {
        if (event.propagationPhase == PropagationPhase.Bubbling ) {
            isTouched = true
        }
    }

    onIsFloatingActionBarChanged: {
        emojiInput.updateNewOrientation(orientationHandler.orientation)
    }

    onActionBarVisibleChanged: {
        emojiInput.updateNewOrientation(orientationHandler.orientation)
    }

    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: orientationHandler
            onOrientationAboutToChange: {
                emojiInput.updateNewOrientation(orientation)
            }
        }
    ]
    Container {
        maxHeight: 2
        minHeight: 2
        background: Color.LightGray
        horizontalAlignment: HorizontalAlignment.Fill
    }
    Container { id: photoSetAndTextFieldAndActionButtonsContainer
        bottomPadding: conMan.source.getPropertyByName("messageComposerBarPadding")
        topPadding: conMan.source.getPropertyByName("messageComposerBarPadding")

        layout: StackLayout {
            orientation: LayoutOrientation.RightToLeft
        }
        
        CustomButton { id: sendButton; objectName: "sendButton"
            verticalAlignment: VerticalAlignment.Fill
            imageSource: isLikeButton ? "asset:///images/messages/like.png" : enabled ? "asset:///images/messages/send.png" : "asset:///images/messages/send_disabled.png"
            enabled: root.editable && (textFieldLength > 0 || root.hasPhoto || !root.canAttach || !isLastMyMessage)
            shadowColor: Color.White
            bgPressed: "asset:///images/publisher/publisherBar_Button_Background_highlighted@2x.png"
            imageScalingMethod: ScalingMethod.AspectFit
            
            onClicked: {
                root.doSend(textField.text);
                textField.requestFocus();
            }
            
            forceShadow: true
            shadowOffset: 0
            textOffsetY: -1
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 6
            textStyle.fontWeight: FontWeight.W500
        }
        
        ImageView {
            id: sep2
            imageSource: "asset:///images/publisher/publisherBar_Button_Separator@2x.png"
            leftMargin: 0
            rightMargin: 0
        }

        Container { id: photoSetAndTextFieldContainer
            verticalAlignment: VerticalAlignment.Fill
            
            leftMargin: conMan.source.getPropertyByName("messageComposerBarPadding")
            rightMargin: conMan.source.getPropertyByName("messageComposerBarPadding")
            
            implicitLayoutAnimationsEnabled: false
            
            layout: StackLayout {}
            
            PhotoSet { id: photoSet
                horizontalAlignment: HorizontalAlignment.Fill
                visible: root.hasPhoto
                
                showDeleteButtons: true
                minHeight: conMan.source.getPropertyByName("defaultMediumImageSize")
                
                leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                
                photoSize: conMan.source.getPropertyByName("defaultMediumImageSize")
                photoSpacing: conMan.source.getPropertyByName("defaultXSmallPadding")
                
                onPhotoAdded: {
                    requestTextFocus();
                }
                
                onPhotoRemoved: {
                    root.photoRemoved(imageUrl);
                    //Not sure why, but when removing a photo via touch, the focus is being lost
                    //somewhere and unable to be recovered. When removing via trackpad this works
                    //fine. To get around this, dropFocus() is being called in order to loseFocus(),
                    //which effectively resets the focus, and then we can properly set it to the
                    //text input field
                    textField.dropFocus();
                    requestTextFocus();
                }
            }
            
            Container { id: photoTextDivider
                leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                topPadding: 0
                horizontalAlignment: HorizontalAlignment.Fill
                visible: root.hasPhoto
                CustomDivider { }
            }
            
            TextArea { id: textField; objectName: "composerBarTextField"
                verticalAlignment: VerticalAlignment.Bottom
                hintText: ""
                enabled: root.editable
            	minHeight: conMan.source.getPropertyByName("messageComposerBarTextFieldMinHeight")
            	maxHeight: conMan.source.getPropertyByName("messageComposerBarTextFieldMaxHeight")

                function holdFocus() {
                    focusRetentionPolicyFlags = FocusRetentionPolicy.LoseToFocusable;
                }

                function dropFocus() {
                    focusRetentionPolicyFlags = FocusRetentionPolicy.Default;
                    loseFocus();
                }
                
            	topMargin: root.hasPhoto ? 2 : conMan.source.getPropertyByName("defaultSmallPadding")
            	topPadding: conMan.source.getPropertyByName("messageComposerBarPadding")
            	bottomPadding: root.hasPhoto ? conMan.source.getPropertyByName("messageComposerBarPadding") : conMan.source.getPropertyByName("defaultSmallPadding")
            	leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            	rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                content.flags: TextContentFlag.ActiveTextOff | TextContentFlag.Emoticons
                
                focusRetentionPolicyFlags: FocusRetentionPolicy.LoseToFocusable
                opacity: 0.8
                backgroundVisible: false
                focusHighlightEnabled: false
                implicitLayoutAnimationsEnabled: false

                textStyle {
                    color : Color.Black
                    fontSize: FontSize.PointValue
                    fontSizeValue: 7
                }
                
                input {
                    submitKey: SubmitKey.Send;
                    onSubmitted: {
                    if (root.editable && (textFieldLength > 0 || root.hasPhoto || !root.canAttach)) {
                            root.doSend(textField.text);
                        }
                    }
                }            
                
                function toggleInputFlags() {
                    if (input.flags == TextInputFlag.VirtualKeyboardOff) {
                        input.flags = TextInputFlag.Default
                    } else {
                        input.flags = TextInputFlag.VirtualKeyboardOff
                    }
                }

                onTextChanging: {
                    root.textFieldLength = textField.text.trim().length;
                    root.textChanging();
                }
                
                onTextChanged: {
                    root.textChanged();
                }
            }
        }
 
        ImageView {
            id: sep1
            imageSource: "asset:///images/publisher/publisherBar_Button_Separator@2x.png"
            leftMargin: 0
            rightMargin: 0
        }
        CustomButton {
            id: emojiButton
            objectName: "emojiButton"
            verticalAlignment: VerticalAlignment.Fill
            topPadding: 0
            bottomPadding: 0

            paddingLeft: conMan.source.getPropertyByName("defaultMediumPadding")
            paddingRight: conMan.source.getPropertyByName("defaultMediumPadding")
            imageScalingMethod: ScalingMethod.AspectFit

            shadowColor: Color.White
            imageSource: emojiInput.keyboardVisible ? "asset:///images/emoji/darkkeyboard.png" : "asset:///images/emoji/people/emoji_1f604_64.png"

            bgPressed: "asset:///images/publisher/publisherBar_Button_Background_highlighted@2x.png"

            onClicked: {
                textField.toggleInputFlags()
                if (!emojiInput.keyboardVisible) {
                    emojiInput.toggleVisibility();
                    textField.requestFocus();
                    keyboard.toggleVisibility();
                } else {
                    if(keyboard.isPhysicalKeyboardDevice){
                        emojiInput.toggleVisibility();
                    } else{
                        keyboard.toggleVisibility();
                    }
                    textField.requestFocus();
                }
            }
            
            forceShadow: true
            shadowOffset: 0
            textOffsetY: -1
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 6
            textStyle.fontWeight: FontWeight.W500
        }
        
        attachedObjects: [
            LayoutUpdateHandler {
                onLayoutFrameChanged: {
                    sep1.preferredHeight = layoutFrame.height * 0.66
                    sep2.preferredHeight = layoutFrame.height * 0.66
                }
            }
        ]
    }
    Container { id: emojiInputContainer
        horizontalAlignment: HorizontalAlignment.Fill
        layout: DockLayout {}
        minHeight: keyboard.visible ?  keyboard.height - root.actionBarHeight : 0
        background: Color.create("#ff181818")

        EmojiKeyboard { id: emojiInput

            property bool keyboardVisible: false

            horizontalAlignment: HorizontalAlignment.Center
            verticalAlignment: VerticalAlignment.Center
            preferredHeight: dd.screenHeight * 0.33
            visible: (keyboard.visible || ! emojiInput.keyboardVisible) ? false : true

            tabs: [
                EmojiTab {
                    sourceDirectory: "asset:///images/emoji/people"
                    tabButtonImageSource: "asset:///images/emoji/emoji_category_people.png"
                },
                EmojiTab {
                    sourceDirectory: "asset:///images/emoji/nature"
                    tabButtonImageSource: "asset:///images/emoji/emoji_category_nature.png"
                },
                EmojiTab {
                    sourceDirectory: "asset:///images/emoji/objects"
                    tabButtonImageSource: "asset:///images/emoji/emoji_category_objects.png"
                },
                EmojiTab {
                    sourceDirectory: "asset:///images/emoji/places"
                    tabButtonImageSource: "asset:///images/emoji/emoji_category_places.png"
                },
                EmojiTab {
                    sourceDirectory: "asset:///images/emoji/symbols"
                    tabButtonImageSource: "asset:///images/emoji/emoji_category_symbols.png"
                }
            ]

            onCreationCompleted: {
                updateNewOrientation(orientationHandler.orientation)
            }

            onEmojiTapped: {
                textField.editor.insertPlainText(chars)
                textField.requestFocus();
            }

            function toggleVisibility() {
                if (emojiInput.keyboardVisible) {
                    emojiInput.keyboardVisible = false;
                } else {
                    emojiInput.keyboardVisible = true;
                }
            }

            function updateNewOrientation(orientation) {
                if (orientation == UIOrientation.Landscape) {
                    emojiInput.preferredHeight = dd.screenWidth * 0.33;
                    //if square devices, actionbar will always be present and not floating, else all other devices
                    root.actionBarHeight = !root.actionBarVisible ? 0 : dd.actionBarHeightLandscape
                } else {
                    emojiInput.preferredHeight = dd.screenHeight * 0.33;
                    // square devices need an actionBarHeight of zero to prevent the action bar from overlapping the text field.
                    //if square devices, actionbar will always be present and not floating, else all other devices
                    //Windmere devices have a floating action bar which all other Square devices do not have
                    root.actionBarHeight = (dd.isSquare && dd.screenWidth != 1440) || isFloatingActionBar || !root.actionBarVisible ? 0 : dd.actionBarHeightPortrait
                }
            }

            attachedObjects: [
                KeyboardBpsEventHandler {
                    id: keyboard
                    property bool visible: false
                    onKeyboardHidden: {
                        visible = false;
                    }
                    onKeyboardShown: {
                        visible = true;
                        emojiInput.keyboardVisible = false;
                        textField.input.flags = TextInputFlag.Default
                    }

                    function toggleVisibility() {
                        if (keyboard.visible) {
                            hideKeyboard()
                        } else {
                            showKeyboard()
                        }
                    }
                }
            ]
        }
    }
}
