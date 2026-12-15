import bb.cascades 1.0
import "../.."
import "../controls"
import "../feed"

Container {
    id: bar
    objectName: "publisherBar"
    
    property bool publisherBarVisible: true
    
    attachedObjects: [
        ConstantsManager { id: conMan }
    ]
    
    animations: [
        TranslateTransition {
            id: translateDownAnimation
            toY: conMan.source.getPropertyByName("publisherBarHeight")
            easingCurve: StockCurve.CubicInOut
            duration: 500
            onEnded: {
                publisherBarVisible = false;  
            }
        },
        TranslateTransition {
            id: translateUpAnimation
            toY: 0
            easingCurve: StockCurve.CubicInOut
            duration: 500          
            onStarted: {
                publisherBarVisible = true;  
            }
        }
    ]
    
    signal statusClicked
    signal photoClicked
    signal checkInClicked
    
    layout: DockLayout {}
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Bottom
    
    background: Color.Transparent
    clipContentToBounds: false
    onCreationCompleted: {
        compatibilityManager.setFocusable(bar, false);
    } 
    
    function setPublisherBarVisible(visible) {
        if (visible)
            translateUpAnimation.play();
        else
            translateDownAnimation.play();
    }
    
    Container {
        visible:publisherBarVisible
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        CustomButton {
            title: qsTrId("status__button_label_that_opens_up_status_composer")
            textColor: Color.create("#d8ddea")
            shadowColor: Color.Grey
            shadowOffset: 2
            imageWidth: conMan.source.getPropertyByName("publisherBarIconSize")           // aliased to minWidth on the image
            imageHeight: conMan.source.getPropertyByName("publisherBarIconSize")          // aliased to minHeight on the image
            imageTextPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            imageSource: "asset:///images/publisher/publisherBar_Icon_Status@2x.png"
            bgNormal: "asset:///images/navigation/nav_background.png"
            bgPressed: "asset:///images/navigation/nav_background.png"   // TODO: replace with new asset
            
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight");
            textOffsetY: -1
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 7
            textStyle.fontWeight: FontWeight.W500
            
            onClicked: {
                bar.statusClicked();
            }
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
        ImageView {
            imageSource: "asset:///images/publisher/publisherBar_Button_Separator@2x.png"
            leftMargin: 0
            rightMargin: 0
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
        }
        CustomButton {
            title: qsTrId("photo__button_label_for_photo_in_publisher")
            textColor: Color.create("#d8ddea")
            shadowColor: Color.Grey
            shadowOffset: 2
            imageWidth: conMan.source.getPropertyByName("publisherBarIconSize")           // aliased to minWidth on the image
            imageHeight: conMan.source.getPropertyByName("publisherBarIconSize")          // aliased to minHeight on the image
            imageTextPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            imageSource: "asset:///images/publisher/publisherBar_Icon_Photo@2x.png"
            bgNormal: "asset:///images/navigation/nav_background.png"
            bgPressed: "asset:///images/navigation/nav_background.png"     // TODO: replace with new asset
            
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
            textOffsetY: -1
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 7
            textStyle.fontWeight: FontWeight.W500
            
            onClicked: {
                bar.photoClicked();
            }

            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
        ImageView {
            imageSource: "asset:///images/publisher/publisherBar_Button_Separator@2x.png"
            leftMargin: 0
            rightMargin: 0
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
        }
        CustomButton {
            title: qsTrId("check_in__button_label_for_check_in_in_publisher")
            textColor: Color.create("#d8ddea")
            shadowColor: Color.Grey
            shadowOffset: 2
            imageWidth: conMan.source.getPropertyByName("publisherBarIconSize")           // aliased to minWidth on the image
            imageHeight: conMan.source.getPropertyByName("publisherBarIconSize")          // aliased to minHeight on the image
            imageTextPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            imageSource: "asset:///images/publisher/publisherBar_Icon_CheckIn@2x.png"
            bgNormal: "asset:///images/navigation/nav_background.png"
            bgPressed: "asset:///images/navigation/nav_background.png"   // TODO: replace with new asset
            
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
            textOffsetY: -1
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 7
            textStyle.fontWeight: FontWeight.W500
            
            onClicked: {
                bar.checkInClicked();
            }

            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
    }

    Container {
        visible:publisherBarVisible
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Top
        background: imagePaint.imagePaint
        preferredHeight: 6
        translationY: conMan.source.getPropertyByName("publisherBarHeight")
        attachedObjects: [
            ImagePaintDefinition {
                id: imagePaint
                imageSource: "asset:///images/publisher/shadow.png"
                repeatPattern: RepeatPattern.X
            }
        ]
    }

}
