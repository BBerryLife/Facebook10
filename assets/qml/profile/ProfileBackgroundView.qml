import bb.cascades 1.0
import "../.."

Container {
    id: backgroundViewContainer
    
    layout: DockLayout {
    }
    
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    
    ImageView {
        id: imageView
        objectName: "bgImageView"
        
        
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
    }
    
    Label {
        id: labelCount
        objectName: "labelCount"
        
        textStyle.fontWeight: FontWeight.W500
        textStyle.fontSize: FontSize.PointValue
        textStyle.fontSizeValue: 10
        
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
    }

} // timelineFacemashOuterContainer
