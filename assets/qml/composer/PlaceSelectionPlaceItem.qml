import bb.cascades 1.0
import "../../constants.js" as Constants
import "../.."
import "../controls"

CustomContainer {
    id: root
    
    property alias name: nameLabel.text
    property alias info: infoLabel.text
    
    background: isClicked ? Color.create(Constants.LIST_CELL_BACKGROUND_HIGHLIGHT) : Color.Transparent
    horizontalAlignment: HorizontalAlignment.Fill

    attachedObjects: ConstantsManager { id: conMan }
    
	layout: StackLayout {
	    orientation: LayoutOrientation.LeftToRight
	}
	Container {
	    layoutProperties: StackLayoutProperties {
	        spaceQuota: 1
	    }
	    Container {
	        id: placeItem
	        
			layout: StackLayout {
			    orientation: LayoutOrientation.LeftToRight
			}
			
            minHeight: conMan.source.getPropertyByName("nearbyPlaceCellHeight")
            preferredHeight: conMan.source.getPropertyByName("nearbyPlaceCellHeight")
            maxHeight: conMan.source.getPropertyByName("nearbyPlaceCellHeight")
	
	        ImageView {
		        objectName: "placeImageView"
		        imageSource: "asset:///images/coverPhotoBackground.png"
		        
		        scalingMethod: ScalingMethod.AspectFill
		        
                minWidth: conMan.source.getPropertyByName("nearbyPlaceCellHeight")
                preferredWidth: conMan.source.getPropertyByName("nearbyPlaceCellHeight")
                maxWidth: conMan.source.getPropertyByName("nearbyPlaceCellHeight")
		        
		        verticalAlignment: VerticalAlignment.Fill
		        
		        rightMargin: 0
		    }
		    
		    Container {
			    layout: DockLayout {
		        }
		        
			    verticalAlignment: VerticalAlignment.Fill
			    leftMargin: 0
		
			    Container {
			        verticalAlignment: VerticalAlignment.Center
			        leftPadding: 15
			        
			        Label {
			            id: nameLabel
			            bottomMargin: 0
			            
			            text: "Jack Astor's John Street"
			            textStyle.color: root.isClicked ? Color.White : Color.Black;
			            textStyle.fontWeight: FontWeight.W500
			            textStyle.fontSize: FontSize.PointValue
			            textStyle.fontSizeValue: 9
			        }
			        
			        Label {
			            id: infoLabel
			            topMargin: 0
			            
			            text: "Restaurant \u2022 12,020 were here"
			            textStyle.color: root.isClicked ? Color.White : Color.DarkGray;
			            textStyle.fontWeight: FontWeight.W400
			            textStyle.fontSize: FontSize.PointValue
			            textStyle.fontSizeValue: 6
			        }
			    }
		    }
	    }
	
	    Container {
	        id: bottomDivider
	
	        preferredHeight: 1
	        minHeight: 1
	        maxHeight: 1
	
	        horizontalAlignment: HorizontalAlignment.Fill
	        background: Color.create(Constants.LIST_DIVIDER_COLOR)
	    }
	}
}
