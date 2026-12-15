import bb.cascades 1.0
import "qml/controls"
import "qml/profile"

Container {
    id: dialogContainer
    
    property bool friendshipContainerVisible: true
    property bool groupContainerVisible: true
    
    property alias title: titleLabel.text
    
    property alias topButtonText: topButton.title
    property alias bottomButtonText: bottomButton.title
    
    signal containerTouched()
    
    signal doneClicked
    signal topButtonClicked
    signal bottomButtonClicked
    
    function addFriendBody() {
        title = qsTrId("friend_lists");
        secondaryContainer.add(friendBodyComponent.createObject(dialogScrollView));
    }

    horizontalAlignment: HorizontalAlignment.Center
    verticalAlignment: VerticalAlignment.Center
    
    topPadding: 25
    bottomPadding: 25
    background: back.imagePaint
    
    attachedObjects: [
        ImagePaintDefinition {
            id: back
            repeatPattern: RepeatPattern.Fill
            imageSource: "asset:///images/friendBubbleBG.amd"
        },
        ComponentDefinition {
            id: friendBodyComponent
            content: FriendBody {
                id: friendBody
                objectName: "friendBody"
                friendshipContainerVisible: dialogContainer.friendshipContainerVisible
                groupContainerVisible: dialogContainer.groupContainerVisible
                onHeightChanged: {
                    secondaryContainer.height = height;
                }
            }
        }
    ]
    onTouch: {
        containerTouched();
    }
    Container {
        id: headerContainer
        horizontalAlignment: HorizontalAlignment.Fill
        
        leftPadding: 25
        rightPadding: 25
        
        minHeight: 100
        
        layout: DockLayout {
        }
        
        Label {
            id: titleLabel
            textStyle.fontWeight: FontWeight.W500
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 8
            textStyle.color: Color.Black
            horizontalAlignment: HorizontalAlignment.Center
            verticalAlignment: VerticalAlignment.Center
        }
        
        ProfileButton {
            horizontalAlignment: HorizontalAlignment.Right
            verticalAlignment: VerticalAlignment.Center

            title: qsTrId("done__title_for_generic_done_button_that_dismisses_a_view_this_needs_to_be_a_short_string_to_avoid_truncation")
            textColor: Color.Black

            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 6

            textOffsetY: -2
            marginRight: 10
            paddingLeft: 20
            paddingRight: 20

            paddingBottom: 10
            paddingTop: 10
            
            onClicked: {
                dialogContainer.doneClicked();
            }
        }
    }
    ScrollView {
        id: dialogScrollView
        maxHeight: 1000
        topPadding: 10
        bottomPadding: 10
        preferredHeight: secondaryContainer.height + 20
        scrollViewProperties {
            scrollMode: ScrollMode.Vertical
        }
        Container {
            property int height: 0
            id: secondaryContainer
            
            layout: StackLayout {
            }
            background: Color.Transparent
            preferredWidth: 768 - 100
            leftPadding: 30
            rightPadding: 30
            
            attachedObjects: [
                LayoutUpdateHandler {
                    onLayoutFrameChanged: {
                        if (layoutFrame.height >= dialogScrollView.maxHeight) {
                            dialogScrollView.scrollViewProperties.scrollMode = ScrollMode.Vertical;
                        } else {
                            dialogScrollView.scrollViewProperties.scrollMode = ScrollMode.None;
                        }
                    }
                }
            ]
        }
    }
    Container {
        id: buttonContainer
        horizontalAlignment: HorizontalAlignment.Fill

        topMargin: 20
        bottomMargin: 20

        bottomPadding: 15
        leftPadding: 25
        rightPadding: 25
        
        minHeight: 85
        maxHeight: 170
        
        ProfileButton {
            id: topButton

            textOffsetY: -2
            marginRight: 10
            paddingLeft: 20
            paddingRight: 20

            paddingBottom: 10
            paddingTop: 10

            visible: title.length > 0

            onClicked: {
                dialogContainer.topButtonClicked();
            }
        }

        ProfileButton {
            id: bottomButton

            textOffsetY: -2
            marginRight: 10
            paddingLeft: 20
            paddingRight: 20

            paddingBottom: 10
            paddingTop: 10

            onClicked: {
                dialogContainer.bottomButtonClicked();
            }
        }
    }
}
