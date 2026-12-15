import bb.cascades 1.0

Container {
    id: root
    
    property alias section: sectionLabel.text
    property alias details: detailsLabel.text
    property alias detailsObjectName: detailsLabel.objectName
    property alias friendListObjectName: friendList.objectName
    
    property int offset: 190

    minHeight: 80
    topPadding: 15
    bottomPadding: 15
    leftPadding: 10
    rightPadding: 10
    
    verticalAlignment: VerticalAlignment.Center
    horizontalAlignment: HorizontalAlignment.Fill
    
    background: Color.White
    
    layout: DockLayout {
    }
    
    Container {
    	verticalAlignment: VerticalAlignment.Center
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        Container {
	        minWidth: root.offset
	        preferredWidth: root.offset
	        maxWidth: root.offset
	        
			rightMargin: 20
	
	    	layout: DockLayout {
	        }	
	    
	    	Label {
	    	    id: sectionLabel
	         	verticalAlignment: VerticalAlignment.Top
	         	horizontalAlignment: HorizontalAlignment.Right
	            
	            textStyle.color: Color.Gray
	            textStyle.fontSize: FontSize.PointValue
	            textStyle.fontSizeValue: 7
	            textStyle.textAlign: TextAlign.Right
	        }
	    }
	    
	    Container {
	    	verticalAlignment: VerticalAlignment.Top
	        
	        Label {
	            id: detailsLabel
	            multiline: true
	
				textStyle.color: Color.Black
	            textStyle.fontSize: FontSize.PointValue
	            textStyle.fontSizeValue: 7
	        }
	        
	        EventFriendList {
	            id: friendList
	            topMargin: 7
	            
	            visible: objectName.length > 0
	        }
        }
    }
}
