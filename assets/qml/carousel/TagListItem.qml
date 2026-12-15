import bb.cascades 1.0
import "../../constants.js" as Constants

Container {
    property alias name: nameLabel.text
    horizontalAlignment: HorizontalAlignment.Fill

    layoutProperties: StackLayoutProperties {
        spaceQuota: 1
    }

    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }

        ImageView { objectName: "profileImageView"; id: imageView
            imageSource: "asset:///images/FBPersonSquare@2x.png";
            minWidth: 80; maxWidth: 80
            minHeight: 80; maxHeight: 80
        }
        Label { id: nameLabel
            textStyle.color: Color.White
            textStyle.fontSize: FontSize.Medium
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Center
            textStyle.fontWeight: FontWeight.W500

            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
        }
    }
    Container {
        background: Color.create(Constants.PHOTO_TAG_FILTER_LIST_DIVIDER_COLOR);
        minHeight: 1
        maxHeight: 1
        horizontalAlignment: HorizontalAlignment.Fill
    }

    property bool clicked: false
    property variant backgroundColor: Color.create(Constants.TRANSPARENT_COLOR)
    property variant backgroundHighlightColor: Color.create(Constants.LIST_CELL_BACKGROUND_HIGHLIGHT)
    onTouch: {
        if (event.isDown()) {
            background = backgroundHighlightColor;
        } else if (event.isUp()) {
            background = backgroundColor;
        } else if (event.isCancel()) {
            background = backgroundColor;
        }
    }
}