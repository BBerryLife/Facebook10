import bb.cascades 1.0

TextArea {
    id: container
    
    property int y: 0
    property int x: 0
    property int width: 0
    property int height: 0
    
    signal frameChanged(variant layoutFrame)
    
    attachedObjects: [
        LayoutUpdateHandler {
            onLayoutFrameChanged: {
                container.y = layoutFrame.y;
                container.x = layoutFrame.x;
                container.height = layoutFrame.height;
                container.width = layoutFrame.width;
                
                container.frameChanged(layoutFrame);
            }
        }
    ]
}
