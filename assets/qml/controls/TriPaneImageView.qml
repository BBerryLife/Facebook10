import bb.cascades 1.0

Container {
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    
    function getRightContainerSpaceQuota() {
        // must set visibility of the right container explicity because space quota for some reason isn't always changing as I expect -Tony
        if (photoMashupSmallTop.visible && photoMashupSmallBottom.visible) {
            rightContainer.visible = true;
            return 1;        
        } else if (photoMashupSmallTop.visible || photoMashupSmallBottom.visible) {
            rightContainer.visible = true;
            return 2;            
        } else {
            rightContainer.visible = false;
            return -1;
        }
    }
    
    ImageView {
        id: photoMashupBig
        objectName: "photoMashupBig"
        
        imageSource: "asset:///images/photoSquareHuge.png"
        layoutProperties: StackLayoutProperties {
            spaceQuota: 2
        }
        scalingMethod: ScalingMethod.AspectFill
        rightMargin: 0
        verticalAlignment: VerticalAlignment.Fill
    }
    Container {
        id: rightContainer
        layoutProperties: StackLayoutProperties {
            id: rightContainerProperties
            spaceQuota: getRightContainerSpaceQuota()
        }
        leftMargin: 0
        
        ImageView {
            id: photoMashupSmallTop
            objectName: "photoMashupSmallTop"
            horizontalAlignment: HorizontalAlignment.Fill
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            bottomMargin: 0
//            visible: false
            imageSource: "asset:///images/photoSquareHuge.png"
            scalingMethod: ScalingMethod.AspectFill
        }
        
        ImageView {
            id: photoMashupSmallBottom
            objectName: "photoMashupSmallBottom"
            horizontalAlignment: HorizontalAlignment.Fill
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            
            topMargin: 0
//            visible: false
            imageSource: "asset:///images/photoSquareHuge.png"
            scalingMethod: ScalingMethod.AspectFill
        }
    }
    
//    onCreationCompleted: {
//        photoMashupSmallBottom.visible = false;
//        photoMashupSmallTop.visible = false;
//    }
}
