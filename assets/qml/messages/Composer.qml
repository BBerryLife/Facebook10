import bb.cascades 1.0
import com.facebook.bb10 1.0

import "../controls"
import "../composer"
import "../navigation"
import "../.."

Container { id: root
    signal send(string message, variant users)
    signal cancel
    signal textChanged(string text)
    signal userRemoved(string userId)
    
    signal add
    signal photoRemoved(string imageUrl)
    
    property bool sending:  false
    property real containerWidth: dd.screenWidth
    property real containerHeight: dd.screenHeight

    property alias text: composerBar.text

	function addPhoto(url, focusable) {
	    composerBar.addPhoto(url, focusable);
	}

    property real toFieldHeight: conMan.source.getPropertyByName("composerToFieldHeight")
    property real toFieldLandscapeHeight: conMan.source.getPropertyByName("composerToFieldLandscapeHeight")
    property real toFieldCollapsedHeight: conMan.source.getPropertyByName("composerToFieldCollapsedHeight")
     
    property bool landscape: false
    property bool shouldDisplayShareWarning: false
    
    property alias title: item.title
    property alias author: item.author
    property alias snippet: item.snippet
    property alias isShare: item.visible
    property alias isFloatingActionBar: composerBar.isFloatingActionBar
    property alias canAttach: composerBar.canAttach
    property alias actionBarVisible: composerBar.actionBarVisible
    property string locale
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: orientationHandler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                    root.containerHeight = dd.screenHeight;
                    toFieldHeight = toFieldHeight;
                    landscape = false;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                    root.containerHeight = dd.screenWidth;
                    toFieldHeight = toFieldLandscapeHeight;
                    landscape = true;
                }
                updateToFieldHeight();
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                    root.containerHeight = dd.screenHeight;
                    toFieldHeight = toFieldHeight;
                    landscape = false;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                    root.containerHeight = dd.screenWidth;
                    toFieldHeight = toFieldLandscapeHeight;
                    landscape = true;
                }
                updateToFieldHeight();
            }
        }
    ]

    property variant navigationLeftModal: BarButton { objectName: "cancelButton"
        title: qsTrId("cancel__dialog_cancel_cancel_button_on_generic_dialog")
        onClicked: root.cancel()
    }

    property variant navigationCenterModal: Container {
        implicitLayoutAnimationsEnabled: false
        
        BarTitle {
            text: qsTrId("new_message")
            visible: !sending
        }
        
        Container {
            implicitLayoutAnimationsEnabled: false
            visible: sending
            
            layout : StackLayout {
                orientation : LayoutOrientation.LeftToRight
            }
            
            ActivityIndicator {
                running: sending
            }
            
            Label {
                text: qsTrId("sending")
                textStyle.color: Color.White
                verticalAlignment: VerticalAlignment.Center
                horizontalAlignment: HorizontalAlignment.Center
                textStyle {
                    fontSize: FontSize.PointValue
                    fontSizeValue: 7
                    fontWeight: FontWeight.W500
                }
            }
        }
    }

    function applyLocale() {
        switch (locale.substring(0,2)) { // locale string example - "en_US"
            case "he" :
            case "ar" :
                toLabelAndTokenContainer.layout.orientation = LayoutOrientation.RightToLeft;
                // right align the tokens - see TokenContainer.updateLayout() method
                tokenContainer.rightAlign();
                break;
            
            default:
                toLabelAndTokenContainer.layout.orientation = LayoutOrientation.LeftToRight;
                // left align the tokens - see TokenContainer.updateLayout() method
                tokenContainer.leftAlign();
                break;
            
        }
    }
    
    function reset() {
        root.sending = false;
    }

    function addUser(id, name) {
        var added = tokenContainer.addUser(id, name);

        if (added) {
            tokenContainer.clearText();
        }
    }

    function focus() {
        tokenContainer.focus();
    }
    
    function focusBar() {
        composerBar.requestTextFocus();
    }

    function addFriendList(list) {
        content.add(list);
    }

    function isBlank(str) {
        return (! str || /^\s*$/.test(str));
    }

    background: Color.create("#eceef1")

    layout: DockLayout {

    }

    preferredHeight: containerHeight

    Container {
        verticalAlignment: VerticalAlignment.Bottom

        Container {
            leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            SharedItem {
                id: item
                visible: false
            }
            Container {
                id: warningsContainer
                visible: root.shouldDisplayShareWarning
                topMargin: conMan.source.getPropertyByName("defaultSmallPadding")
                bottomPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
                leftPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
                rightPadding: conMan.source.getPropertyByName("defaultxSmallPadding")
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                
                ImageView {
                    imageSource: "asset:///images/composer/ca_warning.png"
                    opacity: 0.6
                    scalingMethod: ScalingMethod.AspectFit
                    preferredHeight: conMan.source.getPropertyByName("composerShareWarningIconHeight")
                    preferredWidth: conMan.source.getPropertyByName("composerShareWarningIconHeight")
                }
                
                Label {
                    text: qsTrId("share_privacy_warning")
                    textStyle.color: Color.DarkGray
                    textStyle.fontWeight: FontWeight.Normal
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 6
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1.0
                    }  
                    multiline: true
                }
            
            }
        }

        ComposerBar {
            id: composerBar
            editable: !root.sending
            clearOnSend: false
            
            canAttach: !item.visible
            isLastMyMessage: true
            
            onSend: {
                var ids = tokenContainer.getIds();
                
                if (ids.length > 0) {
                    root.sending = true;
                    root.send(message, ids);
                } else {
                    root.reset();
                }
            }
            
            onAdd: {
                root.add()
            }
            
            onPhotoRemoved: {
                root.photoRemoved(imageUrl);
            }
        }
    }
    
    Container {
        // This container conceals the bar
        // when it has focus
        preferredHeight: containerHeight
        preferredWidth: containerWidth
        background: Color.White
        visible: content.visible
    }

    function updateToFieldHeight() {
        if (!tokenContainer.textBoxFocused || !isBlank(tokenContainer.text)) {
            scrollView.maxHeight = root.landscape ? toFieldCollapsedHeight : toFieldHeight;
        } else {
            scrollView.maxHeight = toFieldHeight;
        }
    }

    Container {
        implicitLayoutAnimationsEnabled: false
        background: Color.White
        
        ScrollView {
            id: scrollView

            verticalAlignment: VerticalAlignment.Center
            
            attachedObjects: [
                LayoutUpdateHandler {
                    onLayoutFrameChanged: {
                        scrollView.scrollToPoint(0, tokenContainer.text.length > 0 ? dd.screenHeight : tokenContainer.lastTokenPositionY - tokenContainer.tokenPadding / 2);
                    }
                }
            ]
            
            Container { id: toLabelAndTokenContainer
                background: Color.White
                rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
                leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
                topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                
                
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }

                gestureHandlers: TapHandler {
                    onTapped: tokenContainer.focus()
                }
                
                Label { id: toLabel
                    text: qsTrId("to")
                    textStyle.color: Color.Gray
                    property real height: 0;
                    textStyle {
                        fontSize: FontSize.PointValue
                        fontSizeValue: 7.5
                        fontWeight: FontWeight.W400
                    }
                    
                    // toLabel is difficult to align with tokenContainer's
                    // inner TextField, so we have to measure the layout of both
                    // at run time to make sure it looks right. Also see the
                    // LayoutUpdateHandler in tokenContainer
                    attachedObjects: LayoutUpdateHandler {
                        onLayoutFrameChanged: {
                            toLabel.height = layoutFrame.height;
                            if (tokenContainer.textFieldHeight != 0) {
                                toLabel.translationY = (tokenContainer.textFieldHeight - toLabel.height) / 2.0;
                            }
                        }
                    }
                }
                TokenContainer { id: tokenContainer
                    objectName: "tokenContainer"
                    enabled: !sending
                    
                    onEmptySubmit: {
                        composerBar.requestTextFocus();
                    }
                    
                    onTextChanged: {
                        updateToFieldHeight();
                        root.textChanged(text);
                    }
                    
                    onUserAdded: {
                        focus();
                    }
                    
                    onUserRemoved: {
                        root.userRemoved(userId)
                    }

                    onHeightChanged: {
                        scrollView.scrollToPoint(0, text.length > 0 ? dd.screenHeight : lastTokenPositionY - tokenContainer.tokenPadding / 2);
                    }
                    
                    onTextBoxFocusedChanged: {
                        updateToFieldHeight();
                    }
                    
                    // It's diffult to align toLabel with tokenContainer's
                    // inner TextField, so we have to measure the layout of both
                    // at run time to make sure it looks right. Also see the
                    // LayoutUpdateHandler in toLabel
                    onTextFieldHeightChanged: {
                        if (toLabel.height != 0) {
                            toLabel.translationY = (tokenContainer.textFieldHeight - toLabel.height) / 2.0;
                        }
                    }
                }
            }
        }

        Divider {
            topMargin: 0
            bottomMargin: 0
            verticalAlignment: VerticalAlignment.Bottom
            horizontalAlignment: HorizontalAlignment.Fill
        }
        
        Container {
            visible: content.visible
            implicitLayoutAnimationsEnabled: false

            Container {
                id: content
                visible: ! isBlank(tokenContainer.text)
                implicitLayoutAnimationsEnabled: false
            }

            Container {
                // This container forces the 'content' container to be
                // pushed up when the virtual keyboard is shown, so none of
                // it's children are hidden behind the keyboard.
                // This is because the composer page is no longer resized
                // when the keyboard is visible in order to keep the transition
                // between emoji keyboard/virtual keyboard smooth
                implicitLayoutAnimationsEnabled: false

                minHeight: keyboard.visible ? keyboard.height - composerBar.actionBarHeight : 0 
                attachedObjects: [
                    KeyboardBpsEventHandler {
                        id: keyboard
                        property bool visible: false
                        onKeyboardHidden: {
                            visible = false;
                        }
                        onKeyboardShown: {
                            visible = true;
                        }
                    }
                ]
            }
        }
    }
}
