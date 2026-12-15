import bb.cascades 1.0

Container {
    id: root
    
    property alias progress: progressIndicator.value
    
    property alias showThumbnail: thumbnailContainer.visible
    property bool isMultiImage: false
    property alias thumbnailImageSource: thumbnailImageView.imageSource
    
    signal cancelClicked
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    
    horizontalAlignment: HorizontalAlignment.Fill
    background: Color.create("#EDEDF1")
    opacity: 1 / 0.7
    
    topPadding: 25
    leftPadding: 25
    rightPadding: 25
    bottomPadding: 25
    
    Container {
        id: thumbnailContainer
        
        layout: AbsoluteLayout {
        }
        
        verticalAlignment: VerticalAlignment.Center
        
        minWidth: 88
        maxWidth: 88
        minHeight: 88
        maxHeight: 88

        ImageView {
            minWidth: 88
            maxWidth: 88
            minHeight: 88
            maxHeight: 88
            
            imageSource: root.isMultiImage ? "asset:///images/composer/uploaderPhotoStackBg.png" : "asset:///images/composer/uploaderPhotoBg.png"
        }
        
        ImageView {
            id: thumbnailImageView

			layoutProperties: AbsoluteLayoutProperties {
                positionX: root.isMultiImage ? 12 : 14
                positionY: root.isMultiImage ? 12 : 14
            }
			
            minWidth: 60
            maxWidth: 60
            minHeight: 60
            maxHeight: 60
            
            imageSource: "asset:///images/personHuge.png"
            scalingMethod: ScalingMethod.AspectFill
        }
    }
    
    ProgressIndicator {
        id: progressIndicator
        
        fromValue: 0
        value: 0  
        toValue: 100
        
        verticalAlignment: VerticalAlignment.Center
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
    }
    
    ImageButton {
        id: cancelButton
        
        defaultImageSource: (progress == 100) ? "asset:///images/composer/uploaderSuccess.png" : "asset:///images/composer/uploaderCancelBtn.png"
        disabledImageSource: defaultImageSource

		enabled: root.progress < 100

        minWidth: 48
        preferredWidth: 48
        maxWidth: 48
        
        minHeight: 48
        preferredHeight: 48
        maxHeight: 48
        
        verticalAlignment: VerticalAlignment.Center
        
        onClicked: {
        	root.cancelClicked();
        }
    }
}

