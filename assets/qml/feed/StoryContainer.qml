import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../.."
import "../../constants.js" as Constants
import "../controls"

Container { id: root
    property bool isChild: false
    
    // have to use this method of determine parenthood because Container::count()
    // is not reliable for when controls are added dynamically
    property bool isParent: childStoriesContainer.actualHeight > 0.0
    property bool showStoryData: true
    
    property real containerWidth: dd.screenWidth

    // general
    
    function addChildStory(control) {
        childStoriesContainer.add(control);
    }
    
    function clearChildStories(){
        childStoriesContainer.removeAll();
    }

    property bool permalink: false
    property bool fromComment: true

    property alias story: storyHeader.story
    property alias indirect: storyHeader.indirect
    property alias showFunctionButton: storyHeader.showFunctionButton
    property alias header: storyHeader.header
    property alias headerCount: storyHeader.headerCount
    property alias authorImageSource: storyHeader.authorImageSource
    property alias time: storyHeader.time
    property alias audienceImageSource: storyHeader.audienceImageSource
    
    property alias message: storyMessage.text
    
    property bool canLike: true
    property bool canComment: true
    property bool canShare: false
    property alias isLiked: feedbackBar.isLiked
    
    property alias likesComments: likesCommentsLabel.text
    property alias showCounts: likesCommentsLabel.visible
    
    property alias headerActiveTextHandler: storyHeader.headerActiveTextHandler
    property alias messageActiveTextHandler: storyMessage.activeTextHandler
    
    property alias paddingBackground: root.background
    
    // friends
    property bool multipleFriends: false
     
    property alias toUserId: storyHeader.toUserId
    property alias fromUserId: storyHeader.fromUserId
    
    // inner container
    default property alias storyHolder: storyDataContainer.controls
    
    // signals
    signal profileSelected(string userId)
    signal functionButtonClicked()
    
    signal likeClicked()
    signal commentClicked()
    signal shareClicked()
    signal storyClicked()
    signal headerClicked()
    signal setFocustoCommentButton()
    
    // testing
    
    function testLookAndFeel() {
        message = "<html>Today I had a really pleasant lunch with <a>Jane Smith</a>!</html>"
        storyHeader.testLookAndFeel();
    }

	attachedObjects: [
        DisplayDimensions { id: dd },
        ConstantsManager { id: conMan },
        OrientationHandler { id: handler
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
        ImagePaintDefinition { id: outerBack
            imageSource: "asset:///images/feed/newsfeed_Background_Outer_angora.amd"
        },
        ImagePaintDefinition { id: innerBack
            imageSource: "asset:///images/feed/newsfeed_Subattachment_Background_angora.amd"
        },
        ImagePaintDefinition { id: outerPermalink
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Top_angora.amd"
        },
        A11yLoader { id: a11yLoader }
    ]
        

    onLikeClicked: {
    }

	// TODO: change back to permalink
	background: isChild ? innerBack.imagePaint : (permalink ? outerPermalink.imagePaint : outerBack.imagePaint)
    
    horizontalAlignment: HorizontalAlignment.Fill

    onCreationCompleted: {
        if (!isChild) {
            verticalAlignment: VerticalAlignment.Fill
        }
        compatibilityManager.setFocusable(root, false)
//        testLookAndFeel();
        
    }

    onSetFocustoCommentButton: {
        if (fromComment) {
            feedbackBar.setFocusToCommentButton();
        } else {
            compatibilityManager.setLocallyFocused(likesCommentsContainer, true);
            likesCommentsLabel.requestFocus();
        }

    }    

    leftPadding: isChild ? conMan.source.getPropertyByName("storyChildParentGap") : conMan.source.getPropertyByName("storySidePadding")
    rightPadding: isChild ? conMan.source.getPropertyByName("storyChildParentGap") : conMan.source.getPropertyByName("storySidePadding")
    topPadding: conMan.source.getPropertyByName("storyTopPadding")
    bottomPadding: permalink ? 0 : conMan.source.getPropertyByName("storyBottomPadding")
    
    clipContentToBounds: false

    Container { id: storyBodyContainer
        horizontalAlignment: HorizontalAlignment.Fill
        clipContentToBounds: false
        leftPadding:   conMan.source.getPropertyByName("storyBodyContainerSidePadding")
        rightPadding:  conMan.source.getPropertyByName("storyBodyContainerSidePadding")
        topPadding:    conMan.source.getPropertyByName("storyBodyContainerTopPadding")
        bottomPadding: likesCommentsLabel.visible ? conMan.source.getPropertyByName("storyBodyContainerBottomPaddingWithLikesComments") : conMan.source.getPropertyByName("storyBodyContainerBottomPadding")

        StoryHeader { id: storyHeader
            showInfo: true
            bottomMargin: conMan.source.getPropertyByName("storyHeaderBottomMargin")
            
            onProfileSelected: {
                root.profileSelected(profileId);
            }
            
            onFunctionButtonClicked: {
                console.log("storyHeader::onFunctionButtonClicked");                
                root.functionButtonClicked();
            }
            
            gestureHandlers: [
                TapHandler {
                    onTapped: root.headerClicked();
                }
            ]
        }
    
        Label { id: storyMessage; objectName: "storyMessage" 
            visible: text.length > 0
            bottomMargin: conMan.source.getPropertyByName("storyMessageBottomMargin")
            multiline: true
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            property string description: ""
            content.flags: TextContentFlag.Emoticons
            textStyle {
                fontSize: FontSize.PointValue
                fontSizeValue: Constants.POST_HEADER_MESSAGE_FONT_SIZE
                color: Color.Black
                fontWeight: FontWeight.Normal
            }
        }
        
        Container { id: body
            horizontalAlignment: HorizontalAlignment.Fill
            topMargin:    conMan.source.getPropertyByName("storyBodyTopBottomMargin")
            bottomMargin: conMan.source.getPropertyByName("storyBodyTopBottomMargin")
      	    clipContentToBounds: false

            Container { id: storyDataContainer
                visible: root.showStoryData
                objectName: "storyDataContainer"
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                clipContentToBounds: false
            }
	        
	        Container { id: childStoriesContainer
	            objectName: "childStoriesContainer"
	            horizontalAlignment: HorizontalAlignment.Fill
	            verticalAlignment: VerticalAlignment.Fill
	            clipContentToBounds: false
	            visible: !isChild
	            
	            property real actualWidth: 0.0
	            property real actualHeight: 0.0
	            attachedObjects: [
	                LayoutUpdateHandler {
                        onLayoutFrameChanged: {
                            childStoriesContainer.actualWidth = layoutFrame.width;
                            childStoriesContainer.actualHeight = layoutFrame.height;
                        }
                    }
	            ]
	        }
        }
        
        Container { id: likesCommentsContainer
            topMargin: conMan.source.getPropertyByName("storyLikesCommentsContainerTopMargin")
            visible: likesCommentsLabel.visible
            property alias tapHandler: likeTapHandler
            property alias a11yName: likesCommentsLabel.text
            property string a11yDescription: ""
            
            onCreationCompleted: {
                if (likesCommentsContainer.accessibility !== undefined) {
                    likesCommentsContainer.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11yCustomContainer.qml", likesCommentsContainer);
                }
                compatibilityManager.setFocusable(likesCommentsContainer, true)
            }

	        Label { id: likesCommentsLabel
	            // parents of nested stories do not themselves have like and comments
	            visible: text.length > 0 && !root.permalink && !isParent

	            textStyle {
	                color: Color.LightGray
	                fontWeight: FontWeight.Normal
	                fontSize: FontSize.PointValue
	                fontSizeValue: Constants.POST_HEADER_DATE_FONT_SIZE
	            }

	            implicitLayoutAnimationsEnabled: false
	        }

	        gestureHandlers: [
	            TapHandler { id: likeTapHandler
                    onTapped: {
                        compatibilityManager.setLocallyFocused(likesCommentsContainer, false);
                        fromComment = false;
                        root.storyClicked();
                    }
                }
	        ]
        }
    }
	
    FeedbackBar { id: feedbackBar
        canLike: root.canLike
        canComment: root.canComment
        canShare: root.canShare
        
        // stories that are parents for nested stories do not themselves cannot
        // have a like or comment button
        visible: (root.canLike || root.canComment || root.canShare) && !isParent

		minHeight: conMan.source.getPropertyByName("feedbackBarHeight")
        preferredHeight: conMan.source.getPropertyByName("feedbackBarHeight")
        maxHeight: conMan.source.getPropertyByName("feedbackBarHeight")
        
        onClicked: {
            if (!root.permalink) {
            	root.storyClicked();
            }
        }
        
        onLikeClicked: {
            root.likeClicked();
        }
        
        onCommentClicked: {
            fromComment = true;
            root.commentClicked();
        }
        
        onShareClicked: {
            root.shareClicked();
        }
    }
}

