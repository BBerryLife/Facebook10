import bb.cascades 1.0

Container {
    id: root
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    ImageView {
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }
        imageSource: "asset:///images/divebar/divider.png"
    }
    
    onCreationCompleted: {
        compatibilityManager.setFocusable(root, false);
    }
}
