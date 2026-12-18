import bb.cascades 1.4
import "qml/lists"
import "qml/feed"

// Danh sách News Feed: dùng RefreshableListView (kéo để làm mới) và StoryContainer/PhotoStory gốc.
RefreshableListView {
    id: list
    onCreationCompleted: compatibilityManager.hideHighlight(list)

    signal likeRequested(string postId)
    signal moreRequested()
    signal scrollingStateChanged(bool active)
    signal nearEnd(int index)
    signal storyOpened(string postId)
    signal authorOpened(string postId)
    signal mediaOpened(string postId)


    attachedObjects: [
        ListScrollStateHandler {
            onScrollingChanged: {
                list.scrollingStateChanged(scrolling);
            }
            onFirstVisibleItemChanged: {
                if (firstVisibleItem.length > 0) list.nearEnd(firstVisibleItem[0]);
            }
            onAtEndChanged: {
                if (atEnd) list.moreRequested();
            }
        }
    ]

    listItemComponents: [
        ListItemComponent {
            StoryContainer {
                id: sc
                property string av: ListItemData.avatarUri
                property string photo: ListItemData.imageUri
                onAvChanged: compatibilityManager.setChildImage(sc, "storyAuthorImageContainer", av)
                onPhotoChanged: compatibilityManager.setChildImage(sc, "photoImageView", photo)
                onCreationCompleted: {
                    compatibilityManager.setChildImage(sc, "storyAuthorImageContainer", av);
                    compatibilityManager.setChildImage(sc, "photoImageView", photo);
                    compatibilityManager.hideHighlight(sc);
                }
                story: ListItemData.authorLine
                time: ListItemData.timeLabel
                authorImageSource: ListItemData.avatarUri
                message: ListItemData.text
                likesComments: ListItemData.statsLine
                isLiked: ListItemData.viewerLiked
                canLike: true
                canComment: true
                canShare: false
                onLikeClicked: {
                    sc.ListItem.view.likeRequested(ListItemData.postId);
                }
                onStoryClicked: {
                    sc.ListItem.view.storyOpened(ListItemData.postId);
                }
                onCommentClicked: {
                    sc.ListItem.view.storyOpened(ListItemData.postId);
                }
                onHeaderClicked: {
                    sc.ListItem.view.authorOpened(ListItemData.postId);
                }

                PhotoStory {
                    visible: ListItemData.hasImage
                    isVideo: ListItemData.hasVideo
                    imageSource: ListItemData.imageUri
                    onPhotoClicked: {
                        sc.ListItem.view.mediaOpened(ListItemData.postId);
                    }
                }
                Label {
                    visible: ListItemData.extraText.length > 0
                    text: ListItemData.extraText
                    textStyle.color: Color.Gray
                    horizontalAlignment: HorizontalAlignment.Center
                }
            }
        },
        ListItemComponent {
            type: "item"
            StoryContainer {
                id: sc
                property string av: ListItemData.avatarUri
                property string photo: ListItemData.imageUri
                onAvChanged: compatibilityManager.setChildImage(sc, "storyAuthorImageContainer", av)
                onPhotoChanged: compatibilityManager.setChildImage(sc, "photoImageView", photo)
                onCreationCompleted: {
                    compatibilityManager.setChildImage(sc, "storyAuthorImageContainer", av);
                    compatibilityManager.setChildImage(sc, "photoImageView", photo);
                    compatibilityManager.hideHighlight(sc);
                }
                story: ListItemData.authorLine
                time: ListItemData.timeLabel
                authorImageSource: ListItemData.avatarUri
                message: ListItemData.text
                likesComments: ListItemData.statsLine
                isLiked: ListItemData.viewerLiked
                canLike: true
                canComment: true
                canShare: false
                onLikeClicked: {
                    sc.ListItem.view.likeRequested(ListItemData.postId);
                }
                onStoryClicked: {
                    sc.ListItem.view.storyOpened(ListItemData.postId);
                }
                onCommentClicked: {
                    sc.ListItem.view.storyOpened(ListItemData.postId);
                }
                onHeaderClicked: {
                    sc.ListItem.view.authorOpened(ListItemData.postId);
                }

                PhotoStory {
                    visible: ListItemData.hasImage
                    isVideo: ListItemData.hasVideo
                    imageSource: ListItemData.imageUri
                    onPhotoClicked: {
                        sc.ListItem.view.mediaOpened(ListItemData.postId);
                    }
                }
                Label {
                    visible: ListItemData.extraText.length > 0
                    text: ListItemData.extraText
                    textStyle.color: Color.Gray
                    horizontalAlignment: HorizontalAlignment.Center
                }
            }
        }
    ]
}
