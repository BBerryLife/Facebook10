import bb.cascades 1.0
import "../.."
import "../controls"

Container { id: root
    property alias checkinHeaderText: checkinHeader.text
    property real containerWidth: dd.screenWidth
    
    attachedObjects: [
        DisplayDimensions { id: dd },
        ConstantsManager { id: conMan },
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

    horizontalAlignment: HorizontalAlignment.Fill
    background: Color.create("#e0e3ea")

	layout: DockLayout {
	}

    CustomDivider {
    	verticalAlignment: VerticalAlignment.Top
        background: Color.create("#878b93")
    }

    Container {
        leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")

        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Fill

        Label {
            id: checkinHeader
            text: "{checkin type}"

            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 8
            textStyle.fontWeight: FontWeight.W500
            textStyle.color: Color.create("#878b93")
        }
    }

    CustomDivider {
    	verticalAlignment: VerticalAlignment.Bottom
    	background: Color.create("#878b93")
    }
}
