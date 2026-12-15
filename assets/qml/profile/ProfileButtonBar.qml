import bb.cascades 1.0
import "../../constants.js" as Constants
import "../controls"
import "../.."

Container {
    id: profileButtonBar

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
    
    attachedObjects: ConstantsManager{ id: conMan }

    horizontalAlignment: HorizontalAlignment.Fill

    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }

    CustomButton {
        id: button1
        
        textColor: Color.create(Constants.PROFILE_BUTTON_TEXT_COLOR)
        
        minHeight: conMan.source.getPropertyByName("defaultButtonHeight")
        preferredHeight: conMan.source.getPropertyByName("defaultButtonHeight")
        maxHeight: conMan.source.getPropertyByName("defaultButtonHeight")
        
        rightMargin: conMan.source.getPropertyByName("defaultSmallPadding")
        topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        
        imageHeight: imageSource != "" ? conMan.source.getPropertyByName("defaultSmallIconSize") : 0
        imageWidth: imageSource != "" ? conMan.source.getPropertyByName("defaultSmallIconSize") : 0
        imageTextPadding: imageSource != "" ? conMan.source.getPropertyByName("defaultButtonTextIconGap") : 0
        imageScalingMethod: ScalingMethod.AspectFit
        
        bgNormal: "asset:///images/feed/SendButton.amd"
        bgPressed: "asset:///images/feed/SendButtonPressed.amd"
        
        textOffsetY: -3
        
        textStyle.color: Color.create(Constants.TIMELINE_PUBLISHER_BAR_TEXT_COLOR)
        textStyle.fontSize: FontSize.PointValue
        textStyle.fontSizeValue: Constants.PUBLISHER_BAR_FONT_SIZE + 1
        textStyle.fontWeight: FontWeight.W500
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }

        onClicked: {
            profileButtonBar.button1Clicked();
        }
    }
    CustomButton {
        id: button2

        textColor: Color.create(Constants.PROFILE_BUTTON_TEXT_COLOR)

        minHeight:       conMan.source.getPropertyByName("defaultButtonHeight")
        preferredHeight: conMan.source.getPropertyByName("defaultButtonHeight")
        maxHeight:       conMan.source.getPropertyByName("defaultButtonHeight")

        leftMargin: conMan.source.getPropertyByName("defaultSmallPadding")
        topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        
        bgNormal: "asset:///images/feed/SendButton.amd"
        bgPressed: "asset:///images/feed/SendButtonPressed.amd"

        textOffsetY: -3

        textStyle.color: Color.create(Constants.TIMELINE_PUBLISHER_BAR_TEXT_COLOR)
        textStyle.fontSize: FontSize.PointValue
        textStyle.fontSizeValue: Constants.PUBLISHER_BAR_FONT_SIZE + 1
        textStyle.fontWeight: FontWeight.W500
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
        
        onClicked: {
            profileButtonBar.button2Clicked();
        }
    }
}