import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../.."
import "../controls"
import "../../constants.js" as Constants

Container { id: root
    property variant cell: false

    property bool canLike: true
    property bool canComment: true
    property bool userLikes: false
    property bool showBubble: false
    property bool userIsOwner: false

    property alias caption: captionLabel.text
    property alias dateText: dateLabel.text
    property alias likeCountText: likeCountLabel.text
    property alias commentCountText: commentCountLabel.text

    property bool showOverlay: true
    property bool tagDisplayModeActive: false;

    property bool hasCaption: caption.length > 0
    property bool showMore: false

    // These three states are mutually exclusive
    property bool showSnippet: hasCaption && !showMore
    property bool showCaption: hasCaption && showMore
    property bool showDateAndAuthor: !hasCaption

    property int height: 0
    property variant orientation: UIOrientation.Portrait

    property bool tapHandled: false

    property variant controller: null

    property bool useDefaultImage: root.cell ? root.cell.useDefaultImage : true
    
    property bool commentBubbleFromCountContainer: false
    
    property alias photoFocused: tapListener.focused

    // Signals
    signal viewLikesAndCommentsClicked(bool writeFocus)
    signal likeClicked
    signal tagsClicked(bool tagsDisplayModeActive)
    signal doneClicked
    signal profilePictureActionItemTriggered
    signal swipeRight()
    signal swipeLeft()
    signal moreOptionIconClicked
    
    // Functions
    function addPhotoBubble(view) {
        bubbleHolder.removeAll();
        bubbleHolder.add(view);
    }

    function setDefaultFocus() {
        doneButton.requestFocus()
    }
    
    function setFocusToLikeButton() {
        likeButton.requestFocus()
    }
    
    function setFocusToCommentsButton() {
        commentButton.requestFocus()
    }
    
    function setFocusToTagButton() {
        tagButton.requestFocus()
    }
    
    function setFocusToCountContainer() {
        countContainer.requestFocus()
    }

    function setRightNavForLikesandComments() {
        if (commentCountLabel.text.length > 0 || likeCountLabel.text.length > 0) {
            compatibilityManager.setNavigationRightAllowed(moreOptionIcon,true);
        } else {
            compatibilityManager.setNavigationRightAllowed(moreOptionIcon,false);
        }
    }
    
    function setFocusToPhoto() {
        tapListener.requestFocus();
    }
    
    // Testing
    onCreationCompleted: {
//        doneButton.title = "Done";
//        caption = "Hey There! I'm the caption! How do you do? This is a long caption. How is it looking? How much do we show by default before we truncate the view.";
//        showMore = false
//        caption = "ABCD"
    }

    onTouchCapture: {
        if (event.isDown()) {  // This happens at the beginning of a finger-like interaction
            tapHandled = false;
        }
    }

    function testLookAndFeel() {
        caption = "Hey There! I'm the caption! How do you do? This is a long caption. How is it looking? How much do we show by default before we truncate the view.";
        doneButton.title = "Done";
    }

    // Container Properties
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    overlapTouchPolicy: OverlapTouchPolicy.Allow
    layout: DockLayout { }

    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        LayoutUpdateHandler {
            onLayoutFrameChanged: {
                root.height = layoutFrame.height;
            }
        },
        TextStyleDefinition {
            id: captionTextStyle
            color: Color.White
            fontSize: FontSize.PointValue
            fontSizeValue: conMan.source.getPropertyByName("carouselCaptionFontSizeValue")
            fontWeight: FontWeight.Normal
        },
        TextStyleDefinition {
            id: captionPostDetailTextStyle
            color: Color.LightGray
            fontSize: FontSize.PointValue
            fontSizeValue: conMan.source.getPropertyByName("carouselCaptionFontSizeValue") * 0.85
            fontWeight: FontWeight.Normal
        },
        A11yLoader{
            id: a11yLoader
        }
    ]

    onLikeClicked: {
        userLikes = ! userLikes;
    }

    onTagDisplayModeActiveChanged: {
        if (tagDisplayModeActive) {
            countContainer.opacity = 0.3;
            likeButton.opacity = 0.5;
            commentButton.opacity = 0.5;
            textGradient.opacity = 0.0;
            captionContainer.opacity = 0;
        } else {
            countContainer.opacity = 1.0;
            likeButton.opacity = 1.0;
            commentButton.opacity = 1.0;
            textGradient.opacity = 0.9;
            captionContainer.opacity = 1;
        }
    }

    Container {
        id: tapListener
        overlapTouchPolicy: OverlapTouchPolicy.Allow
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill

        gestureHandlers: [
            TapHandler {
                onTapped: {
                    if (!tapHandled && root.cell && root.cell.zoom == 1.0 && !tagDisplayModeActive) {
                        showOverlay = !showOverlay;
                    }
                }
            },
            DoubleTapHandler {
                onDoubleTapped: {
                    // Do nothing. Just prevent double tap being interpreted as two single taps.
                }
            }
        ]
        
        contextActions: [
            ActionSet {
                objectName: "actionSet"
                actions: [
                    ActionItem {
                        enabled: !useDefaultImage // FIXME: when photo not loaded we should not be allowed to save or crop.
                        title: qsTrId("save_photo")
                        onTriggered: {
                            controller.savePhoto();  // FIXME: Is this right?
                        }
                        imageSource: "asset:///images/carousel/ic_save.png"
                    }
                ]
            }
        ]

        onCreationCompleted: {
            compatibilityManager.setDefaultHighlightEnabled(tapListener,false);
            compatibilityManager.setNavigationUp(tapListener,doneButton);
            compatibilityManager.setNavigationDown(tapListener,tagButton);
        }
    }

    Container {
        id: overlay
        visible: showOverlay && root.cell && root.cell.zoom == 1.0
        overlapTouchPolicy: OverlapTouchPolicy.Allow
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        layout: DockLayout { }

        ImageView {
            id: textGradient
            imageSource: "asset:///images/carousel/photo_carousel_gradient.png"
            overlapTouchPolicy: OverlapTouchPolicy.Allow
            scalingMethod: ScalingMethod.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Bottom
            opacity: (showSnippet || showDateAndAuthor) ? 1 : 0
            maxHeight: conMan.source.getPropertyByName("carouselTextGradientHeight")
            touchPropagationMode: TouchPropagationMode.PassThrough
        }
        Container {
            id: greyBackground
            opacity: (showCaption && !tagDisplayModeActive) ? 1 : 0
            overlapTouchPolicy: OverlapTouchPolicy.Allow
            background: Color.create("#A5000000")
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            touchPropagationMode: TouchPropagationMode.PassThrough
        }
        Container { id: overlayControlsContainer
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            overlapTouchPolicy: OverlapTouchPolicy.Allow

            onCreationCompleted: {
                if (overlayControlsContainer.accessibility !== undefined) {
                    overlayControlsContainer.accessibility  = a11yLoader.loadA11ySettings("asset:///a11y/A11yCustomCarousel.qml", overlayControlsContainer);
                    a11yLoader.enableA11y(actionContainer);
                    a11yLoader.enableA11y(captionContainer);
                }
            }

            function swipeRight() {
                root.swipeRight();
            }

            function swipeLeft() {
                root.swipeLeft();
            }

            Container { // Caption + Separator
                id: captionContainer
                horizontalAlignment: HorizontalAlignment.Fill
                overlapTouchPolicy: OverlapTouchPolicy.Allow
                layout: DockLayout { }
                leftPadding: 15
                rightPadding: 15
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }

                Container { id: innerCaptionContainer
                    visible: !tagDisplayModeActive
                    overlapTouchPolicy: OverlapTouchPolicy.Allow
                    horizontalAlignment: HorizontalAlignment.Fill
                    verticalAlignment: VerticalAlignment.Fill
                    layout: DockLayout { }
                    bottomPadding: 15

                    onCreationCompleted: {
                        if (innerCaptionContainer.accessibility !== undefined) {
                            innerCaptionContainer.accessibility  = a11yLoader.loadA11ySettings("asset:///a11y/A11yCustomCarousel.qml", innerCaptionContainer);
                            a11yLoader.enableA11y(scrollView);
                            a11yLoader.enableA11y(snippet);
                        }
                    }

                    function swipeRight() {
                        root.swipeRight();
                    }

                    function swipeLeft() {
                        root.swipeLeft();
                    }

                    ScrollView { id: scrollView
                        visible: showCaption || showDateAndAuthor
                        horizontalAlignment: HorizontalAlignment.Fill
                        verticalAlignment: VerticalAlignment.Fill
                        overlapTouchPolicy: showDateAndAuthor ? OverlapTouchPolicy.Allow : OverlapTouchPolicy.Deny
                        scrollViewProperties.scrollMode: showDateAndAuthor ? ScrollMode.None : ScrollMode.Vertical
                        implicitLayoutAnimationsEnabled: false
                        gestureHandlers: TapHandler {
                            onTapped: {
                                if (!tapHandled && showMore) {
                                    tapHandled = true;
                                    showMore = false;
                                }
                            }
                        }
                        Container { id: scrollviewContainer
                            horizontalAlignment: HorizontalAlignment.Fill
                            verticalAlignment: VerticalAlignment.Fill
                            overlapTouchPolicy: OverlapTouchPolicy.Allow
                            layout: DockLayout { }
                            implicitLayoutAnimationsEnabled: false
                            property string a11yName: captionLabel.text + (captionLabel.text != "" ? ". " : "") + dateLabel.text

                            onCreationCompleted: {
                                if (scrollviewContainer.accessibility !== undefined) {
                                    scrollviewContainer.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11yCustomCarousel.qml", scrollviewContainer);
                                }
                            }
                            function swipeRight() {
                                root.swipeRight();
                            }

                            function swipeLeft() {
                                root.swipeLeft();
                            }

                            function tapped() {
                                if (showMore) {
                                    // tapHandles needs to be set to false here because the onTouchCapture of the root container 
                                    // is not being triggered when a11y is active. It needs to be false so that snippet's onClicked 
                                    // can be triggered again
                                    tapHandled = false;
                                    showMore = false;
                                }
                            }

                            Container {
                                verticalAlignment: VerticalAlignment.Bottom
                                Label {
                                    id: captionLabel
                                    visible: hasCaption
                                    multiline: true
                                    textFormat: TextFormat.Html
                                    textStyle.base: captionTextStyle.style
                                    implicitLayoutAnimationsEnabled: false
                                    topMargin: 0
                                }
                                Container {
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.LeftToRight
                                    }
                                    Label {
                                        id: dateLabel
//                                        text: "YESTERDAY AT 4:14PM"
                                        textStyle.base: captionPostDetailTextStyle.style
                                        rightMargin: 0
                                    }
                                    Container { // TODO: Set the audience. This should also be an imageview.
                                        id: audience
                                        background: Color.Red
                                        visible: false
                                        verticalAlignment: VerticalAlignment.Fill
                                        minWidth: 36
                                    }
                                }
                            }
                        }
                    }
                    CustomContainer { id: snippet // Snippet
                        visible: showSnippet
                        horizontalAlignment: HorizontalAlignment.Fill
                        verticalAlignment: VerticalAlignment.Bottom
                        implicitLayoutAnimationsEnabled: false
                        leftPadding: 5
                        rightPadding: 5
                        a11yName: snippetLabel.text
                        Label {
                            id: snippetLabel
                            multiline: true
                            autoSize.maxLineCount: 2
                            text: caption
                            textFormat: TextFormat.Html
                            textStyle.base: captionTextStyle.style
                            rightMargin: 0
                            bottomMargin: 0
                        }
                        Label {
                            topMargin: 0
                            text: qsTrId("see_more")
                            textStyle.base: captionPostDetailTextStyle.style
                        }
                        onClicked: {
                            if (!tapHandled) {
                                tapHandled = true;
                                showMore = true;
                            }
                        }
                    }
                }
                Container {
                    id: separator
                    visible: !tagDisplayModeActive
                    horizontalAlignment: HorizontalAlignment.Fill
                    verticalAlignment: VerticalAlignment.Bottom
                    background: Color.create("#9F9F9F")
                    topMargin: 0
                    minHeight: 2
                    maxHeight: 2
                }
            }
            Container { id: actionContainer; objectName: "actionContainer" // Actions
                leftPadding: 15
                rightPadding: 15
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Bottom

                overlapTouchPolicy: OverlapTouchPolicy.Allow
                layout: DockLayout { }
                Container { // Like, Comment, Tag buttons
                    verticalAlignment: VerticalAlignment.Fill
                    horizontalAlignment: HorizontalAlignment.Left
                    overlapTouchPolicy: OverlapTouchPolicy.Allow
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    CustomButton {
                        id: likeButton
                        objectName: "likeButton"
                        visible: root.canLike
                        enabled: !tagDisplayModeActive
                        rightMargin: conMan.source.getPropertyByName("carouselOverlayActionIconSideMargin")
                        leftMargin: conMan.source.getPropertyByName("carouselOverlayActionIconSideMargin")
                        a11yName: qsTrId("like_button_screenreader_name")
                        bgNormal: (root.userLikes) ? "asset:///images/carousel/icon-like-ufi-pressed@2x.png" : "asset:///images/carousel/icon-like-ufi-active@2x.png"
                        bgPressed: (root.userLikes) ? "asset:///images/carousel/icon-like-ufi-active@2x.png" : "asset:///images/carousel/icon-like-ufi-pressed@2x.png"

                        imageWidth: conMan.source.getPropertyByName("carouselOverlayActionIconWidth")
                        imageHeight: conMan.source.getPropertyByName("carouselOverlayActionIconHeight")

                        onClicked: {
                            root.likeClicked();
                        }
                        onCreationCompleted: {
                            compatibilityManager.setNavigationLeftAllowed(likeButton,false);
                        }
                    }
                    CustomButton {
                        id: commentButton
                        objectName: "commentButton"
                        visible: root.canComment
                        enabled: !tagDisplayModeActive
                        rightMargin: conMan.source.getPropertyByName("carouselOverlayActionIconSideMargin")
                        leftMargin: conMan.source.getPropertyByName("carouselOverlayActionIconSideMargin")
                        a11yName: qsTrId("comment_button_screenreader_name")
                        bgNormal: "asset:///images/carousel/icon-comment@2x.png"
                        bgPressed: "asset:///images/carousel/icon-comment@2x.png"

                        imageWidth: conMan.source.getPropertyByName("carouselOverlayActionIconWidth")
                        imageHeight: conMan.source.getPropertyByName("carouselOverlayActionIconHeight")

                        onClicked: {
                            // show comment overlay
                            commentBubbleFromCountContainer = false;
                            root.viewLikesAndCommentsClicked(true);
                        }
                    }
                    CustomButton {
                        id: tagButton
                        objectName: "tagButton"
                        bgNormal: "asset:///images/carousel/icon-tag@2x.png"
                        bgPressed: "asset:///images/carousel/icon-tag@2x.png"
                        a11yName: qsTrId("tagpeople_button_screenreader_name")
                        rightMargin: conMan.source.getPropertyByName("carouselOverlayActionIconSideMargin")
                        leftMargin: conMan.source.getPropertyByName("carouselOverlayActionIconSideMargin")
                        imageWidth: conMan.source.getPropertyByName("carouselOverlayActionIconWidth")
                        imageHeight: conMan.source.getPropertyByName("carouselOverlayActionIconHeight")
                        onClicked: {
                            root.tagDisplayModeActive = !root.tagDisplayModeActive;
                            root.tagsClicked(tagDisplayModeActive);
                        }
                    }
                    CustomButton {
                        id: moreOptionIcon
                        objectName: "moreOptionIcon"
                        bgNormal: "asset:///images/carousel/icon-moreoption.png"
                        bgPressed: "asset:///images/carousel/icon-moreoption.png"
                        //: Screen reader name for the more action button in the photo full screen overlay
                        //% "More Actions"
                        a11yName: qsTrId("moreactions_button_screenreader_name")
                        rightMargin: conMan.source.getPropertyByName("carouselOverlayActionIconSideMargin")
                        leftMargin: conMan.source.getPropertyByName("carouselOverlayActionIconSideMargin")
                        imageWidth: conMan.source.getPropertyByName("carouselOverlayActionIconWidth")
                        imageHeight: conMan.source.getPropertyByName("carouselOverlayActionIconHeight")
                        onClicked: {
                            root.moreOptionIconClicked();
                        }
                        onCreationCompleted: {
                            compatibilityManager.setFocusable(moreOptionIcon, true);
                            if (commentCountLabel.text.length == 0 & likeCountLabel.text.length == 0) {
                                compatibilityManager.setNavigationRightAllowed(moreOptionIcon,false);
                            } else {
                                compatibilityManager.setNavigationRightAllowed(moreOptionIcon,true);
                                compatibilityManager.setNavigationRight(moreOptionIcon,countContainer);
                            }
                        }
                    }
                }
                CustomContainer { id: countContainer
                    enabled: !tagDisplayModeActive
                    verticalAlignment: VerticalAlignment.Center
                    horizontalAlignment: HorizontalAlignment.Right
                    overlapTouchPolicy: OverlapTouchPolicy.Allow
                    layout: StackLayout {}
                    
                    onClicked: {
                        if(commentCountLabel.text.length > 0 || likeCountLabel.text.length > 0) {
                           tapHandled = true;
                           commentBubbleFromCountContainer = true;
                           root.viewLikesAndCommentsClicked(false);
                        }                        
                    }

                    onCreationCompleted: {
                           compatibilityManager.setFocusable(countContainer,true);
                           compatibilityManager.setNavigationRightAllowed(countContainer,false);                        
                    }
                    
                    Label { id: likeCountLabel
                        visible: text.length > 0
                        verticalAlignment: commentCountLabel.text.length > 0 ? VerticalAlignment.Top : VerticalAlignment.Center
                        horizontalAlignment: HorizontalAlignment.Right
                        bottomMargin: 0
                        textStyle.color: Color.create(Constants.CAROUSEL_LIKE_AND_COMMENT_TEXT_COLOR)
                        textStyle.fontSize: FontSize.PointValue
                        textStyle.fontSizeValue: conMan.source.getPropertyByName("carouselCaptionFontSizeValue")
                        textStyle.fontWeight: FontWeight.W500
                        overlapTouchPolicy: OverlapTouchPolicy.Allow
                    }
                    Label { id: commentCountLabel
                        visible: text.length > 0
                        verticalAlignment: likeCountLabel.text.length > 0 ? VerticalAlignment.Bottom : VerticalAlignment.Center
                        horizontalAlignment: HorizontalAlignment.Right
                        topMargin: 0
                        textStyle.color: Color.create(Constants.CAROUSEL_LIKE_AND_COMMENT_TEXT_COLOR)
                        textStyle.fontSize: FontSize.PointValue
                        textStyle.fontSizeValue: conMan.source.getPropertyByName("carouselCaptionFontSizeValue")
                        textStyle.fontWeight: FontWeight.W500
                        overlapTouchPolicy: OverlapTouchPolicy.Allow
                    }
                }
            }
        }
    }

    Container {  // For positioning doneButton
        verticalAlignment: VerticalAlignment.Top
        horizontalAlignment: HorizontalAlignment.Right
        topPadding: conMan.source.getPropertyByName("defaultOverlayButtonScreenGap")
        rightPadding: conMan.source.getPropertyByName("defaultOverlayButtonScreenGap")

        CustomButton { id: doneButton
            visible: true
            overlapTouchPolicy: OverlapTouchPolicy.Allow
            title: qsTrId("done_title_for_generic_done_button_that_dismisses_a_view_this_needs_to_be_a_short_string_to_avoid_truncation_1")
            textColor: Color.White
            bgNormal: "asset:///images/carousel/photoviewer_DoneButton_Normal.amd"
            bgPressed: "asset:///images/carousel/photoviewer_DoneButton_Pressed.amd"
            preferredHeight: conMan.source.getPropertyByName("defaultOverlayButtonHeight")
            paddingLeft: conMan.source.getPropertyByName("defaultOverlayButtonSidePadding")
            paddingRight: conMan.source.getPropertyByName("defaultOverlayButtonSidePadding")
            textOffsetY: -2

            property bool buttonEnabled: true
            onClicked: {
                if (!buttonEnabled) {
                    return;
                }

                buttonEnabled = false;  // Prevent double tap.
                root.doneClicked();
            }
        }
    }

    Container {
        id: bubbleHolder
        bottomPadding: Math.max(0, -((root.orientation == UIOrientation.Portrait ? dd.screenHeight : dd.screenWidth) - root.height))
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        layout: DockLayout {
        }
        overlapTouchPolicy: OverlapTouchPolicy.Allow
        touchPropagationMode: (root.showBubble) ? TouchPropagationMode.Full : TouchPropagationMode.None
//        opacity: (root.showBubble) ? 1.0 : 0.0
        visible: showOverlay && showBubble
    }
}
