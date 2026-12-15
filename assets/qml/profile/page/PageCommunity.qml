import bb.cascades 1.0
import "../../../constants.js" as Constants
import "../../controls"
import "../../.."
import ".."

CustomContainer { id: root
    property int infoTitleWidth: 200
    property real containerWidth: dd.screenWidth
    property real containerHeight: dd.screenHeight
    property alias name: nameLabel.text
    property alias category: categoryLabel.text
    property alias engagementInfo: statsLabel.text
    property bool doesUserLike: false
    
    signal actionButtonClicked(int index)
    
    function addInfo(category, details) {
        var component1 = detailsComponent.createObject(root);
        component1.title = category;
        for (var i = 0; i < details.length; i ++) {
            var item = details[i];
            var detailsContainer = detailedDescriptionComponent.createObject(component1);
            detailsContainer.descriptionTitle = item[0] + ":";
            detailsContainer.description = item[1];
            component1.add(detailsContainer);
        }
        root.add(component1);
    }
    
    minWidth: containerWidth
    preferredWidth: containerWidth
    maxWidth: containerWidth

    minHeight: containerHeight - 110
    preferredHeight: containerHeight - 110
    maxHeight: containerHeight - 110
    
    horizontalAlignment: HorizontalAlignment.Fill
    background: Color.White
    
    Container {
        topPadding: 10
        leftPadding: 10
        bottomPadding: 10
        rightPadding: 10
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        ProfilePicture {
            rightMargin: 10
            profilePictureAvailable: false
        }
        
        Container {
            topPadding: 10
            Label {
                id: nameLabel
                multiline: true
                bottomMargin: 10
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 10
                textStyle.fontWeight: FontWeight.W500
            }
            Label {
                id: categoryLabel
                multiline: true
                bottomMargin: 0
                topMargin: 0

                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 6
                textStyle.color: Color.create(Constants.PROFILE_HEADER_FONT_COLOR);

                visible: text.length > 0
            }
            Label {
                id: statsLabel
                topMargin: 0
                multiline: true

                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 6
                textStyle.color: Color.create(Constants.PROFILE_HEADER_FONT_COLOR);
                
                visible: text.length > 0
            }
            ProfileButtonBar {
                button1Name: root.doesUserLike ? qsTrId("liked") : qsTrId("like__like_string_to_be_used_in_a_place_page_like_button")
                button1ImageSource: root.doesUserLike ? "asset:///images/checkmark_profile.png" : "asset:///images/pages/page_like.png"
                
                button2Visible: false

                leftPadding: 25
                rightPadding: 25

                topMargin: 15
                bottomMargin: 10
                
                onButton1Clicked: {
                    root.actionButtonClicked(0);
                }
            }
        }
    }
    attachedObjects: [
        DisplayDimensions { id: dd },
        ComponentDefinition {
            id: detailsComponent
            content: Container {
                id: body
                property alias title: titleLabel.text
                horizontalAlignment: HorizontalAlignment.Fill
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    background: Color.DarkGray
                    topPadding: 2
                    bottomPadding: 2
                    bottomMargin: 10
                    Container {
                        leftPadding: 10
                        rightPadding: 10
                        horizontalAlignment: HorizontalAlignment.Fill
                        background: Color.LightGray
                        Label {
                            id: titleLabel
                        }
                    }
                }
            }
        },
        ComponentDefinition {
            id: detailedDescriptionComponent
            content: Container {
                property alias descriptionTitle: descriptionTitleLabel.text
                property alias description: descriptionLabel.text
                leftPadding: 15
                rightPadding: 15
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                Label {
                    id: descriptionTitleLabel
                    minWidth: root.infoTitleWidth
                    maxWidth: root.infoTitleWidth
                }
                Label {
                    id: descriptionLabel
                    multiline: true
                }
            }
        },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                    root.containerHeight = dd.screenHeight;
                    root.infoTitleWidth = 200;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                    root.containerHeight = dd.screenWidth;
                    root.infoTitleWidth = 400;

                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                    root.containerHeight = dd.screenHeight;
                    root.infoTitleWidth = 200;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                    root.containerHeight = dd.screenWidth;
                    root.infoTitleWidth = 400;
                }
            }
        }
    ]
//    onCreationCompleted: {
//        addInfo("Basic Info", [
//                [
//                    "About",
//                    "This is the about for what?"
//                ],
//                [
//                    "Description",
//                    "Some very long description. Some very long description. Some very long description. Some very long description. Some very long description. Some very long description. Some very long description. Some very long description. Some very long description. Some very long description. "
//                ]
//            ]);
//    }
}
