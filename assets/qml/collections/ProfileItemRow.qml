import bb.cascades 1.0
import "../controls"
import "../.."

Container { id: root
    property real imageSize: conMan.source.getPropertyByName("profileItemCellSizePortrait")

    property string id1: ""
    property alias name1: name1Label.text

    property string id2: ""
    property alias name2: name2Label.text

    property string id3: ""
    property alias name3: name3Label.text

	property variant textStyleDefinition: nameStyle

    signal profileClicked(string id)

    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }

    attachedObjects: [
        ConstantsManager { id: conMan },
        TextStyleDefinition {
            id: nameStyle
            fontSize: FontSize.PointValue
            fontSizeValue: 6.0
            color: Color.Black
            fontWeight: FontWeight.W500
        },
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
                    imageSize = conMan.source.getPropertyByName("profileItemCellSizePortrait");
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    imageSize = conMan.source.getPropertyByName("profileItemCellSizeLandscape");
                }
            }
        }
    ]

    leftPadding: 20
    rightPadding: 20

    topPadding: 20

    CustomContainer {
        id: item1Container
        visible: name1Label.text.length > 0
        
        onClicked: {
            root.profileClicked(id1);
        }

        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }

        ProfileItem {
            imageObjectName: "imageView1"
            bottomMargin: 0
            size: imageSize
            horizontalAlignment: HorizontalAlignment.Center
        }

        Label {
            id: name1Label
            textStyle.base: root.textStyleDefinition.style

            topMargin: 5
            horizontalAlignment: HorizontalAlignment.Center
            multiline: true
            autoSize.maxLineCount: 2
        }
    }

    CustomContainer {
        id: item2Container
        visible: name2Label.text.length > 0

        onClicked: {
            root.profileClicked(id2);
        }

        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }

        ProfileItem {
            imageObjectName: "imageView2"
            bottomMargin: 0
            size: imageSize
            horizontalAlignment: HorizontalAlignment.Center
        }

        Label {
            id: name2Label
            textStyle.base: root.textStyleDefinition.style

            topMargin: 5
            horizontalAlignment: HorizontalAlignment.Center
            multiline: true
            autoSize.maxLineCount: 2
        }
    }

    CustomContainer {
        id: item3Container
        visible: name3Label.text.length > 0

        onClicked: {
            root.profileClicked(id3);
        }

        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }

        ProfileItem {
            imageObjectName: "imageView3"
            bottomMargin: 0
            size: imageSize
            horizontalAlignment: HorizontalAlignment.Center
        }

        Label {
            id: name3Label
            textStyle.base: root.textStyleDefinition.style

            topMargin: 5
            horizontalAlignment: HorizontalAlignment.Center
            multiline: true
            autoSize.maxLineCount: 2
        }
    }

    Container {
        id: item2Placeholder
        visible: ! item2Container.visible

        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
    }

    Container {
        id: item3Placeholder
        visible: ! item3Container.visible

        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
    }
}
