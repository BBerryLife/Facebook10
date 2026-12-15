import bb.cascades 1.0
import "../../.."
import "../../controls"
import "../../../constants.js" as Constants

Container {
    id: root

	property alias name: nameLabel.text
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

    minWidth:       containerWidth
    preferredWidth: containerWidth
    maxWidth:       containerWidth

    Container {
	    layout: DockLayout {}

        minHeight:       conMan.source.getPropertyByName("pageCoverPhotoHeight")
        preferredHeight: conMan.source.getPropertyByName("pageCoverPhotoHeight")
        maxHeight:       conMan.source.getPropertyByName("pageCoverPhotoHeight")

        horizontalAlignment: HorizontalAlignment.Fill

        background: Color.create("#4E5665")

        ImageView {
            objectName: "headerImageView"
            imageSource: "asset:///images/events/event_cover_placeholder.png"
	        scalingMethod: ScalingMethod.AspectFill
	        
	        horizontalAlignment: HorizontalAlignment.Fill
	        verticalAlignment: VerticalAlignment.Fill
	
            minHeight:       conMan.source.getPropertyByName("pageCoverPhotoHeight")
            preferredHeight: conMan.source.getPropertyByName("pageCoverPhotoHeight")
            maxHeight:       conMan.source.getPropertyByName("pageCoverPhotoHeight")
        }
	    
	    Container {
	        verticalAlignment: VerticalAlignment.Center
	        horizontalAlignment: HorizontalAlignment.Left
	        
	        leftPadding: 15
	        bottomPadding: 10
	        
            CustomLabel { id: nameLabel
                bottomMargin: 0
                multiline: true
                
                shadowColor: Color.Black
                shadowOffset: 2
                
                overlapTouchPolicy: OverlapTouchPolicy.Allow
                
                textStyle.fontWeight: FontWeight.W500
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 10
                textStyle.color: Color.White
                
                maxLineCount: 2
            }
	    }
    }
}