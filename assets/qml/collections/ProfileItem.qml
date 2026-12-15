import bb.cascades 1.0

Container { id: root
    property real size: 200.0
    property alias imageObjectName: imageView1.objectName

    implicitLayoutAnimationsEnabled: false

    layout: DockLayout {}

    background: Color.LightGray
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill

    leftPadding: 1
    rightPadding: 1
    topPadding: 1
    bottomPadding: 1

    minWidth:        size
    preferredWidth:  size
    maxWidth:        size
    minHeight:       size
    preferredHeight: size
    maxHeight:       size

    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        background: Color.create("#EFEFEF")
    }

    ImageView {
        id: imageView1

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
    }
}
