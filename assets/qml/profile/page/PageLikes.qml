import bb.cascades 1.0
import "../../../constants.js" as Constants
import ".."

Container {
    id: root

    property bool hasFriendLikes: true
    property bool hasWereHere: true
    property bool adminView: false
    property bool showFriendLikes: !root.adminView && root.hasFriendLikes

    property alias numberLikes: numberLikesLabel.text
    property alias talkingAboutThis: talkingAboutThisLabel.text
    property alias wereHere: wereHereLabel.text
    property alias friendLikes: friendLikesLabel.text
    
    signal showFriendsLikeList

    attachedObjects: [
        ImagePaintDefinition {
            id: top
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Top_angora.amd"
        },
        ImagePaintDefinition {
            id: bottom
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Grey_Bottom_angora.amd"
        },
        ImagePaintDefinition {
            id: separator
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Separator_Top_angora.png"
        }
    ]

    function addFriend(imageSource) {
        profilePics.addFriend(imageSource);
    }

    Container {
        leftPadding: 20
        rightPadding: 20

        background: top.imagePaint
        horizontalAlignment: HorizontalAlignment.Fill

        topPadding: 30
        Container {
            horizontalAlignment: HorizontalAlignment.Center
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            Container {
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1.0
                }
                Label {
                    id: numberLikesLabel
                    implicitLayoutAnimationsEnabled: false

                    horizontalAlignment: HorizontalAlignment.Center
                    text: "521.4K"

                    textStyle.fontWeight: FontWeight.W500
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 9
                    textStyle.textAlign: TextAlign.Center

                    bottomMargin: 0
                }
                Label {
                    implicitLayoutAnimationsEnabled: false

                    horizontalAlignment: HorizontalAlignment.Center
                    text: qsTrId("likes__likes_string_lowercase_for_pages")
                    multiline: true

                    textStyle.color: Color.LightGray
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 7
                    textStyle.textAlign: TextAlign.Center

                    topMargin: 0
                }
            }

            Container {
                preferredWidth: 2
                verticalAlignment: VerticalAlignment.Fill
                background: separator.imagePaint

                visible: root.adminView
                implicitLayoutAnimationsEnabled: false
            }

            Container {
                visible: root.adminView

                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1.0
                }

                Label {
                    id: talkingAboutThisLabel

                    horizontalAlignment: HorizontalAlignment.Center
                    text: "521.4K"
                    implicitLayoutAnimationsEnabled: false
                    textStyle.fontWeight: FontWeight.W500
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 9
                    textStyle.textAlign: TextAlign.Center

                    bottomMargin: 0
                }
                Label {
                    implicitLayoutAnimationsEnabled: false

                    horizontalAlignment: HorizontalAlignment.Center
                    text: qsTrId("talking_about_this")

                    multiline: true
                    textStyle.color: Color.LightGray
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 7
                    textStyle.textAlign: TextAlign.Center

                    topMargin: 0
                }
            }

            Container {
                preferredWidth: 2
                verticalAlignment: VerticalAlignment.Fill
                background: separator.imagePaint

                visible: root.hasWereHere
            }

            Container {
                visible: root.hasWereHere

                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1.0
                }

                Label {
                    id: wereHereLabel
                    implicitLayoutAnimationsEnabled: false

                    horizontalAlignment: HorizontalAlignment.Center
                    text: "521.4K"
                    textStyle.fontWeight: FontWeight.W500
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 9
                    textStyle.textAlign: TextAlign.Center

                    bottomMargin: 0
                }
                Label {
                    implicitLayoutAnimationsEnabled: false

                    horizontalAlignment: HorizontalAlignment.Center
                    text: qsTrId("were_here")

                    multiline: true
                    textStyle.color: Color.LightGray
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 7
                    textStyle.textAlign: TextAlign.Center

                    topMargin: 0
                }
            }
        }

        Container {
            topMargin: 10

            preferredHeight: 2
            horizontalAlignment: HorizontalAlignment.Fill
            background: separator.imagePaint

            visible: showFriendLikes
            implicitLayoutAnimationsEnabled: false
        }
    }

    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Center
        background: bottom.imagePaint

        topPadding: 15
        leftPadding: 40
        rightPadding: 40
        bottomPadding: showFriendLikes ? 35 : 15

        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }

        Container {
            visible: showFriendLikes

            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }

            Label {
                id: friendLikesLabel
                implicitLayoutAnimationsEnabled: false

                textStyle.color: Color.DarkGray
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 7
            }

            ProfileFriendsPhotos{
                id: profilePics
            }
            
            onTouch: {
                if(event.isUp()) {
	                showFriendsLikeList()
                }
            }
        }

        Container {
            visible: showFriendLikes

            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Center

            ImageView {
                id: navRight
                implicitLayoutAnimationsEnabled: false
                verticalAlignment: VerticalAlignment.Center
                horizontalAlignment: HorizontalAlignment.Center
                imageSource: "asset:///images/timeline/timeline_NavArrowRight.png"
            }
        }
    }

}
