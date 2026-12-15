import bb.cascades 1.0
import "../controls"
import "../.."
import "../../constants.js" as Constants
import "../profile"

CustomContainer { id: root
	property alias name: nameLabel.text
	property alias location: locationLabel.text
	property string timestamp: "{time}"
	property bool canCheckin: false

	property bool buttonClicked: false

	signal checkinClicked

    attachedObjects: ConstantsManager{ id: conMan }

    CustomDivider {
	}

	Container {
	    background: (root.isClicked && !root.buttonClicked && !root.canCheckin) ? Color.create(Constants.LIST_CELL_BACKGROUND_HIGHLIGHT) : Color.White
        rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")

        layout: StackLayout {
	        orientation: LayoutOrientation.LeftToRight
	    }
	    
	    ImageView {
	    	objectName: "imageView"
	        imageSource: "asset:///images/personHuge.png"
        
            minWidth:        conMan.source.getPropertyByName("defaultElaborateItemHeight")
            preferredWidth:  conMan.source.getPropertyByName("defaultElaborateItemHeight")
            maxWidth:        conMan.source.getPropertyByName("defaultElaborateItemHeight")
            minHeight:       conMan.source.getPropertyByName("defaultElaborateItemHeight")
            preferredHeight: conMan.source.getPropertyByName("defaultElaborateItemHeight")
            maxHeight:       conMan.source.getPropertyByName("defaultElaborateItemHeight")

            scalingMethod: ScalingMethod.AspectFill
            verticalAlignment: VerticalAlignment.Fill
        }
	    
	    Container {
	        verticalAlignment: VerticalAlignment.Center

			layoutProperties: StackLayoutProperties {
				spaceQuota: 1.0
			}

		    Container {
                leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
	
	            layout: StackLayout {
	                orientation: LayoutOrientation.RightToLeft
	            }
	
			    Label {
			        id: timestampLabel
			        visible: !root.canCheckin
			        
			        verticalAlignment: VerticalAlignment.Bottom

                    text: root.timestamp
                    textStyle.color: (root.isClicked && !root.canCheckin) ? Color.White : Color.create("#576B95")
		            textStyle.fontSize: FontSize.PointValue
		            textStyle.fontSizeValue: 6
		            textStyle.textAlign: TextAlign.Right
		        }
			    
	            Label {
	                id: nameLabel
	                text: "{name}"

                    verticalAlignment: VerticalAlignment.Bottom

                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1.0
                    }
                    
                    textStyle.color: (root.isClicked && !root.canCheckin) ? Color.White : Color.Black
	                textStyle.fontSize: FontSize.PointValue
	                textStyle.fontSizeValue: 8
	                textStyle.fontWeight: FontWeight.W500
	            }
	         }

		    Container {
                leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
		        
		        Label {
		            id: locationLabel
		            text: "{place}"
		            visible: text.length > 0
	                
	                bottomMargin: 0
	                topMargin: 0
	
    				textStyle.color: (root.isClicked && !root.canCheckin) ? Color.White : Color.Gray
	                textStyle.fontSize: FontSize.PointValue
	                textStyle.fontSizeValue: 7
	            }

                Label {
                    id: checkinTimestampLabel
                    visible: root.canCheckin
                    multiline: true
                    
                    bottomMargin: 0
                    topMargin: 0

                    text: root.timestamp
                    textStyle.color: (root.isClicked && !root.canCheckin) ? Color.White : Color.Gray
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 6
                }
            }
		}

		ProfileButton {
			id: checkinButton

			visible: root.canCheckin
		    verticalAlignment: VerticalAlignment.Center
		    
            paddingLeft:   conMan.source.getPropertyByName("defaultMediumPadding")
            paddingRight:  conMan.source.getPropertyByName("defaultMediumPadding")
            paddingTop:    conMan.source.getPropertyByName("defaultMediumPadding")
            paddingBottom: conMan.source.getPropertyByName("defaultMediumPadding")

			title: qsTrId("check_in__button_label_for_check_in_in_publisher")

            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 7

//            onTouchCapture: {
//                if (event.propagationPhase == PropagationPhase.Capturing) {
//                    root.isClickable = false;
//                    buttonClicked = true;
//                }
//            }
//            
//            onTouch: {
//                if (event.propagationPhase == PropagationPhase.Bubbling || event.propagationPhase == PropagationPhase.AtTarget) {
//                    root.checkinClicked();
//                    root.isClickable = true;
//                    buttonClicked = false;
//                }
//            }

            onClicked: {
                root.checkinClicked();
            }
		}
	}

    CustomDivider {
    }
}
