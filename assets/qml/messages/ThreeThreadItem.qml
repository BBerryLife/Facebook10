import bb.cascades 1.0
import "../.."

BaseThreadItem {
    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        background: Color.White

        ImageView { id: large
            verticalAlignment: VerticalAlignment.Fill
            objectName: "imageView"
            imageSource: "asset:///images/personHuge.png"
            scalingMethod: ScalingMethod.AspectFill
            rightMargin: 3
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 0.66
            }
        }
        
        Container {
            leftMargin: 0
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1 - large.layoutProperties.spaceQuota
            }
            ImageView {
                objectName: "topView"
                imageSource: "asset:///images/personHuge.png"
                scalingMethod: ScalingMethod.AspectFill
                bottomMargin: 0
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
            }
            ImageView {
                objectName: "bottomView"
                imageSource: "asset:///images/personHuge.png"
                scalingMethod: ScalingMethod.AspectFill
                topMargin: 2
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
            }
        }
    }
    
}
