import bb.cascades 1.0
import "qml/controls"

Container {
    signal containerTouched()
    signal closeDialog()
    property alias friendshipContainerVisible: friendshipContainer.visible
    property alias groupContainerVisible: groupContainer.visible
    id: scrollViewAndHeaderContainer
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
            objectName: "dialogTitle"
            text: qsTrId("friend_lists")
            textStyle.fontWeight: FontWeight.W500
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 8
            textStyle.color: Color.Black
            horizontalAlignment: HorizontalAlignment.Center
            verticalAlignment: VerticalAlignment.Center
        }
        
//        CustomButton {
//            title: qsTr("Done")
//            textColor: Color.Black
//            bgNormal: "asset:///images/composer/button.amd"
//            bgPressed: "asset:///images/composer/button_pressed.amd"
//            horizontalAlignment: HorizontalAlignment.Right
//            verticalAlignment: VerticalAlignment.Center
//            maxWidth: 125
//            onClicked: {
//                closeDialog();
//            }
//        }

        CustomButton {
            title: qsTrId("done__title_for_generic_done_button_that_dismisses_a_view_this_needs_to_be_a_short_string_to_avoid_truncation")
            textColor: Color.Black
            bgNormal: "asset:///images/composer/button.amd"
            bgPressed: "asset:///images/composer/button_pressed.amd"
            horizontalAlignment: HorizontalAlignment.Right
            verticalAlignment: VerticalAlignment.Center

            textOffsetY: -2

            marginRight: 10
            paddingLeft: 20
            paddingRight: 20

            paddingBottom: 10
            paddingTop: 10

            onClicked: {
                closeDialog();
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
            
            Container {
                property int height: 0
                background: Color.Gray
                topMargin: 15
                bottomMargin: 15
                topPadding: 2
                bottomPadding: 2
                leftPadding: 2
                rightPadding: 2
                id: friendshipContainer
                objectName: "friendshipContainer"
                horizontalAlignment: HorizontalAlignment.Fill
                attachedObjects: [
                    LayoutUpdateHandler {
                        onLayoutFrameChanged: {
                            friendshipContainer.height = layoutFrame.height;
                            secondaryContainer.height = friendshipContainer.height + groupContainer.height;
                        }
                    }
                ]
            }
            Container {
                property int height: 0
                background: Color.Gray
                topMargin: 15
                bottomMargin: 15
                topPadding: 2
                bottomPadding: 2
                leftPadding: 2
                rightPadding: 2
                id: groupContainer
                objectName: "groupContainer"
                horizontalAlignment: HorizontalAlignment.Fill
                attachedObjects: [
                    LayoutUpdateHandler {
                        onLayoutFrameChanged: {
                            groupContainer.height = layoutFrame.height
                            secondaryContainer.height = friendshipContainer.height + groupContainer.height;
                        }
                    }
                ]
            }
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
        bottomPadding: 15
        topMargin: 20
        bottomMargin: 20
        id: buttonContainer
        objectName: "buttonContainer"
        horizontalAlignment: HorizontalAlignment.Fill
        leftPadding: 25
        rightPadding: 25
    }
}
