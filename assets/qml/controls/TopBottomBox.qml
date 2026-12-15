import bb.cascades 1.0

Container {
    property alias top: topContainer.controls
    property alias bottom: bottomContainer.controls
    property bool showSeparator: true
    
    attachedObjects: [
	    ImagePaintDefinition {
	        id: top
	        imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Top_angora.amd"
	    },
	    ImagePaintDefinition {
	            id: bottom
	            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Grey_Bottom_angora.amd"
	    },
	    ImagePaintDefinition {
		    id: separator
		    repeatPattern: RepeatPattern.XY
		    imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Separator_Top_angora.png"
	    }
	]

	Container{
        horizontalAlignment: HorizontalAlignment.Fill
        background: top.imagePaint
        leftPadding: 17
        rightPadding: 17
        Container {
            id: topContainer
        }
    }
    Container {
        visible: showSeparator
        leftPadding: 17
        rightPadding: 17
        Container {
            minHeight: 2; maxHeight: 2
            horizontalAlignment: HorizontalAlignment.Fill
            background: separator.imagePaint
        }
    }
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        background: bottom.imagePaint
        leftPadding: 17
        rightPadding: 17
        bottomPadding: 25
        
        Container {
            id: bottomContainer
        }
    }
}	
