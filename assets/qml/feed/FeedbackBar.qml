import bb.cascades 1.0
import "../.."
import "../controls"
import "../../constants.js" as Constants

Container {
    id: root
    
    property alias canLike: likeButton.visible
    property alias canComment: commentButton.visible
    property alias canShare: shareButton.visible
    
    property bool actionable: true
    property bool isLiked: false
    
    property bool permalink: false
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        ImplicitAnimationController {
            id: implicitAnimationController
            enabled: true
            propertyName: "translationY"
        },
        ImagePaintDefinition {
            id: back
            imageSource: "asset:///images/feed/feedback/newsfeed_StoryFeedback_SingleBackground_Normal_angora.amd"
        },
        ImagePaintDefinition {
            id: backPermalink
            imageSource: "asset:///images/feed/permalink/permalink_StoryFeedback_SingleBackground_Normal_angora.amd"
        }
    ]
    
    signal likeClicked
    signal commentClicked
    signal shareClicked
    signal clicked
    
    function setFocusToCommentButton() {
        commentButton.requestFocus();
    }

    layout: DockLayout {
    }
    
    Container {
	    background: permalink ? backPermalink.imagePaint : back.imagePaint
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        property bool isClicked: false
        onTouch: {
            if (event.isDown() && event.propagationPhase == PropagationPhase.AtTarget) {
                // the click is only started if this container is actionable
                isClicked = actionable;
            } else if (event.isUp() && event.propagationPhase == PropagationPhase.AtTarget) {
                if (isClicked) {
                    root.clicked();
                }
                isClicked = false;
            } else if (event.isCancel()) {
                isClicked = false;
            }
        }
        
        CustomButton { id: likeButton
            objectName: "likeButton"
            title: qsTrId("like__the_text_shown_to_the_user_in_feed_indicating_that_they_can_like_a_piece_of_content")
            textColor: root.isLiked ? Color.create(Constants.FEEDBACK_BAR_SELECTED_TEXT_COLOR) : (touched ? Color.create(Constants.FEEDBACK_BAR_HIGHLIGHTED_TEXT_COLOR) : Color.create(Constants.FEEDBACK_BAR_TEXT_COLOR))
            shadowColor: Color.White
            shadowOffset: conMan.source.getPropertyByName("feedbackBarButtonShadowOffset");
            
            imageWidth: conMan.source.getPropertyByName("feedbackBarButtonImageWidth");
            imageHeight: conMan.source.getPropertyByName("feedbackBarButtonImageHeight");
            
            imageTextPadding: conMan.source.getPropertyByName("feedbackBarButtonImageTextGap");
            imageSource: root.isLiked ? "asset:///images/feed/feedback/newsfeed_StoryFeedback_Icon_Like_Selected_angora.png" : (touched ? "asset:///images/feed/feedback/newsfeed_StoryFeedback_Icon_Like_Highlighted_angora.png" : "asset:///images/feed/feedback/newsfeed_StoryFeedback_Icon_Like_Normal_angora.png")
            
            bgNormal: "asset:///images/feed/feedback/newsfeed_StoryFeedback_LeftBackground_Normal_angora.amd"
            bgPressed: "asset:///images/feed/feedback/newsfeed_StoryFeedback_LeftBackground_Highlighted_angora.amd"
            
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
            textOffsetY: conMan.source.getPropertyByName("feedbackBarButtonTextOffsetY")
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: Constants.FEEDBACK_BAR_FONT_SIZE
            textStyle.fontWeight: FontWeight.W500
            
            onClicked: {
                isLiked = !isLiked;
				root.likeClicked();
            	if (isLiked) {
            		animateImage();
            	}
            }

			layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
        CustomButton { id: commentButton
            objectName: "commentButton"

			title: qsTrId("comment__the_text_shown_to_the_user_in_feed_indicating_that_they_can_comment_a_piece_of_content")
            textColor: touched ? Color.create(Constants.FEEDBACK_BAR_HIGHLIGHTED_TEXT_COLOR) : Color.create(Constants.FEEDBACK_BAR_TEXT_COLOR)
            
            shadowColor: Color.White
            shadowOffset: conMan.source.getPropertyByName("feedbackBarButtonShadowOffset");
            
            imageWidth: conMan.source.getPropertyByName("feedbackBarButtonImageWidth");
            imageHeight: conMan.source.getPropertyByName("feedbackBarButtonImageHeight");
            imageTextPadding: conMan.source.getPropertyByName("feedbackBarButtonImageTextGap");
            imageSource: touched ? "asset:///images/feed/feedback/newsfeed_StoryFeedback_Icon_Comment_Highlighted_angora.png" : "asset:///images/feed/feedback/newsfeed_StoryFeedback_Icon_Comment_Normal_angora.png"
            
            // TODO: use middle buttons when share button is added
            bgNormal: "asset:///images/feed/feedback/newsfeed_StoryFeedback_RightBackground_Normal_angora.amd"
            bgPressed: "asset:///images/feed/feedback/newsfeed_StoryFeedback_RightBackground_Highlighted_angora.amd"
            
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
            textOffsetY: -1
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: Constants.FEEDBACK_BAR_FONT_SIZE
            textStyle.fontWeight: FontWeight.W500
            
            onClicked: {
                root.commentClicked();
            }
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
        CustomButton { id: shareButton
            objectName: "shareButton"
            
            title: qsTrId("share")
            textColor: touched ? Color.create(Constants.FEEDBACK_BAR_HIGHLIGHTED_TEXT_COLOR) : Color.create(Constants.FEEDBACK_BAR_TEXT_COLOR)
            
            shadowColor: Color.White
            shadowOffset: conMan.source.getPropertyByName("feedbackBarButtonShadowOffset");
            
            imageWidth: conMan.source.getPropertyByName("feedbackBarButtonImageWidth");
            imageHeight: conMan.source.getPropertyByName("feedbackBarButtonImageHeight");
            imageTextPadding: conMan.source.getPropertyByName("feedbackBarButtonImageTextGap");
            imageSource: "asset:///images/feed/feedback/newsfeed_StoryFeedback_Icon_Share_Normal_angora.png"
            
            bgNormal: "asset:///images/feed/feedback/newsfeed_StoryFeedback_RightBackground_Normal_angora.amd"
            bgPressed: "asset:///images/feed/feedback/newsfeed_StoryFeedback_RightBackground_Highlighted_angora.amd"
            
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
            textOffsetY: -1
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: Constants.FEEDBACK_BAR_FONT_SIZE
            textStyle.fontWeight: FontWeight.W500
            
            onClicked: {
                root.shareClicked();
            }
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
        Container {
            id: likePlaceholder
            visible: !root.canLike
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
        Container {
            id: commentPlaceholder
            visible: !root.canComment
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
        Container {
            id: sharePlaceholder
            visible: !root.canShare
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
    }
}
