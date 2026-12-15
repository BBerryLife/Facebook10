import bb.cascades 1.0
import "qml/controls"

CustomContainer {
    id: root
    a11yConsumeEvent: false
    
    layout: DockLayout {
    }
    
    Container {
	
	    background: Color.DarkGray
	    horizontalAlignment: HorizontalAlignment.Fill
	    verticalAlignment: VerticalAlignment.Fill

        layout: DockLayout {
        }
            
	    leftPadding: 2
	    topPadding: 2
	    rightPadding: 2
	    bottomPadding: 2
	    
	    Container {
	        background: Color.LightGray
	        horizontalAlignment: HorizontalAlignment.Fill
	        verticalAlignment: VerticalAlignment.Fill
		    
		    layout: DockLayout {
		    }
		    
		    ImageView {
		        objectName: "photo"
		        
	            horizontalAlignment: HorizontalAlignment.Fill
	            verticalAlignment: VerticalAlignment.Fill
	
	            scalingMethod: ScalingMethod.AspectFill
		    }   
	    }
    }
}
