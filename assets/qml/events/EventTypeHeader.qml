import bb.cascades 1.0
import "../.."
import "../controls"

Container { id: root
    property alias eventType: headerLabel.text
    property real containerWidth: dd.screenWidth

    attachedObjects: [
        ConstantsManager { id: conMan },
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
        }
    ]

    minHeight:       conMan.source.getPropertyByName("defaultHeaderItemHeight")
    preferredHeight: conMan.source.getPropertyByName("defaultHeaderItemHeight")
    maxHeight:       conMan.source.getPropertyByName("defaultHeaderItemHeight")

    preferredWidth: containerWidth

    background: Color.create("#efefef")

    layout: DockLayout {
    }

    CustomDivider {
        verticalAlignment: VerticalAlignment.Top
        background: Color.create("#878b93")
    }

    Container {
        leftPadding: conMan.source.getPropertyByName("defaultHeaderItemLeftPadding")

        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Fill

        Label { id: headerLabel
            text: "{event type}"

            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: conMan.source.getPropertyByName("defaultHeaderItemFontSizeValue")
            textStyle.fontWeight: FontWeight.W500
            textStyle.color: Color.DarkGray
        }
    }

    CustomDivider {
        verticalAlignment: VerticalAlignment.Bottom
        background: Color.create("#878b93")
    }
}
