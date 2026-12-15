import bb.cascades 1.0
import "../.."

BaseThreadItem {
    ImageView {
        objectName: "imageView"
        imageSource: "asset:///images/personHuge.png"
        scalingMethod: ScalingMethod.AspectFill
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
    }
}