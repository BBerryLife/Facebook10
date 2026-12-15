import bb.cascades 1.0
import "../feed"
import "../controls"
import "../.."

Container {
    id: photoCommentContainer
    
    property alias commentIndex: commentContainer.commentIndex
    property alias profileId: commentContainer.profileId
    
    property alias name: commentContainer.name
    property alias message: commentContainer.message
    property alias time: commentContainer.time
    
    property alias likeCount: commentContainer.likeCount
    
    property alias canLike: commentContainer.canLike
    property alias isLiked: commentContainer.isLiked
    property alias isPhotoComment: commentContainer.isPhotoComment
    property alias isStickerComment: commentContainer.isStickerComment
    property alias showCommentFunction: commentContainer.showCommentFunction

    property real containerWidth: dd.screenWidth
    
    signal profileSelected(string profileId)
    signal likeClicked(int commentIndex)
    signal likeCountClicked(int commentIndex)
    signal commentPhotoClicked(int commentIndex)
    signal longPressed(int commentIndex)
    signal setFocusToLike()
    
    attachedObjects: [
        DisplayDimensions { id: dd },
        ConstantsManager {id: conMan},
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    photoCommentContainer.containerWidth = dd.screenWidth - (2 * (conMan.source.getPropertyByName("commentsBubbleSidePadding") + conMan.source.getPropertyByName("defaultSmallPadding")));
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    photoCommentContainer.containerWidth = dd.screenHeight - (2 * (conMan.source.getPropertyByName("commentsBubbleSidePadding") + conMan.source.getPropertyByName("defaultSmallPadding")));
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    photoCommentContainer.containerWidth = dd.screenWidth - (2 * (conMan.source.getPropertyByName("commentsBubbleSidePadding") + conMan.source.getPropertyByName("defaultSmallPadding")));
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    photoCommentContainer.containerWidth = dd.screenHeight - (2 * (conMan.source.getPropertyByName("commentsBubbleSidePadding") + conMan.source.getPropertyByName("defaultSmallPadding")));
                }
            }
        }
    ]
    
    minWidth: containerWidth
    maxWidth: containerWidth
    preferredWidth: containerWidth
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    topPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
    rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
    layout: DockLayout { }
    Comment {
        id: commentContainer
        horizontalAlignment: HorizontalAlignment.Fill
        
        onProfileSelected: {
            photoCommentContainer.profileSelected(profileId);
        }
        
        onLikeClicked: {
            photoCommentContainer.likeClicked(commentIndex);
        }
        
        onLikeCountClicked: {
            photoCommentContainer.likeCountClicked(commentIndex);
        }
        
        onCommentPhotoClicked: {
            photoCommentContainer.commentPhotoClicked(commentIndex);
        }
        onCreationCompleted: {
            compatibilityManager.setNavigationRightAllowed(commentContainer,true);
            compatibilityManager.setNavigationRight(commentContainer, commentFunction);
        }
    }
    
    CustomButton { id: commentFunction; objectName: "commentFunction"
        verticalAlignment: VerticalAlignment.Top
        horizontalAlignment: HorizontalAlignment.Right
        visible: showCommentFunction
        //: Screen reader name for the action button in the comment 
        //% "Comment Actions"
        a11yName: qsTrId("action_on_comment_button_screenreader_name")
        paddingTop:    conMan.source.getPropertyByName("storyFunctionButtonPadding")
        paddingBottom: conMan.source.getPropertyByName("storyFunctionButtonPadding")
        paddingLeft:   conMan.source.getPropertyByName("storyFunctionButtonPadding")
        paddingRight:  conMan.source.getPropertyByName("storyFunctionButtonPadding")
        minWidth:      conMan.source.getPropertyByName("storyFunctionButtonWidth") // Image width + left & right paddings
        preferredWidth: conMan.source.getPropertyByName("storyFunctionButtonWidth")
        maxWidth:       conMan.source.getPropertyByName("storyFunctionButtonWidth")
        minHeight:      conMan.source.getPropertyByName("storyFunctionButtonHeight") // Image height + top & bottom paddings
        preferredHeight: conMan.source.getPropertyByName("storyFunctionButtonHeight")
        maxHeight:       conMan.source.getPropertyByName("storyFunctionButtonHeight")
        imageSource: "asset:///images/comment/feed_story_chevron.png"
        onClicked: {
            photoCommentContainer.longPressed(commentIndex);
        }
        onCreationCompleted: {
            compatibilityManager.setFocusable(commentFunction, true);
        }
    }
    onTouch: {
        if(showCommentFunction && event.isDown() && event.target.objectName != "likeLabel" && event.target.objectName != "likeImageView" && event.target.objectName != "commentLikeCount" ) {
            background = Color.create("#E1E3E6");
        } else if (showCommentFunction && (event.isUp() || event.isCancel())){
            background = Color.Transparent;
        }
    }
    gestureHandlers: LongPressHandler {
        onLongPressed: {
            commentContainer.isLikeClicked = true;
            photoCommentContainer.longPressed(commentIndex);
        }
    }

    onSetFocusToLike: {
        commentContainer.setFocusToLike();
    }

    onCreationCompleted: {
        compatibilityManager.setDefaultHighlightEnabled(photoCommentContainer,false);
    }
}
