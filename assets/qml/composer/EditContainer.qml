import bb.cascades 1.0
import "../controls"
import "../.."

Container { id: root
    property alias text: editTextArea.text
    property alias hintText: editTextArea.hintText
    property int cursorIndex: editTextArea.editor.cursorPosition
    
    property alias metadataText: metadataLabel.text
    property alias photoCount: photoSet.thumbnailCount
    property alias photoUploadMultiplePhotos: photoSet.uploadMultiplePhotos
    
    property alias shareTitle: sharedItem.title
    property alias shareAuthor: sharedItem.author
    property alias shareSnippet: sharedItem.snippet
    
    property bool hasPhoto: photoSet.thumbnailCount > 0
    property bool hasSharedItem: false
    property bool inlineTagMode: false
    property bool shareExclusiveMode: false
    property bool shouldDisplayShareWarning: false
    
    signal focusChanged(bool focused)
    signal messageChanging(string text)
    signal matchString(string text)
    signal photoAdded(string imageUrl)
    signal photoRemoved(string imageUrl)
    signal photoTapped(string imageUrl)
    signal removeSharedItem()
    signal cursorPositionChanged(int cursorPosition)
    
    function addPhoto(url, focusable) {
        photoSet.addPhoto(url, focusable);
    }
    
    function addNoEditPhoto(url) {
        photoSet.addNoEditPhoto(url);
    }
    
    function requestFocus() {
        editTextArea.requestFocus();
    }
    
    function holdFocus() {
        editTextArea.focusRetentionPolicyFlags = FocusRetentionPolicy.LoseToFocusable;
    }
    
    function dropFocus() {
        editTextArea.focusRetentionPolicyFlags = FocusRetentionPolicy.Default;
        editTextArea.loseFocus();
    }   
    
    function addFriendsListView(view) {
        friendSearchViewHolder.removeAll();
        friendSearchViewHolder.add(view);
    }

    function showFriendSearchView() {
        inlineTagMode = true;
    }
    
    function hideFriendSearchView() {
        inlineTagMode = false;
    }
    
    function setText(text) {
        editTextArea.text = text;
    }
    
    function setFormatLayer(formattingText) {
        formatLayer.text = formattingText;
    }
    
    function setCursorPosition(cursorPosition) {
        editTextArea.editor.cursorPosition = cursorPosition;
    }
    
    attachedObjects: ConstantsManager { id: conMan }
    
    onCreationCompleted: {
        hideFriendSearchView();
//        shareExclusiveMode = true;
    }
    
    onTouch: {
        if (event.isDown()) {
            requestFocus();
        }
    }
        
    layout: StackLayout { }
    
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    
    Container { id: topContainer
        background: Color.White
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        layoutProperties: StackLayoutProperties {
            spaceQuota: -1.0
        }
        leftPadding: shareExclusiveMode ? 0 : 20
        rightPadding: shareExclusiveMode ? 0 : 20
        topPadding: shareExclusiveMode ? 0 : 20
        
        preferredHeight: root.inlineTagMode ? 200 : Infinity
        implicitLayoutAnimationsEnabled: false
        
        ImageView { id: editAuthorImageView; objectName: "editAuthorImageView";
            visible: !shareExclusiveMode
            imageSource: "asset:///images/personHuge.png"
            
            minWidth:        conMan.source.getPropertyByName("defaultProfilePicSize")
            preferredWidth:  conMan.source.getPropertyByName("defaultProfilePicSize")
            maxWidth:        conMan.source.getPropertyByName("defaultProfilePicSize")
            minHeight:       conMan.source.getPropertyByName("defaultProfilePicSize")
            preferredHeight: conMan.source.getPropertyByName("defaultProfilePicSize")
            maxHeight:       conMan.source.getPropertyByName("defaultProfilePicSize")
            
            rightMargin: 0
        }
        
        ScrollView {
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            content: Container { id: messageContainer
                topPadding: shareExclusiveMode ? conMan.source.getPropertyByName("defaultLargePadding") : 0
                leftPadding: shareExclusiveMode ? conMan.source.getPropertyByName("defaultLargePadding") : 0
                rightPadding: shareExclusiveMode ? conMan.source.getPropertyByName("defaultLargePadding") : 0
                bottomPadding: shareExclusiveMode ? conMan.source.getPropertyByName("defaultLargePadding") : 0
                
                Container { id: textAreasContainer
                    layout: DockLayout { }
                    
                    TextArea { id: formatLayer
                        focusPolicy: FocusPolicy.None
                        focusHighlightEnabled: false
                        editable: false
                        
                        horizontalAlignment: HorizontalAlignment.Fill
                        topPadding: 0
                        bottomPadding: 0
                        bottomMargin: 10
                        minHeight: conMan.source.getPropertyByName("composerTextAreaMinHeight")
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
                    
                    TextArea { id: editTextArea; objectName: "editTextArea"
                        focusRetentionPolicyFlags: FocusRetentionPolicy.LoseToFocusable
                        focusHighlightEnabled: false
                        
                        horizontalAlignment: HorizontalAlignment.Fill
                        topPadding: 0
                        bottomPadding: 0
                        bottomMargin: 10
                        minHeight: conMan.source.getPropertyByName("composerTextAreaMinHeight")
                        backgroundVisible: false
                        
                        inputMode: TextAreaInputMode.Text
                        
                        content {
                            flags: TextContentFlag.ActiveTextOff
                        }
                        
                        onTextChanging: {
                            root.messageChanging(text);
                            root.matchString(text.substr(0, editor.cursorPosition));
                        }
                        
                        onFocusedChanged: {
                            root.focusChanged(focused);
                        }
                        
                    }
                    
                }
                
                Container { id: metadataContainer
                    leftPadding: shareExclusiveMode ? 0 : 20
                    rightPadding: 20
                    topMargin: 15
                    bottomMargin: 0
                    
                    Label {
                        id: metadataLabel
                        objectName: "metadataLabel"
                        
                        multiline: true
                        visible: text.length > 0
                    }
                }
                
                Container { id: dividerContainer
                    visible: !hasPhoto && metadataText.length <= 0
                    leftPadding: shareExclusiveMode ? 0 : 20
                    topPadding: 8
                    bottomPadding: 8
                    horizontalAlignment: HorizontalAlignment.Fill
                    CustomDivider { }
                }

                Container { id: sharedItemContainer
                    visible: !hasPhoto && hasSharedItem
                    leftPadding: shareExclusiveMode ? 0 : 20
                    
                    SharedItem {  id: sharedItem
                        horizontalAlignment: HorizontalAlignment.Fill
                        
                        contextActions: ActionSet {
                            DeleteActionItem {
                                enabled: !shareExclusiveMode
                                onTriggered: {
                                    removeSharedItem();
                                }
                            }
                        }
                    }
                    
                    Container {
                        id: warningsContainer
                        visible: root.shouldDisplayShareWarning
                        topMargin: conMan.source.getPropertyByName("defaultSmallPadding")
                        bottomPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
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
                
                PhotoSet { id: photoSet
                    visible: hasPhoto && !hasSharedItem
                    leftPadding: shareExclusiveMode ? 0 : 20
                    
                    horizontalAlignment: HorizontalAlignment.Fill
                    
                    onPhotoAdded: {
                        root.photoAdded(imageUrl);
                    }
                    
                    onPhotoRemoved: {
                        root.photoRemoved(imageUrl);
                    }
                    
                    onPhotoTapped: {
                        root.photoTapped(imageUrl);
                    }
                }
            }
        }
    }

    Container { id: friendSearchViewHolder
        visible: root.inlineTagMode
        preferredWidth: Infinity
        layoutProperties: StackLayoutProperties { id: friendSearchViewHolderLayoutProperties
            spaceQuota: root.inlineTagMode ? 1.0 : 0.0 
        }
        implicitLayoutAnimationsEnabled: false
    }
}
