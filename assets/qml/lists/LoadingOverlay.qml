import bb.cascades 1.0

Container {
    id: overlay

    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    
    background: Color.White
    
    layout: DockLayout {}
    
    property int indicatorSize: 0

    ActivityIndicator {
        id: loader
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
        
        minWidth: indicatorSize
        minHeight: indicatorSize

        onCreationCompleted: {
            start();
        }
    }
    
    onVisibleChanged: {
        if (visible)
            loader.start();
        else
            loader.stop();
    }
}
