import bb.cascades 1.4
//import "layoutProps/layoutProperties.js" as LayoutProps

Container {
    
    topPadding: ui.du(0.2)
    rightPadding: ui.du(0.2)
    leftPadding: ui.du(0.2)
    bottomPadding: ui.du(0.2)
    
    background: Color.create("#969696")
    
    horizontalAlignment: HorizontalAlignment.Fill
    visible: sharedLinkContainer.visible
    
    Container 
    {
        id: sharedLinkContainer
        objectName: "sharedLinkContainer"
        horizontalAlignment: HorizontalAlignment.Fill
        visible: false
        
        background: Color.create("#f0f0f0")
        
        layout: StackLayout 
        {
            orientation: LayoutOrientation.LeftToRight
        }
        Container 
        {
            id:linkIconContainer
            objectName: "linkIconContainer"
            horizontalAlignment: HorizontalAlignment.Left
            verticalAlignment: VerticalAlignment.Center
            layout: DockLayout 
            {
            
            }
            ImageView 
            {
                id: outerLinkImageFrame
                objectName: "outerLinkImageFrame"
                imageSource: "images/photo_background.png"
                minHeight: ui.du(18.0) 
                minWidth: ui.du(18.0)
                maxHeight: ui.du(18.0)
                maxWidth: ui.du(18.0)
                
                // maintain aspect ratio...
                scalingMethod: ScalingMethod.AspectFill
            }
            Container 
            {
                id:imageLinkContainer
                objectName:"id:imageLinkContainer"
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                topPadding: ui.du(3.0)
                leftPadding: ui.du(3.0)
                ImageView 
                {
                    id: linkImageView
                    objectName: "linkImageView"
                    minWidth: ui.du(12.0)
                    maxWidth: ui.du(12.0)
                    maxHeight: ui.du(12.0)
                    minHeight: ui.du(12.0)
                    
                    // maintain aspect ratio...
                    scalingMethod: ScalingMethod.AspectFill
                }
            }
        }
        Container 
        {
            id:linkDetailContainer
            objectName: "linkDetailContainer"
            horizontalAlignment: HorizontalAlignment.Right
            verticalAlignment: VerticalAlignment.Center
            rightMargin: ui.du(3.0)
            rightPadding: ui.du(3.0)
            visible: false
            layout: StackLayout 
            {
            }
            Label
            {
                horizontalAlignment: HorizontalAlignment.Left
                verticalAlignment: VerticalAlignment.Fill
                id: linkNameLabel
                objectName: "linkNameLabel"
                bottomMargin: ui.du(-0.5)
                textStyle {
                    base: SystemDefaults.TextStyles.BodyText
                    color: Color.Black
                    fontWeight: FontWeight.Bold
                }
            }
            Label
            {
                horizontalAlignment: HorizontalAlignment.Left
                verticalAlignment: VerticalAlignment.Fill
                id: linkCaptionLabel
                objectName: "linkCaptionLabel"
                topMargin: ui.du(-0.5)
                bottomMargin: ui.du(-0.5)
                textStyle {
                    base: SystemDefaults.TextStyles.BodyText
                    color: Color.Black
                }
            
            }
            Label
            {
                horizontalAlignment: HorizontalAlignment.Left
                verticalAlignment: VerticalAlignment.Fill
                id: linkDescriptionLabel
                objectName: "linkDescriptionLabel"
                topMargin: ui.du(-0.5)
                textStyle {
                    base: SystemDefaults.TextStyles.BodyText
                    color: Color.DarkGray
                }
            
            }
        }
    }
}