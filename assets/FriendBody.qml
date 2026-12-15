import bb.cascades 1.0

Container {
    id: rootContainer
    
    property int height: 0
    property alias friendshipContainerVisible: friendshipContainer.visible
    property alias groupContainerVisible: groupContainer.visible

    layout: StackLayout {
    }

    horizontalAlignment: HorizontalAlignment.Fill

    Container {
        id: friendshipContainer
        objectName: "friendshipContainer"
        horizontalAlignment: HorizontalAlignment.Fill
        background: Color.Gray
        topMargin: 15
        bottomMargin: 15
        topPadding: 2
        bottomPadding: 2
        leftPadding: 2
        rightPadding: 2
    }
    Container {
        id: groupContainer
        objectName: "groupContainer"
        horizontalAlignment: HorizontalAlignment.Fill
        background: Color.Gray
        topMargin: 15
        bottomMargin: 15
        topPadding: 2
        bottomPadding: 2
        leftPadding: 2
        rightPadding: 2
    }
    attachedObjects: [
        LayoutUpdateHandler {
            onLayoutFrameChanged: {
                rootContainer.height = layoutFrame.height;
            }
        }
    ]
}
