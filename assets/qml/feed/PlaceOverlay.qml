import bb.cascades 1.0
import "../controls"

CustomContainer {
    id: placeOverlay
    
    property alias name: placeInfo.name
    property alias category: placeInfo.category
    
    clipContentToBounds: false
    maxWidth: 588

    onCreationCompleted: {
        if (placeOverlay.accessibility !== undefined) {
            a11yLoader.disableA11y(placeInfoContainer);
            a11yLoader.disableA11y(pinImgContainer);
        }
    }

    Container {
        id: placeInfoContainer
	    background: back.imagePaint
	
	    layout: DockLayout {
	    }
	
	    minHeight: 120
	    maxHeight: 120
	
	    horizontalAlignment: HorizontalAlignment.Center
	
	    bottomMargin: 0
	
	    attachedObjects: [
	        ImagePaintDefinition {
	            id: back
	            repeatPattern: RepeatPattern.Fill
	            imageSource: "asset:///images/feed/newsfeedMapTooltipLg.amd"
	        }
	    ]
	    
	    PlaceInformation {
	        id: placeInfo
	        
	        horizontalAlignment: HorizontalAlignment.Center
	        verticalAlignment: VerticalAlignment.Center
	
	        topPadding: 15
	        bottomPadding: 15
	        leftPadding: 20
	        rightPadding: 20
	          
	        translationY: -3
	    }
	}

    Container {
        id: pinImgContainer
        horizontalAlignment: HorizontalAlignment.Center
        translationY: -9
        clipContentToBounds: false

        layout: DockLayout {
        }

	    ImageView {
	        translationY: 10
	        imageSource: "asset:///images/feed/newsfeedMapDot.png"
	        horizontalAlignment: HorizontalAlignment.Center
	    }
	
	    ImageView {
	        topMargin: 0
	        
	        imageSource: "asset:///images/feed/newsfeedMapTooltip@2x.png"
	
	        horizontalAlignment: HorizontalAlignment.Center
	        verticalAlignment: VerticalAlignment.Bottom
	    }
    }
}