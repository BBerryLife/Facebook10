import bb.cascades 1.0
import "../../.."
import "../../controls"
import "../../../constants.js" as Constants

Container { id: root
	property bool isLiked: false
    property alias button1Name: button1.title
    property alias button1ImageSource: button1.imageSource
    property alias button1Visible: button1.visible
    property alias button1Enabled: button1.enabled
    
    property alias button2Name: button2.title
    property alias button2ImageSource: button2.imageSource
    property alias button2Visible: button2.visible
    property alias button2Enabled: button2.enabled

	signal button1Clicked
	signal button2Clicked

    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    
    background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    
    CustomButton {
        id: button1
        title: qsTrId("like")
        
        verticalAlignment: VerticalAlignment.Fill
        textColor: Color.create("#566073")
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
        
        vertical: true
        textFontSizeValue: 7
        textFontWeight: FontWeight.W500
        
        imageSource: root.isLiked ? "asset:///images/pages/page-action-icon-liked.png" : "asset:///images/pages/page-action-icon-liked.png"
        bgNormal: "asset:///images/pages/page-action-buttons.amd"
        bgPressed: "asset:///images/pages/page-action-buttons-active.amd"
        
        onClicked: {
            root.button1Clicked();
        }
    }
    CustomButton {
        id: button2
        title: qsTrId("message")
        
        vertical: true
        
        verticalAlignment: VerticalAlignment.Fill
        textColor: Color.create("#566073")
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
        
        textStyle.fontSize: FontSize.PointValue
        textStyle.fontSizeValue: 7
        textStyle.fontWeight: FontWeight.W500
        
        imageSource: "asset:///images/pages/page-action-icon-message.png"
        bgNormal: "asset:///images/pages/page-action-buttons.amd"
        bgPressed: "asset:///images/pages/page-action-buttons-active.amd"
        
        onClicked: {
            root.button2Clicked();
        }
    }
}
