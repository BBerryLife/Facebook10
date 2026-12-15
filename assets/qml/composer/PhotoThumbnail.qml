import bb.cascades 1.0
import com.facebook.bb10 1.0

Container {
    id: root
    
    signal imageChanged
    signal imageTapped(variant thumbnail)
    
    property int index: -1
    property string imageUrl;
    
    property alias width : bgImageView.preferredWidth
    property alias height : bgImageView.preferredHeight
    
    layout: AbsoluteLayout {
        
    }
    
    onImageUrlChanged: {
        thumbnailImageView.image = thumbnailGenerator.makeThumbnail(imageUrl);
    }
    
    clipContentToBounds: false 
    
    minHeight: bgImageView.preferredHeight
    minWidth: bgImageView.preferredWidth
    
    pivotX: -minWidth / 2
    pivotY: -minHeight / 2

    gestureHandlers: TapHandler {
        onTapped: imageTapped(root);
    }

    attachedObjects: ThumbnailGenerator {
        id: thumbnailGenerator
    }
    
    ImageView {
        id: bgImageView
        imageSource: "asset:///images/composer/photo_background.amd"

        layoutProperties: AbsoluteLayoutProperties {
            positionX: 0
            positionY: 0
        }
        
        scalingMethod: ScalingMethod.Fill
        
        preferredWidth: 200
        preferredHeight: 200
    }
    
    ImageView {
        id: thumbnailImageView
        objectName: "thumbnailImageView"
        
        preferredWidth: bgImageView.preferredWidth - 50
        preferredHeight: bgImageView.preferredHeight - 50
        
        imageSource: "asset:///images/photoSquareHuge.png"
        
        scalingMethod: root.rotationZ == 0 ? ScalingMethod.AspectFill : ScalingMethod.Fill
        
        onImageChanged: {
            root.imageChanged();
        }
        
        layoutProperties: AbsoluteLayoutProperties {
            positionX: 25
            positionY: 25
        }
    }
}
