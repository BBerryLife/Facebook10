import bb.cascades 1.0
import "../../constants.js" as Constants
import "../controls"
import "../.."

CustomContainer { id: root
    property alias name: nameLabel.text
    property alias selected: checkmark.visible
    property bool showDividers: true
    
    a11yName: nameLabel.text
    a11yConsumeEvent: false

    attachedObjects: ConstantsManager { id: conMan }

    horizontalAlignment: HorizontalAlignment.Fill

    topMargin: 0
    bottomMargin: 0

	onCreationCompleted: {
	    if (root.accessibility !== undefined) {
            root.a11yLoader.disableA11y(nameContainer);
	    }
	}

    CustomDivider {
        visible: root.showDividers
    }

    Container { id: nameContainer
        horizontalAlignment: HorizontalAlignment.Fill
        background: root.isClicked ? Color.create(Constants.LIST_CELL_BACKGROUND_HIGHLIGHT) : Color.White

        topMargin: 0
        bottomMargin: 0
        rightPadding: 20

        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }

        ImageView{ objectName: "profileImageView"
            imageSource: "asset:///images/personHuge.png"
            preferredHeight: conMan.source.getPropertyByName("defaultFriendItemImageSize")
            preferredWidth:  conMan.source.getPropertyByName("defaultFriendItemImageSize")
            rightMargin: conMan.source.getPropertyByName("defaultFriendItemImageRightMargin")
        }
        Label { id: nameLabel
            verticalAlignment: VerticalAlignment.Center
            leftMargin: 0
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            text: "<html><span style=\"font-weight:500;\">First Middle</span> Last</html>"
            textStyle.color: root.isClicked ? Color.White : Color.create(Constants.DARK_DESCRIPTION_TEXT_COLOR)
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: conMan.source.getPropertyByName("defaultFriendItemFontSizeValue")
        }

        ImageView { id: checkmark
            verticalAlignment: VerticalAlignment.Center
            preferredWidth: conMan.source.getPropertyByName("defaultCheckmarkSize")
            preferredHeight: conMan.source.getPropertyByName("defaultCheckmarkSize")
            
            imageSource: "asset:///images/checkmark.png"
        }
    }
    CustomDivider {
        visible: root.showDividers
    }
}
