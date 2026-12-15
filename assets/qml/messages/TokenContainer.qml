import bb.cascades 1.0
import "../../"

Container { id: root
    property real tokenLineHeight: conMan.source.getPropertyByName("messageComposerToTokenHeight") + conMan.source.getPropertyByName("defaultSmallPadding")
    property real tokenPadding: conMan.source.getPropertyByName("defaultSmallPadding")
    property real width : 0
    property real height: 0
    
    property bool isRightToLeft: false;
    
    property int lastTokenPositionY: 0
    
    property string prevText
    property string text
    property alias textBoxFocused : textField.focused
    property alias textFieldHeight: textField.height

    signal emptySubmit
    signal userRemoved(string userId)
    signal userAdded

    function isBlank(str) {
        return (!str || /^\s*$/.test(str));
    }
    
    function focus() {
        textField.requestFocus();
    }
    
    function clearText() {
        textField.setText("");
    }

    function getIds() {
        var ids = [];

        for (var i = 1; i < controls.length; i ++) {
            ids.push(controls[i].tokenId);
        }
        
        return ids;
    }
    
    function addUser(userId, name) {
        for (var i = 1; i < controls.length; i ++) {
            if (controls[i].tokenId == userId) {
                return false;
            }
        }

        var token = tokenDefinition.createObject(root);

        token.text = name;
        token.tokenId = userId;
        
        root.add(token);
        
        updateLayout();
        root.userAdded();
        return true;
    }

    function updateLayout() {
        var x = 0;
        var y = 0;
        
        lastTokenPositionY = 0;
        
        // Skip 0 since that is the text box
        // Go through each token and place them in the correct row
        for (var i = 1; i < controls.length; i ++) {
            
            if (controls[i].layoutProperties) {
                
                if (x + controls[i].width + tokenPadding * 2 > root.width) {
                    y += tokenLineHeight;
                    x = 0;
                }
                
                var controlHeight = controls[i].height;
                // we need to shift the bubble down a bit so that it is centered
                // relative to the TextField
                var bubbleYOffset = (textField.height - controlHeight) / 2.0;
                if (!isRightToLeft) {
                    controls[i].layoutProperties.positionX = x;
                } else {
                    // if we are in RTL setting, move the control to the right / mirror
                    controls[i].layoutProperties.positionX = root.width - x - controls[i].width;
                }
                controls[i].layoutProperties.positionY = y + bubbleYOffset;

                lastTokenPositionY = y;

                if (x + controls[i].width + tokenPadding * 2 > root.width) {
                    y += tokenLineHeight;
                    x = 0;
                } else {
                    x += controls[i].width + tokenPadding;
                }
            }
        }
        
        var maxWidth = root.width - x - tokenPadding;
        
        if (x == 0) {
            textField.resetMaxWidth();
        } else if (maxWidth < root.width / 5) {
            y += tokenLineHeight;
            x = 0;
            textField.resetMaxWidth();
        } else {
            textField.maxWidth = maxWidth;
        }
        
        if (!isRightToLeft) {
            textLayout.positionX = x;
        } else {
            // for RTL, after a token is added, set X to 0, so it appears next to position of last token added
            textLayout.positionX = 0;
        }
        textLayout.positionY = y;
    }

    horizontalAlignment: HorizontalAlignment.Fill
    
    layout: AbsoluteLayout {}
    
    TextField { id: textField
        property real height: 0
        
        attachedObjects: [
            LayoutUpdateHandler {
                onLayoutFrameChanged: {
                    textField.height = layoutFrame.height;
                }
            }
        ]
        
        layoutProperties: AbsoluteLayoutProperties {
            id: textLayout
        }

        text: ""
        hintText: ""
        backgroundVisible: false
        clearButtonVisible: false
        focusHighlightEnabled: false
        focusRetentionPolicyFlags: FocusRetentionPolicy.LoseToFocusable
        enabled: root.enabled


        onTextChanging: {
            root.text = textField.text
            textField.textStyle.textAlign = isRightToLeft ? TextAlign.Right : TextAlign.Left;
        }
        
        input {
            flags: TextInputFlag.SpellCheck | TextInputFlag.PredictionOff
            submitKeyFocusBehavior: SubmitKeyFocusBehavior.Keep
        }

        textStyle {
            fontSize: FontSize.PointValue
            fontSizeValue: 7.5
            fontWeight: FontWeight.W400
            textAlign: TextAlign.Left
        }
        
        input {
            onSubmitted: {
                if (textField.text == "") {
                    root.emptySubmit();
                }
            }
        }
        
        keyListeners: [
            KeyListener {
                onKeyPressed: {
                    var length = controls.length;
                    if (textField.text == "" && (event.key == 8 || event.key == 255) && length > 1) {
                        controls[length - 1].placeFocus();
                    }
                }
            }
        ]
    }
    
    function leftAlign() {
        // left align the tokens - see updateLayout() and textField.onTextChanging() methods
        isRightToLeft = false;
    }
    
    function rightAlign() {
        // right align the tokens - see updateLayout() and textField.onTextChanging() methods
        isRightToLeft  = true;
    }

    attachedObjects: [
        ConstantsManager { id: conMan },
        LayoutUpdateHandler {
            onLayoutFrameChanged: {
                if (root.width != layoutFrame.width) {
                    root.width = layoutFrame.width;
                }
                if (root.height != layoutFrame.height) {
                    root.height = layoutFrame.height;
                }
            }
        },
        ComponentDefinition {
            id: tokenDefinition
            Token { id: token
                property int width : 0
                property int height : 0

                enabled: root.enabled
                implicitLayoutAnimationsEnabled: false

                layoutProperties: AbsoluteLayoutProperties {}

                onRemove: {
                    textField.requestFocus();
                    root.remove(token);
                    root.updateLayout();
                    root.userRemoved(token.tokenId)
                }

                attachedObjects: [
                    LayoutUpdateHandler {
                        onLayoutFrameChanged: {
                            if (token.width != layoutFrame.width) {
                                token.width = layoutFrame.width;
                                token.height = layoutFrame.height;
                                root.updateLayout();
                            }

                            if (token.layoutProperties.positionX + token.width + root.tokenPadding > root.width) {
                                root.updateLayout();
                            }
                        }
                    }
                ]
            }
        },
        OrientationHandler {
            onCreationCompleted: {
                updateLayout();
            }
            onOrientationChanged: {
                updateLayout()
            }
        }
    ]
}
