import bb.cascades 1.0
import "../../constants.js" as Constants
import "../feed"
import "../controls"
import "../.."


Container { id: storyCommentContainer
    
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
	
	property bool isPressed: false
	property bool lastComment: false

    signal profileSelected(string userId)
    signal likeClicked(int commentIndex)
    signal likeCountClicked(int commentIndex)
    signal longPressed(int commentIndex)
    signal commentPhotoClicked(int commentIndex)

    background: isPressed ? Color.create("#D3D7DC") : lastComment ? backLast.imagePaint : back.imagePaint
    
    attachedObjects: [
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    storyCommentContainer.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    storyCommentContainer.containerWidth = dd.screenHeight;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    storyCommentContainer.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    storyCommentContainer.containerWidth = dd.screenHeight;
                }
            }
        },
        ImagePaintDefinition {
            id: back
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Fill_angora.amd"
        },
        ImagePaintDefinition {
            id: backLast
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Grey_Bottom_angora.amd"
        },
        ImagePaintDefinition {
            id: separator
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Separator_Top_angora.png"
        }
    ]
    
    minWidth: containerWidth
    maxWidth: containerWidth
    preferredWidth: containerWidth

    horizontalAlignment: HorizontalAlignment.Fill
    
    layout: StackLayout {
    }
    
    leftPadding: 20
    rightPadding: 20
    bottomPadding: lastComment ? 20 : 0

    onCreationCompleted:{
            compatibilityManager.setDefaultHighlightEnabled(storyCommentContainer,false);
    }

    Container {
        preferredHeight: 2
        background: separator.imagePaint
        horizontalAlignment: HorizontalAlignment.Fill
    }
    
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        
        leftPadding: 20
        rightPadding: leftPadding
        topPadding: leftPadding
        bottomPadding: leftPadding
        
        layout: DockLayout { }
        
        Comment {
            id: commentContainer
            
            onProfileSelected: {
                storyCommentContainer.profileSelected(profileId);
            }
            
            onLikeClicked: {
                storyCommentContainer.likeClicked(commentIndex);
            }
            
            onLikeCountClicked: {
                storyCommentContainer.likeCountClicked(commentIndex);
            }
            
            onCommentPhotoClicked: {
                storyCommentContainer.commentPhotoClicked(commentIndex);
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
                storyCommentContainer.longPressed(commentIndex);
            }
            onCreationCompleted: {
                compatibilityManager.setFocusable(commentFunction, true);
            }
        }
    }  
    
    
    onTouch: {
        if(showCommentFunction && event.isDown() && event.target.objectName != "likeLabel" && event.target.objectName != "likeImageView" && event.target.objectName != "commentLikeCount" ) {
            isPressed = true;
        } else if (showCommentFunction && (event.isUp() || event.isCancel())){
            isPressed = false;
        }
    }
    gestureHandlers: LongPressHandler {
        onLongPressed: {
            storyCommentContainer.longPressed(commentIndex);
        }
    }
}