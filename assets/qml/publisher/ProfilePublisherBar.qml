import bb.cascades 1.0
import "../.."
import "../controls"
import "../../constants.js" as Constants

Container { id: root
    
    attachedObjects: ConstantsManager { id: conMan }
    
    property alias statusText: statusButton.title
    property alias photoText: photoButton.title
    
    signal statusClicked
    signal photoClicked
    
    background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
    
    maxHeight: conMan.source.getPropertyByName("publisherBarHeight")
    minHeight: conMan.source.getPropertyByName("publisherBarHeight")
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    
    CustomButton {
        id: statusButton
        title: qsTrId("write_post")
        
        verticalAlignment: VerticalAlignment.Fill
        textColor: Color.create("#566073")
        
        imageTextPadding: 25
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
        
        textStyle.fontSize: FontSize.PointValue
        textStyle.fontSizeValue: 7
        textStyle.fontWeight: FontWeight.W500
        
        imageSource: "asset:///images/publisher/profileBar_Icon_Status@2x.png"
        bgNormal: "asset:///images/timeline/timeline_ComposerButtonLeft.amd"
        bgPressed: "asset:///images/timeline/timeline_ComposerButtonLeftPressed.amd"
        
        onClicked: {
            root.statusClicked();
        }
    }
    CustomButton {
        id: photoButton
        title: qsTrId("share_photo")
        
        verticalAlignment: VerticalAlignment.Fill
        textColor: Color.create("#566073")
        
        imageTextPadding: 25
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
        
        textStyle.fontSize: FontSize.PointValue
        textStyle.fontSizeValue: 7
        textStyle.fontWeight: FontWeight.W500
        
        imageSource: "asset:///images/publisher/profileBar_Icon_Photo@2x.png"
        bgNormal: "asset:///images/timeline/timeline_ComposerButtonRight.amd"
        bgPressed: "asset:///images/timeline/timeline_ComposerButtonRightPressed.amd"
        
        onClicked: {
            root.photoClicked();
        }
    }
}

