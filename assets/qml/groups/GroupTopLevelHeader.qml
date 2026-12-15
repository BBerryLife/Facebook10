import bb.cascades 1.0
import "../controls"
import "../.."

Container { id: root
    property alias name: nameLabel.text
    property real containerWidth: dd.screenWidth
    
    layout: DockLayout {}
    
    attachedObjects: [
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
    
    minHeight: 269
    preferredHeight: 269
    maxHeight: 269

    horizontalAlignment: HorizontalAlignment.Fill
    
    minWidth:       containerWidth
    preferredWidth: containerWidth
    maxWidth:       containerWidth
    
    ImageView {
        objectName: "coverImageView"

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        
        scalingMethod: ScalingMethod.AspectFill	        
    }
    
    ImageView {
        imageSource: "asset:///images/carousel/photo_carousel_gradient.png"
        opacity: 0.7

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
    }
    
    Container {
        verticalAlignment: VerticalAlignment.Bottom
        horizontalAlignment: HorizontalAlignment.Left
	    
	    leftPadding: 10
	    bottomPadding: 5
	    
	    Label {
	        id: nameLabel
	     
	        textStyle.color: Color.White
	        textStyle.fontSizeValue: 11
	        textStyle.fontSize: FontSize.PointValue
	        textStyle.fontWeight: FontWeight.W400
	    }
    }
}