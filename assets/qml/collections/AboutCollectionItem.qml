import bb.cascades 1.0

Container {
    id: root
    
    property alias title: titleLabel.text
    property alias description: descriptionLabel.text
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    leftPadding: 15
    rightPadding: 15
    topPadding: 20
    bottomPadding: 20
    
    Container {
    	verticalAlignment: VerticalAlignment.Center

	    layout: StackLayout {
	        orientation: LayoutOrientation.LeftToRight
	    }
	    
	    ImageView {
	        id: aboutType
	        objectName: "aboutType"
	        
	        imageSource: "asset:///images/timeline/timeline_BylineIconEducation.png"
	
			minWidth: 42
			preferredWidth: 42
			maxWidth: 42
			
			minHeight: 42
			preferredHeight: 42
			maxHeight: 42
		}
	
	    Container {
			Label {
			    id: titleLabel
			    multiline: true
	
				text: "{title}"
	            textStyle.fontSize: FontSize.PointValue
	            textStyle.fontSizeValue: 7
	            textStyle.color: Color.Gray
	            textStyle.fontWeight: FontWeight.W500
	            
	            bottomMargin: 0
	        }
	        
	        Label {
	            id: descriptionLabel
	
				text: "{description}"
				
				multiline: true
	            textStyle.fontSize: FontSize.PointValue
	            textStyle.fontSizeValue: 6
	            textStyle.color: Color.Gray
	            textStyle.fontWeight: FontWeight.Normal
	
				visible: text.length > 0
	        	topMargin: 0
	        }
	    }
    }
}
