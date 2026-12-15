import bb.cascades 1.0
import "../.."
import "../controls"

Container { id: root
	property bool atTop: true
	property alias segmentedImageSource: background.imageSource

	property real containerWidth: dd.screenWidth

	function setView(view) {
	    for (var i = 0; i < content.count(); i++) {
	        content.at(i).visible = false;
	    }
	    
	    if (content.indexOf(view) == -1) {
		    content.add(view);
	    } else {
	        view.visible = true;
	    }
	}
	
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
	
	layout: StackLayout {
		orientation: root.atTop ? LayoutOrientation.TopToBottom : LayoutOrientation.BottomToTop
	}

	verticalAlignment: VerticalAlignment.Fill
	
	minWidth:       containerWidth
    preferredWidth: containerWidth
    maxWidth:       containerWidth

    Container {
        horizontalAlignment: HorizontalAlignment.Fill

        attachedObjects: [
            ImagePaintDefinition {
                id: background
                imageSource: "asset:///images/publisher/publisherBar_Button_Background_Normal@2x.png"
                repeatPattern: RepeatPattern.X
            }
        ]

		background: background.imagePaint
		
		topPadding: 10
		bottomPadding: 10

        layout: DockLayout {
	    }
	    
	    SegmentedControl {
	        id: segmented
	        objectName: "segmented"
	        verticalAlignment: VerticalAlignment.Center
	    }
    }	
    
    CustomDivider {
    }
    
    Container {
        id: content
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
    }
}
