import bb.cascades 1.0
import com.facebook.bb10 1.0

import "../constants.js" as Constants
import "navigation"
import "feed"
import ".."

Container {
    property int state : 1
    property alias friendCount: friendJewel.count
    property alias messageCount: messageJewel.count
    property alias notificationCount: notificationJewel.count
    property alias contentVisibility : contentContainer.visible;
    
    function setContent(content, time) {
        contentLabel.text = content;
        contentVisibility = content.length > 0;
        timeLabel.text = time
    }
    
    layout: DockLayout {}
    
    background: Color.create("#3b5998")
    Container {
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Center
        leftPadding: 20
        rightPadding: 20
        visible: state == 0
        ImageView {
            imageSource: "asset:///images/login/logo.png"
            scalingMethod: ScalingMethod.AspectFit
        }   
    }
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        visible: state == 1
        Container{
            topPadding: 5
            bottomPadding: 5

            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            layoutProperties: StackLayoutProperties {
                spaceQuota: -1
            }
            
            clipContentToBounds: false
            horizontalAlignment: HorizontalAlignment.Center
            Jewel { id: friendJewel
                a11yName: qsTrId("friend_button_screenreader_name")

                onSource: "asset:///images/navigation/jewel_friends_on.png"
                offSource: "asset:///images/navigation/jewel_friends_off.png"
                
                iconSize: conMan.source.getPropertyByName("liveTileJewelSize")
                sidePadding: 0
                badgeTranslationY: conMan.source.getPropertyByName("jewelBadgeTranslationY")
                badgeFontSize: 4
            }
            Jewel { id: messageJewel
                a11yName: qsTrId("message_button_screenreader_name")
                
                onSource: "asset:///images/navigation/jewel_messages_on.png"
                offSource: "asset:///images/navigation/jewel_messages_off.png"
                
                iconSize: conMan.source.getPropertyByName("liveTileJewelSize")
                sidePadding: 0
                badgeTranslationY: conMan.source.getPropertyByName("jewelBadgeTranslationY")
                
                leftMargin: 15
                rightMargin: 15
                
                badgeFontSize: 4
            }
            Jewel { id: notificationJewel
                a11yName: qsTrId("notification_button_screenreader_name")
                
                onSource: "asset:///images/navigation/jewel_notifications_on.png"
                offSource: "asset:///images/navigation/jewel_notifications_off.png"
                
                iconSize: conMan.source.getPropertyByName("liveTileJewelSize")
                sidePadding: 0
                badgeTranslationY: conMan.source.getPropertyByName("jewelBadgeTranslationY")
                badgeFontSize: 4
            }
        }
        
        Container {
            visible: contentLabel.text.length == 0
            leftPadding: 20
            rightPadding: 20
            horizontalAlignment: HorizontalAlignment.Fill
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            layout: DockLayout {}
            ImageView {
                horizontalAlignment: HorizontalAlignment.Center
                verticalAlignment: VerticalAlignment.Center
                imageSource: "asset:///images/login/logo.png"
                scalingMethod: ScalingMethod.AspectFit
            }
        }

        Container { id: contentContainer
            background: Color.White
            visible: contentLabel.text.length > 0
            horizontalAlignment: HorizontalAlignment.Fill
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            leftPadding: 10
            rightPadding: 10
            topPadding: 10
            bottomPadding: 10

            Container {
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1.0
                }
                ImageView { objectName: "imageview"; id: imageView   
                    verticalAlignment: VerticalAlignment.Top
                    minHeight: conMan.source.getPropertyByName("liveTileImageSize")
                    maxHeight: conMan.source.getPropertyByName("liveTileImageSize")
                    minWidth: conMan.source.getPropertyByName("liveTileImageSize")
                    maxWidth: conMan.source.getPropertyByName("liveTileImageSize")
                }
                Label { id: contentLabel
                    leftMargin: 10
                    verticalAlignment: VerticalAlignment.Top
                    textStyle.base: notificationTextStyle.style
                    multiline: true
                    textFormat: TextFormat.Html
                }
            }
            Container {
                topMargin: 2
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                ImageView { objectName: "notificationImageView"
                    minWidth:        conMan.source.getPropertyByName("notificationListItemTypeImageHeight")
                    preferredWidth:  conMan.source.getPropertyByName("notificationListItemTypeImageHeight")
                    maxWidth:        conMan.source.getPropertyByName("notificationListItemTypeImageHeight")
                    minHeight:       conMan.source.getPropertyByName("notificationListItemTypeImageHeight")
                    preferredHeight: conMan.source.getPropertyByName("notificationListItemTypeImageHeight")
                    maxHeight:       conMan.source.getPropertyByName("notificationListItemTypeImageHeight")
                    verticalAlignment: VerticalAlignment.Center
                }
                Label { id: timeLabel
                    leftMargin: 8
                    verticalAlignment: VerticalAlignment.Center
                    
                    textStyle.color: Color.Black
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 5
                }
            }
        }
    }

    attachedObjects: [
        ConstantsManager { id: conMan },
        TextStyleDefinition { id: notificationTextStyle
            color: Color.Black
            fontWeight: FontWeight.Normal
            fontSize: FontSize.XXSmall
        },
        DisplayDimensions {id: dd}
    ]
}
