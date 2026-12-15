import bb.cascades 1.0
import "../controls"
import "../../constants.js" as Constants

Container {
    id: mapFacemashOverlay
    clipContentToBounds: false
    
    signal faceClicked(string profileId)
    signal viewAllTagsClicked()
    
    Container {
        background: back.imagePaint
        horizontalAlignment: HorizontalAlignment.Center

        maxHeight: 170
        minHeight: 170
        
	    leftPadding: 15
	    rightPadding: 15
    
        layout: DockLayout {
        }
    
        attachedObjects: [
            ImagePaintDefinition {
                id: back
                repeatPattern: RepeatPattern.Fill
                imageSource: "asset:///images/feed/newsfeedMapTooltipLg.amd"
            }
        ]

        Container {
	        background: Color.White
	        horizontalAlignment: HorizontalAlignment.Center
	        verticalAlignment: VerticalAlignment.Center   
	
	        translationY: -3
	
	        layout: StackLayout {
	            orientation: LayoutOrientation.LeftToRight
	        }
	        
	        Container {
	            layout: StackLayout {
	                orientation: LayoutOrientation.LeftToRight
	            }
	
	            FacemashFace {
	                objectName: "mapFace1"
	                rightMargin: 10
	                
	                onFaceClicked: {
	                    mapFacemashOverlay.faceClicked(profileId);
	                }
	            }
	            
	            FacemashFace {
	                objectName: "mapFace2"
	                visible: false
	                rightMargin: 10
	                
	                onFaceClicked: {
	                    mapFacemashOverlay.faceClicked(profileId);
	                }
	            }
	            
	            FacemashFace {
	                objectName: "mapFace3"
	                visible: false
	                rightMargin: 10
	                
	                onFaceClicked: {
	                    mapFacemashOverlay.faceClicked(profileId);
	                }
	            }
	            
	            FacemashFace {
	                objectName: "mapFace4"
	                visible: false
	                leftMargin: 10
	                
	                onFaceClicked: {
	                    mapFacemashOverlay.faceClicked(profileId);
	                }
	            }
		        
		        Container {
		            objectName: "mapFacemashOverflowContainer"

                    property alias a11yName: selectedContainer.a11yName

		            layout: DockLayout {
		            }
		            
		            visible: true
		            background: Color.LightGray
		            
		            minWidth: 140
		            maxWidth: 140
		            minHeight: 140
		            maxHeight: 140
		            
		            leftPadding: 1
		            topPadding: 1
		            rightPadding: 1
		            bottomPadding: 1
		            
		            Container {
		            	background: Color.create("#DBDFE8")
		                horizontalAlignment: HorizontalAlignment.Fill
		                verticalAlignment: VerticalAlignment.Fill

                        layout: DockLayout {
                        }

                        Label {
		                    objectName: "mapFacemashOverflowLabel"
			                
			                horizontalAlignment: HorizontalAlignment.Center
			                verticalAlignment: VerticalAlignment.Center
			                
		                    text: "+#"
		                    textStyle.textAlign: TextAlign.Center
		                    textStyle.color: Color.White
		                    textStyle.fontSize: FontSize.PointValue
		                    textStyle.fontSizeValue: 10
		                    textStyle.fontWeight: FontWeight.W500
		                }
		                
		                CustomContainer {
		                    id: selectedContainer
		                    background: Color.Black
		                                        
		                    horizontalAlignment: HorizontalAlignment.Fill
		                    verticalAlignment: VerticalAlignment.Fill
		                    
		                    opacity: isClicked ? 0.2 : 0.01
		                    
		                    onClicked: {
		                        mapFacemashOverlay.viewAllTagsClicked();
		                    }
		                }
	                
	                }
		        }
	        }
	    }
	}

    Container {
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Bottom
        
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
