import bb.cascades 1.0

Container {
    id: root
    
    clipContentToBounds: false
    
    minHeight: 200
    preferredHeight: 200
    maxHeight: 200
    
    layout: DockLayout {
    }
    
    ImageView {
        imageSource: "asset:///test/images/toronto_map.png"
    
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
        
        scalingMethod: ScalingMethod.AspectFill
    }
}