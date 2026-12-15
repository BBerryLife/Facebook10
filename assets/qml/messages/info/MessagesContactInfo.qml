import bb.cascades 1.0
import bb.system 1.0
import "../../collections"
import "../../controls"
import "../../publisher"
import "../../feed"
import "../../profile"
import "../../.."
import "../../../constants.js" as Constants

Container { id: root
    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                changedOrientation();
            }
            onOrientationAboutToChange: {
                changedOrientation();
            }
            onOrientationChanged: {
                changedOrientation();
            }
            
            function changedOrientation() {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
        },
        SystemDialog {
            id: leaveConfirmationDialog
            dismissAutomatically: true
            title: qsTrId("leave_conversation__confirmation_dialog_title_for_leaving_a_thread")
            body: qsTrId("are_you_sure_you_want_to_leave_this_conversation_you_will_no_longer_receive_new_messages__confirmation_dialog_message_for_leaving_a_thread")
            confirmButton.label: qsTrId("leave__button_title_for_leaving_a_thread")
            cancelButton.label: qsTrId("cancel")
            
            onFinished: {
                if (value == SystemUiResult.ConfirmButtonSelection) {
                    root.leaveConversationClicked();
                }
            }
        }
    ]
    
    property int numMembers: 0
    
    function addUserList(list) {
        userList.removeAll();
        userList.add(list);
    }
    
    property real containerWidth: dd.screenWidth
    
    property alias name: profileImages.name
    property alias activity: profileImages.description
    
    property bool isGroupConvo: true
    
    //    onCreationCompleted :{
    //     	name = "Jason Chong"
    //     	activity= "48m ago"
    //    }
    
    signal profilePictureClicked()
    signal messageClicked()
    signal addPeopleClicked()
    signal leaveConversationClicked()
    
    signal groupMemberClicked(string id)
    
    background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
    verticalAlignment: VerticalAlignment.Fill
    
    ScrollView {
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        
        Container {
            Container { id: coverAndProfileImagesContainer
                horizontalAlignment: HorizontalAlignment.Fill
                maxHeight: conMan.source.getPropertyByName("threadInfoBannerHeight")

                implicitLayoutAnimationsEnabled: false
                
                layout: DockLayout {}
                
                overlapTouchPolicy: OverlapTouchPolicy.Allow
                
                ClickableImageView { id: coverImage; objectName: "coverImage"
                    verticalAlignment: VerticalAlignment.Fill
                    horizontalAlignment: HorizontalAlignment.Fill
                    
                    imageSource: "asset:///images/coverPhotoBackground.png"
                    scalingImageMethod: ScalingMethod.AspectFill
                    
                    overlapTouchPolicy: OverlapTouchPolicy.Allow
                    
                    // we adjust the cover photo to match its Y-offset, but don't want to animate that translation
                    attachedObjects: [
                        ImplicitAnimationController {
                            propertyName: "translationY"
                            enabled: false
                        }
                    ]
                    
                    onClicked: {
                        root.profilePictureClicked();
                    }
                }
                
                ProfileImages { id: profileImages
                    verticalAlignment: VerticalAlignment.Fill
                    horizontalAlignment: HorizontalAlignment.Fill
                    
                    overlapTouchPolicy: OverlapTouchPolicy.Allow
                    
                    profileImageSource: "asset:///images/coverPhotoBackground.png"
                    coverPhotoAvailable: !isGroupConvo
                    
                    onProfilePictureClicked: {
                        root.profilePictureClicked();
                    }
                    
                    onCoverClicked: {
                        root.profilePictureClicked();
                    }
                    
                    onIsClickedChanged: {
                        coverImage.isClicked = isClicked;
                    }
                }
            }
            
            Container {
                verticalAlignment: VerticalAlignment.Top
                horizontalAlignment: HorizontalAlignment.Fill
                background: imagePaint.imagePaint
                preferredHeight: 6
                attachedObjects: [
                    ImagePaintDefinition {
                        id: imagePaint
                        imageSource: "asset:///images/publisher/shadow.png"
                        repeatPattern: RepeatPattern.X
                    }
                ]
            }
            
            Container {
                topPadding: conMan.source.getPropertyByName("defaultMediumPadding")
                leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
                rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
                bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                
                MessagesButtonBar {
                    button1Name: qsTrId("message")
                    button1ImageSource: "asset:///images/pages/page-action-icon-message.png"
                    
                    button2Name: isGroupConvo ? qsTrId("add_people") : ""
                    button2ImageSource: isGroupConvo ? "asset:///images/messages/add_people_button.png" : ""
                    
                    onButton1Clicked: {
                        root.messageClicked();
                    }
                    
                    onButton2Clicked: {
                        root.addPeopleClicked();
                    }
                }
            }
            
            TopBottomBox {
                visible: isGroupConvo
                horizontalAlignment: HorizontalAlignment.Fill
                
                top: Container { id: groupMembersCountContainer
                    leftPadding:   conMan.source.getPropertyByName("defaultMediumPadding")
                    rightPadding:  conMan.source.getPropertyByName("defaultMediumPadding")
                    topPadding:    conMan.source.getPropertyByName("defaultLargePadding");
                    bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
                    
                    Label {
                        text: qsTrId("group_members") + " \xB7 " + numMembers
                        
                        textStyle {
                            fontSize: FontSize.PointValue
                            fontSizeValue: 7
                            fontWeight: FontWeight.W500
                            color: Color.create("#566073")
                        }
                    }	        
                }
                bottom: Container {
                    id: userList
                    
                    preferredHeight: numMembers * (conMan.source.getPropertyByName("defaultFriendItemImageSize") + 2)
                    leftPadding: 4
                    rightPadding: 4
                }
            }
            
            Container { id: leaveButtonContainer
                topPadding:    conMan.source.getPropertyByName("defaultMediumPadding")
                leftPadding:   conMan.source.getPropertyByName("defaultMediumPadding")
                rightPadding:  conMan.source.getPropertyByName("defaultMediumPadding")
                bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")

                MessagesButtonBar {
                    visible: isGroupConvo
                    button1Name: qsTrId("leave_conversation")
                    onButton1Clicked: {
                        leaveConfirmationDialog.show();
                    }
                }
            }
        }
    }
}
