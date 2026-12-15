import bb.cascades 1.0

import "../controls"
import "../../constants.js" as Constants
import "../.."

Container { id: root
    property alias title: titleLabel.text
    property alias count: countLabel.text
    property bool actionable: true
    
    property string key: ""
    
    signal clicked(string key)
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        ImagePaintDefinition {
            id: back
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Top_angora.amd"
        },
        ImagePaintDefinition {
            id: separator
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Separator_Top_angora.png"
        },
        TextStyleDefinition {
            id: titleStyle
            fontSize: FontSize.PointValue
            fontSizeValue: Constants.POST_HEADER_MESSAGE_FONT_SIZE
            color: Color.Black
            fontWeight: FontWeight.W500
        },
        TextStyleDefinition {
            id: countStyle
            fontSize: FontSize.PointValue
            fontSizeValue: Constants.POST_HEADER_MESSAGE_FONT_SIZE - 1
            color: Color.Gray
            fontWeight: FontWeight.Normal
        }
    ]
    
    background: back.imagePaint
    
    leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    topPadding: conMan.source.getPropertyByName("defaultSmallPadding")

    minHeight:       conMan.source.getPropertyByName("defaultTextItemHeight")
    preferredHeight: conMan.source.getPropertyByName("defaultTextItemHeight")
    maxHeight:       conMan.source.getPropertyByName("defaultTextItemHeight")

    CustomContainer {
        leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
		
		horizontalAlignment: HorizontalAlignment.Fill
    	
    	layoutProperties: StackLayoutProperties {
        	spaceQuota: 1.0 
        }
    	
    	layout: StackLayout {
    	    orientation: LayoutOrientation.LeftToRight
    	}
    	
    	onClicked: {
        	if (root.actionable) {
        		root.clicked(key);
        	}
        }

		Label {
			id: titleLabel
			textStyle.base: titleStyle.style
			
	    	verticalAlignment: VerticalAlignment.Center
	    
	    	layoutProperties: StackLayoutProperties {
          		spaceQuota: 1.0
          	}
	    }
		
		Label {
		    id: countLabel
		    textStyle.base: countStyle.style
		    
		    verticalAlignment: VerticalAlignment.Center
		    
		    rightMargin: 0
		}
		
		ImageView { id: chevron
            visible: root.actionable
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Right
            preferredWidth: conMan.source.getPropertyByName("defaultChevronWidth")
            preferredHeight: conMan.source.getPropertyByName("defaultChevronHeight")
            translationY: 2
            leftMargin: 10
            
            imageSource: "asset:///images/timeline/timeline_NavArrowRight.png"
		}
    }

	Container {
	    preferredHeight: 2
		horizontalAlignment: HorizontalAlignment.Fill
	    background: separator.imagePaint
	}
}

