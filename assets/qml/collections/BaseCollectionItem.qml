import bb.cascades 1.0
import "../.."

Container { id: root
    property bool usesSeparator: true
    property bool isLast: false
    
    property int containerWidth: dd.screenWidth

	function setBody(item) {
	    item.objectName = "bodyItem";
	    bodyContainer.removeAll();
	    bodyContainer.add(item);
	} 

	attachedObjects: [
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    root.containerWidth = dd.screenHeight;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    root.containerWidth = dd.screenHeight;
                }
            }
        },
        ImagePaintDefinition {
            id: back
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Fill_angora.amd"
        },
        ImagePaintDefinition {
            id: backLast
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Grey_Bottom_angora.amd"
        },
        ImagePaintDefinition {
            id: separator
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Separator_Top_angora.png"
        }
	]

	minWidth: containerWidth
	preferredWidth: containerWidth
	maxWidth: containerWidth

	background: isLast ? backLast.imagePaint : back.imagePaint
	horizontalAlignment: HorizontalAlignment.Fill
	
	leftPadding: 20
	rightPadding: 20

	Container {
	    id: bodyContainer
	    horizontalAlignment: HorizontalAlignment.Fill
		bottomPadding: root.isLast ? 20 : 0
	}
	
    Container {
        visible: !root.isLast && root.usesSeparator
        
        minHeight: 2
        preferredHeight: 2
        maxHeight: 2
        
        background: separator.imagePaint
        horizontalAlignment: HorizontalAlignment.Fill
    }
}

