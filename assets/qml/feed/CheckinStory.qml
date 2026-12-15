import bb.cascades 1.0
import "../../constants.js" as Constants

import "../.."
import "../controls"

Container {
    id: checkinStoryContainer

    property bool usesPlace: false
    property alias mapImageSource: mapImageView.imageSource
    
    property alias placeName: placeOverlay.name
    property alias placeCategory: placeOverlay.category
    
    property string checkinPlaceId
    
    signal mapClicked
    signal placeClicked(string placeId)
    
    signal faceClicked(string profileId)
    signal viewAllTagsClicked
    
    minHeight: 220
    maxHeight: 220
    
    function reset() {}
    
    layout: DockLayout {
    }
    
    horizontalAlignment: HorizontalAlignment.Fill
	
	Container {
	    background: Color.LightGray
	    
	    verticalAlignment: VerticalAlignment.Bottom
	    horizontalAlignment: HorizontalAlignment.Fill
	    
	    minHeight: 200
	    maxHeight: 200
	    
	    leftPadding: 1
	    topPadding: 1
	    rightPadding: 1
	    bottomPadding: 1
	    
	    layout: DockLayout {
	    }
	    
	    Container {
	        background: Color.White
	        clipContentToBounds: false
	        
	        verticalAlignment: VerticalAlignment.Center
	        horizontalAlignment: HorizontalAlignment.Fill
	        
	        layout: DockLayout {
	        }
	        
	        ClickableImageView {
	            id: mapImageView
	            objectName: "checkinMapContainer"
	        
	            verticalAlignment: VerticalAlignment.Center
	            horizontalAlignment: HorizontalAlignment.Fill
	            
	            scalingImageMethod: ScalingMethod.AspectFill
	            
	            minHeight: 197
	            maxHeight: 197
	            
	            // clicking on the map is disabled for now
	            isClickable: false
	            
	            onClicked: {
	                checkinStoryContainer.mapClicked();
	            }
	        }
	    }
	}
	
	Container {
	    verticalAlignment: VerticalAlignment.Top
        horizontalAlignment: HorizontalAlignment.Center
        
        PlaceOverlay {
            id: placeOverlay
            visible: checkinStoryContainer.usesPlace
            
            a11yName: qsTrId("checkin_tag_screenreader_name").arg(checkinStoryContainer.placeName).arg(checkinStoryContainer.placeCategory)

            onClicked: {
                checkinStoryContainer.placeClicked(checkinPlaceId);
            }

            onCreationCompleted: {
                compatibilityManager.setFocusable(placeOverlay, true)
            }
        }

        MapFacemashOverlay {
            id: facemashOverlay
            visible: !checkinStoryContainer.usesPlace
            
            onFaceClicked: {
                checkinStoryContainer.faceClicked(profileId);
            }
            
            onViewAllTagsClicked: {
                checkinStoryContainer.viewAllTagsClicked();
            }
        }
    }
}
