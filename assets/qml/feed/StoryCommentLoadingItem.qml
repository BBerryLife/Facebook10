import bb.cascades 1.0
import "../../constants.js" as Constants
import "../.."

Container {    
    id: rootContainer
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        ImagePaintDefinition {
            id: back
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Fill_angora.amd"
        },
        ImagePaintDefinition {
            id: separator
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Separator_Top_angora.png"
        }
    ]
    
    function showLoading() {
        loadPreviousComments.showLoading();
    }
    
    function hideLoading() {
        loadPreviousComments.hideLoading();
    }
    
    signal clicked;
    
    horizontalAlignment: HorizontalAlignment.Fill

    minHeight:       conMan.source.getPropertyByName("viewPreviousHeight")
    preferredHeight: conMan.source.getPropertyByName("viewPreviousHeight")
    maxHeight:       conMan.source.getPropertyByName("viewPreviousHeight")

    leftPadding: 20
    rightPadding: 20
    
    background: back.imagePaint

	layout: DockLayout {
    }
        
    Container {
        preferredHeight: 2
        background: separator.imagePaint
        horizontalAlignment: HorizontalAlignment.Fill
    }
        
	Container {
	    horizontalAlignment: HorizontalAlignment.Fill
	    verticalAlignment: VerticalAlignment.Fill
	    
	    leftPadding: 20
	    rightPadding: 20
	    
	    layout: DockLayout {
	    }
	    
	    CommentLoadingItem {
	        id: loadPreviousComments
	    	verticalAlignment: VerticalAlignment.Center    
	
	        onClicked: {
	            rootContainer.clicked();
	        }
	    }
	}
}

