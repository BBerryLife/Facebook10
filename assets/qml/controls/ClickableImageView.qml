import bb.cascades 1.0

Container {
    id: root
    
    property alias scalingImageMethod: imageView.scalingMethod
    property alias imageSource: imageView.imageSource
    
    property alias isClickable: selectedContainer.isClickable
    property alias isClicked: selectedContainer.isClicked
    
    property real selectedOpacity: 0.3

    property string a11yName: ""
    property string a11yDescription: ""
    
    implicitLayoutAnimationsEnabled: false

    signal clicked
    
    layout: DockLayout {
    }
    
    function enableFocus() {
        compatibilityManager.setFocusable(selectedContainer, true);
    }
    
    ImageView {
        id: imageView
        objectName: "imageView"

        loadEffect: ImageViewLoadEffect.None
        implicitLayoutAnimationsEnabled: false

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
    }

    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        
        background: Color.Black
        opacity: selectedContainer.isClicked ? root.selectedOpacity : 0
    }
    
    CustomContainer {
        id: selectedContainer
        
        a11yName: root.a11yName
        a11yDescription: root.a11yDescription
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
                
        onClicked: {
            root.clicked();
        }
    }
}
