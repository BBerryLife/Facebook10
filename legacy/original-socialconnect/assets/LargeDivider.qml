import bb.cascades 1.2

Container {

    background: dividerImg.imagePaint
    horizontalAlignment: HorizontalAlignment.Fill

    topMargin: ui.sdu(2.5)
    bottomMargin: topMargin
    minHeight: ui.sdu(3.0)
    preferredHeight: minHeight
    
    attachedObjects: [
        ImagePaintDefinition {
            id: dividerImg
            repeatPattern: RepeatPattern.X
            imageSource: "asset:///images/large_divider.png"
        }]
}
