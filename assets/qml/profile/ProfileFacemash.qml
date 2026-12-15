import bb.cascades 1.0

Container { id: timelineFacemashOuterBorder
    implicitLayoutAnimationsEnabled: false
    
    background: Color.Black
    
    Container { id: timelineFacemashTopRow
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
        
        implicitLayoutAnimationsEnabled: false
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        ImageView { objectName: "img0"
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            rightMargin: 0
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }

            imageSource: "asset:///images/sidebar/FBPersonSquare.png"
            implicitLayoutAnimationsEnabled: false
        }
        ImageView { objectName: "img1"
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            leftMargin: 0
            rightMargin: 0

            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
            
            imageSource: "asset:///images/sidebar/FBPersonSquare.png"
            implicitLayoutAnimationsEnabled: false
        }
        ImageView { objectName: "img2"
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            leftMargin: 0
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
            
            imageSource: "asset:///images/sidebar/FBPersonSquare.png"
            implicitLayoutAnimationsEnabled: false
        }
    }
    
    Container { id: timelineFacemashBottomRow
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
        
        implicitLayoutAnimationsEnabled: false
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        ImageView { objectName: "img3"
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            rightMargin: 0
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
            
            imageSource: "asset:///images/sidebar/FBPersonSquare.png"
            implicitLayoutAnimationsEnabled: false
        }
        ImageView { objectName: "img4"
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            leftMargin: 0
            rightMargin: 0
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
            
            imageSource: "asset:///images/sidebar/FBPersonSquare.png"
            implicitLayoutAnimationsEnabled: false
        }
        ImageView { objectName: "img5"
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            
            leftMargin: 0
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
            
            imageSource: "asset:///images/sidebar/FBPersonSquare.png"
            implicitLayoutAnimationsEnabled: false
        }
    } // timelineFacemashBottomRow          
} // timelineFacemashOuterContainer
