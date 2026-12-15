import bb.cascades 1.0
import "../../.."
import "../../controls"
import "../../publisher"
import "../../../constants.js" as Constants

Container { id: root
    attachedObjects: [
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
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
        ImagePaintDefinition {
            id: back
            imageSource: "asset:///images/feed/newsfeed_Background_Outer_angora.amd"
        },
        ImagePaintDefinition {
            id: separator
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Separator_Top_angora.png"
        }
    ]

    property real containerWidth: dd.screenWidth

    property alias name: groupNameLabel.text
    property alias privacy: groupPrivacyLabel.text
    property alias showIcon: iconImageView.visible

    property alias showDescription: groupDescriptionLabel.visible
    property alias groupDescription: groupDescriptionLabel.text

    property alias actionable: groupInfoContainer.isClickable
    property bool headerClickable: true

    signal clicked

    signal statusClicked
    signal photoClicked

    background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
    horizontalAlignment: HorizontalAlignment.Fill

    minWidth:       containerWidth
    preferredWidth: containerWidth
    maxWidth:       containerWidth

    topPadding: 10
    bottomPadding: 10

    CustomContainer {
        id: groupInfoContainer

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill

        background: back.imagePaint

        CustomContainer {
            onClicked: {
                if (headerClickable)
                    root.clicked();
            }

            leftPadding: 20
            rightPadding: 20
            topPadding: 30
            bottomPadding: 20

            horizontalAlignment: HorizontalAlignment.Fill

            Container {
                leftPadding: 25
                rightPadding: 20
                bottomPadding: 20

                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }

                ImageView {
                    id: iconImageView
                    objectName: "iconImageView"
                    imageSource: "asset:///images/groupsButton.png"

                    minHeight: 75
                    preferredHeight: 75
                    maxHeight: 75

                    minWidth: 75
                    preferredWidth: 75
                    maxWidth: 75

                    rightMargin: 20
                    verticalAlignment: VerticalAlignment.Center
                    translationY: 5
                }

                Container {
                    verticalAlignment: VerticalAlignment.Center

                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1.0
                    }

                    Label {
                        id: groupNameLabel
                        bottomMargin: 0
                        multiline: true

                        textStyle {
                            fontWeight: FontWeight.W500
                            fontSize: FontSize.PointValue
                            fontSizeValue: Constants.GROUP_NAME_FONT_SIZE
                            color: Color.create(Constants.DARK_DESCRIPTION_TEXT_COLOR)
                        }
                    }

                    Label {
                        id: groupPrivacyLabel
                        topMargin: 0

                        textStyle {
                            fontWeight: FontWeight.W400
                            fontSize: FontSize.PointValue
                            fontSizeValue: Constants.GROUP_PRIVACY_FONT_SIZE
                            color: Color.create(Constants.GROUP_PRIVACY_FONT_COLOR)
                        }
                    }
                }

                ImageView {
                    imageSource: "asset:///images/timeline/timeline_NavArrowRight.png"
                    verticalAlignment: VerticalAlignment.Center
                    translationY: 5
                    visible: headerClickable
                }
            }

            Container {
                preferredHeight: 2
                background: separator.imagePaint
                horizontalAlignment: HorizontalAlignment.Fill
                visible: groupDescriptionLabel.visible && groupDescriptionLabel.text.length > 0
            }

            Container {
                background: Color.White
                horizontalAlignment: HorizontalAlignment.Fill

                leftPadding: 10
                topPadding: 10
                rightPadding: 10
                bottomPadding: 10

                visible: groupDescriptionLabel.visible && groupDescriptionLabel.text.length > 0

                Label {
                    id: groupDescriptionLabel
                    multiline: true

                    textStyle {
                        fontWeight: FontWeight.W400
                        fontSize: FontSize.PointValue
                        fontSizeValue: Constants.GROUP_PRIVACY_FONT_SIZE
                    }
                }
            }
        }
    }

    ProfilePublisherBar {
        id: publisherBar
        horizontalAlignment: HorizontalAlignment.Center

        visible: groupInfoContainer.isClickable

        topMargin: 10
        leftPadding: 11
        rightPadding: 11

        statusText: qsTrId("post")
        photoText: qsTrId("photo__button_label_for_photo_in_publisher")

        onStatusClicked: {
            root.statusClicked();
        }

        onPhotoClicked: {
            root.photoClicked();
        }
    }
}
