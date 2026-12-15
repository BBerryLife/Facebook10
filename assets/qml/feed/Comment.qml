import bb.cascades 1.0
import "../../constants.js" as Constants
import "../controls"
import "../.."

Container {
    id: commentContainer
    
    property int commentIndex: 0
    property string profileId: "0"
    
    property alias name: fromNameLabel.text
    property alias message: messageLabel.text
    property alias time: timeLabel.text
    
    property int likeCount: 4
    property alias canLike: likeContainer.visible
    property bool isLiked: false
    property bool isLikeClicked: false
    property bool isLikeCountClicked: false
    property bool isPhotoComment: false
    property bool isStickerComment: false
    property bool showCommentFunction: false
    
    signal profileSelected(string profileId)
    signal likeClicked(int commentIndex)
    signal likeCountClicked(int commentIndex)
    signal commentPhotoClicked(int commentIndex)
    
    function setFocusToLike() {
        if(isLikeCountClicked) {
            isLikeCountClicked = false;
            likeImageView.requestFocus();
        } else {
            if(isLikeClicked) {
                isLikeClicked = false;
                compatibilityManager.setFocusable(likeContainer,true);
                likeLabel.requestFocus();
            }
        }
    }

    attachedObjects: ConstantsManager { id: conMan }

    onLikeClicked: {
        isLiked = !isLiked;
        
        if (isLiked) {
            likeCount += 1;
        } else {
            likeCount -= 1;
            
            if (likeCount < 0) {
                  likeCount = 0;
            }
        }
    }
    
    onIsStickerCommentChanged: {
        commentPhotoStory.isStickerComment = commentContainer.isStickerComment;
    }

    onLikeCountChanged: {
        compatibilityManager.setNavigationRightAllowed(likeContainer,(commentContainer.likeCount > 0));
    }
    
    background: Color.Transparent
    horizontalAlignment: HorizontalAlignment.Fill
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }

    ClickableImageView { id: fromImageView
        objectName: "fromImageView"
        imageSource: "asset:///images/personHuge.png"
        background: Color.Transparent
        
        scalingImageMethod: ScalingMethod.AspectFill
        
        minWidth:        conMan.source.getPropertyByName("commentAuthorImageSize")
        preferredWidth:  conMan.source.getPropertyByName("commentAuthorImageSize")
        maxWidth:        conMan.source.getPropertyByName("commentAuthorImageSize")
        minHeight:       conMan.source.getPropertyByName("commentAuthorImageSize")
        preferredHeight: conMan.source.getPropertyByName("commentAuthorImageSize")
        maxHeight:       conMan.source.getPropertyByName("commentAuthorImageSize")
    
        leftPadding: 6
        rightPadding: 6
        topPadding: 6
        bottomPadding: 6
    
        rightMargin: 14
    
        onClicked: {
            commentContainer.profileSelected(commentContainer.profileId);
        }
    }
    
    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.TopToBottom
        }

        Container {
            id: fromNameLabelContainer
            Label {
                id: fromNameLabel
                objectName: "fromNameLabel"
                text: "{name}"

                textStyle.color: Color.Black
                textStyle.fontWeight: FontWeight.W500
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: Constants.POST_HEADER_NAME_FONT_SIZE

                bottomMargin: 0
            }
        }
        
        Container {
            bottomPadding: 5
            
            Label {
                id: messageLabel
                objectName: "messageLabel"
                
                text: "{message}";
                multiline: true
                content.flags: TextContentFlag.Emoticons
                textStyle {
                    color: Color.Black
                    fontSize: FontSize.PointValue
                    fontSizeValue: Constants.POST_HEADER_MESSAGE_FONT_SIZE
                    fontWeight: FontWeight.Normal
                }
            }

            PhotoStory {
                id: commentPhotoStory
                objectName: "commentPhotoStory"
                visible: isPhotoComment || isStickerComment

                onCreationCompleted: {
                    commentPhotoStory.shadowVisible = false;
                }
               
                onPhotoClicked: {   
                    commentContainer.commentPhotoClicked(commentContainer.commentIndex);
                }

                onSetOtherPortraitDimensions: {
                    commentPhotoStory.prefWidth = commentPhotoStory.dispWidth
                                                - (2 * (conMan.source.getPropertyByName("commentsBubbleSidePadding") + conMan.source.getPropertyByName("defaultSmallPadding")))
                                                -(conMan.source.getPropertyByName("commentAuthorImageSize") + 2*fromImageView.leftPadding);

                    commentPhotoStory.prefHeight = commentPhotoStory.dispHeight
                                                - (2*conMan.source.getPropertyByName("navigationBarHeight"))
                                                - (2*conMan.source.getPropertyByName("carouselBubbleTitleBarHeight"))
                                                - (conMan.source.getPropertyByName("commentAuthorImageSize") + 2*fromImageView.topPadding);

                    if( commentPhotoStory.dispHeight > (1.5* commentPhotoStory.dispWidth) ) {
                        commentPhotoStory.prefHeight = commentPhotoStory.prefHeight *0.3;
                    } else if( commentPhotoStory.dispHeight == commentPhotoStory.dispWidth ) {
                        commentPhotoStory.prefHeight = commentPhotoStory.prefHeight *0.5;
                    } else {
                        commentPhotoStory.prefHeight = commentPhotoStory.prefHeight *0.8;
                    }
                }

                onSetOtherLandscapeDimensions: {
                    commentPhotoStory.prefWidth = commentPhotoStory.dispHeight
                                               - (2 * (conMan.source.getPropertyByName("commentsBubbleSidePadding") + conMan.source.getPropertyByName("defaultSmallPadding")))
                                               - (conMan.source.getPropertyByName("commentAuthorImageSize") + 2*fromImageView.leftPadding);
                    commentPhotoStory.prefHeight = commentPhotoStory.dispWidth
                                               - (2*conMan.source.getPropertyByName("navigationBarHeight"))
                                               - (2*conMan.source.getPropertyByName("carouselBubbleTitleBarHeight"))
                                               - (conMan.source.getPropertyByName("commentAuthorImageSize") + 2*fromImageView.topPadding);
                   if( commentPhotoStory.dispHeight == commentPhotoStory.dispWidth ) {
                       commentPhotoStory.prefHeight = commentPhotoStory.prefHeight *0.5;
                   } 

                }
            }
        }
        Container {
            id: metadataContainer
            
            attachedObjects: [
                TextStyleDefinition {
                    id: commentMetadataTextStyle
                    color: Color.LightGray
                    fontSize: FontSize.PointValue
                    fontSizeValue: Constants.POST_HEADER_DATE_FONT_SIZE
                    fontWeight: FontWeight.Normal
                }
            ]
            
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            
            Label {
                id: timeLabel
                text: "{Date} at {Time}"
                textStyle.base: commentMetadataTextStyle.style
                rightMargin: 5
            }
            
            Label {
                text: "\u00B7"
                textStyle.base: commentMetadataTextStyle.style
                visible: commentContainer.canLike
                
                leftMargin: 0
                rightMargin: 5
            }
            
            CustomContainer {
                id: likeContainer
                background: isClicked ? Color.create("#20BFFF") : Color.Transparent
                
                onClicked: {
                    isLikeClicked = true;
                    commentContainer.likeClicked(commentContainer.commentIndex);
                }

                onCreationCompleted: {
                    compatibilityManager.setFocusable(likeContainer,true);
                    compatibilityManager.setNavigationRightAllowed(likeContainer,(commentContainer.likeCount > 0));
                }

                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }

                leftMargin: 0
                rightMargin: 5

                Label {
                    id: likeLabel
                    objectName: "likeLabel"
                    
                    text: commentContainer.isLiked ? qsTrId("unlike__the_text_shown_to_the_user_in_feed_indicating_that_they_can_unlike_a_piece_of_content") : qsTrId("like__the_text_shown_to_the_user_in_feed_indicating_that_they_can_like_a_piece_of_content")
                    textStyle.base: commentMetadataTextStyle.style
                    textStyle.color: Color.create(Constants.LINK_TEXT_COLOR)
                
                    leftMargin: 0
                }
            }
            
            Container {
                id: outerLikeCountContainer
                visible: true

                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }

                Label {
                    text: "\u00B7"
                    textStyle.base: commentMetadataTextStyle.style
                    
                    leftMargin: 5
                    rightMargin: 5
                    
                    visible: commentContainer.likeCount > 0
                }
                
                CustomContainer {
                    id: innerLikeCountContainer
                    
                    visible: commentContainer.likeCount > 0
                    background: isClicked ? Color.LightGray : Color.Transparent
                    
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }

                    onClicked: {
                        isLikeCountClicked = true;
                        commentContainer.likeCountClicked(commentContainer.commentIndex);
                    }

                    ImageView {
                        id: likeImageView
                        objectName: "likeImageView"
                        
                        imageSource: "asset:///images/comment/permalink_Comment_LikeIcon_Normal@2x.png"
                        verticalAlignment: VerticalAlignment.Center
                        rightMargin: 5
                        onCreationCompleted: {
                            compatibilityManager.setFocusable(likeImageView,true);
                            compatibilityManager.setNavigationRightAllowed(likeImageView,false);
                        }
                    }
                    
                    Label {
                        id: commentLikeCount
                        objectName: "commentLikeCount"
                        
                        text: commentContainer.likeCount.toString()
                        textStyle.base: commentMetadataTextStyle.style
                        textStyle.color: Color.create(Constants.LINK_TEXT_COLOR)
                        
                        leftMargin: 2
                    }
                }
            }
        }
    }
}
