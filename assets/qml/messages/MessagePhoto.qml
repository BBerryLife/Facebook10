import bb.cascades 1.0

Container {
    id: root

    signal photoClicked(string url)
    
    property int width: 0
    property int height: 0
    property alias imageView : image
    
    property string defaultPic: "asset:///images/messages/photoPlaceholder.png"
    property string photoUrl : ""
    
    leftMargin: 0
    rightMargin: 5

    Container {
        topPadding: 2
        bottomPadding: 2
        leftPadding: 2
        rightPadding: 2
        
        minWidth: width
        maxWidth: width
        
        minHeight: height
        maxHeight: height
    
        background: Color.LightGray
        
        layout: DockLayout {
            
        }
        Container {
            
            layout: DockLayout {
            }
            
            background: Color.create("#f4f5f9")
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
                            
            ImageView {
                id: image
                objectName: "imageView"

                maxWidth: root.width
                maxHeight: root.height
                
                minHeight: imageSource == defaultPic ? 0 : root.height
                minWidth: imageSource == defaultPic ? 0 : root.width
                
                verticalAlignment: VerticalAlignment.Center
                horizontalAlignment: HorizontalAlignment.Center

				imageSource: defaultPic
                
                scalingMethod: ScalingMethod.AspectFit  // This is only for the default image
                onImageChanged: {
                    scalingMethod = ScalingMethod.AspectFill;
                }

				function resetImageAndAspect() {
				    scalingMethod = ScalingMethod.AspectFit;
				    imageSource = defaultPic;
				    root.photoUrl = "";
				}
				
                loadEffect: ImageViewLoadEffect.None
                implicitLayoutAnimationsEnabled: false
            }
        }
    }
    
    gestureHandlers: [
        TapHandler {
            onTapped: {
                if (root.photoUrl.length) {
                    photoClicked(root.photoUrl);
                } 
            }
        }
    ]

    onCreationCompleted: {
        compatibilityManager.setFocusable(root, true);
    }
}