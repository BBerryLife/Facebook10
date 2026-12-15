import bb.cascades 1.0

Container {
    id: root
    
    minHeight: 110
    maxHeight: 110
    preferredHeight: 110
    
    horizontalAlignment: HorizontalAlignment.Fill

    layout: DockLayout {
    }

    Container {
        leftPadding: 15
        verticalAlignment: VerticalAlignment.Center

	    Label {
	        text: qsTrId("no_places_found")
	        
            textStyle.fontWeight: FontWeight.W500
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 9
        }
    }

    Divider {
        verticalAlignment: VerticalAlignment.Bottom
        topMargin: 0
    }
}
