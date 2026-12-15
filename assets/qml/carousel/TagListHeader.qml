import bb.cascades 1.0
import "../../constants.js" as Constants
import "../.."

Container { id:root
    minHeight: conMan.source.getPropertyByName("defaultHeaderItemHeight")
    maxHeight: conMan.source.getPropertyByName("defaultHeaderItemHeight")
    background: backgroundHighlightColor

    property variant backgroundHighlightColor: Color.create("#77888888")
    property alias eventType: nameLabel.text

    attachedObjects: ConstantsManager { id: conMan }

    Container {
        leftPadding: conMan.source.getPropertyByName("defaultHeaderItemLeftPadding")
        horizontalAlignment: HorizontalAlignment.Fill

        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }

        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }

        Label { id: nameLabel
            topMargin: 0
            bottomMargin: 0
            textStyle.color: Color.White
            textStyle.fontSize: FontSize.Medium
            textStyle.fontWeight: FontWeight.W500
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Fill
            textStyle.textAlign: TextAlign.Justify

            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
    }
    Container {
        background: Color.create(Constants.PHOTO_TAG_FILTER_LIST_DIVIDER_COLOR)
        minHeight: 1
        maxHeight: 1
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Bottom
    }
}