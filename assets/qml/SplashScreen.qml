import bb.cascades 1.0

Page {
    ImageView {
        imageSource: orientationHandler.orientation == UIOrientation.Portrait ? "asset:///images/splash_portrait.png" : "asset:///images/splash_landscape.png"
        scalingMethod: ScalingMethod.AspectFill
    }

    attachedObjects: OrientationHandler {
        id: orientationHandler
    }
}
