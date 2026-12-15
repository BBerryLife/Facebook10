import bb.cascades 1.0
import "constants.js" as Constants
import "qml/controls"

CustomContainer { id: root
    property alias text: mainLabel.text
    property alias time: timeLabel.text
    
    property bool unread: false
    
    attachedObjects: ConstantsManager { id: conMan }
    
    background: isClicked ? Color.create(Constants.LIST_CELL_BACKGROUND_HIGHLIGHT) : 
                            (unread ? Color.create(Constants.BUBBLE_CELL_BACKGROUND_ACTIVE) : Color.White) 
    
    Container { id: topDivider
        topMargin: 0
        minHeight: 1
        preferredHeight: 1
        maxHeight: 1
        
        horizontalAlignment: HorizontalAlignment.Fill
        background: Color.create(Constants.LIST_DIVIDER_COLOR)
    }
    
    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        ImageView { id: fromImage
            objectName: "fromImage"
            imageSource: "asset:///images/personHuge.png"
            
            minWidth:        conMan.source.getPropertyByName("defaultElaborateItemHeight")
            preferredWidth:  conMan.source.getPropertyByName("defaultElaborateItemHeight")
            maxWidth:        conMan.source.getPropertyByName("defaultElaborateItemHeight")
            minHeight:       conMan.source.getPropertyByName("defaultElaborateItemHeight")
            preferredHeight: conMan.source.getPropertyByName("defaultElaborateItemHeight")
            maxHeight:       conMan.source.getPropertyByName("defaultElaborateItemHeight")

            scalingMethod: ScalingMethod.AspectFill
            verticalAlignment: VerticalAlignment.Fill
        }
        
        Container { id: messageContainer
            layout: DockLayout {}
            
            verticalAlignment: VerticalAlignment.Fill
            
            leftPadding: 6
            topPadding: 3
            rightPadding: 3
            bottomPadding: 5

            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
            
            MultilineLabel { id: mainLabel
                horizontalAlignment: HorizontalAlignment.Fill
                maxLines: 3

				textStyle {
	                color: root.isClicked ? Color.White : Color.create(Constants.DARK_DESCRIPTION_TEXT_COLOR)
	                fontSize: FontSize.PointValue
                    fontSizeValue: conMan.source.getPropertyByName("notificationItemTitleFontSizeValue")
                    lineHeight: conMan.source.getPropertyByName("notificationItemTitleLineHeight")
				}
                
                text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer malesuada mollis magna, quis feugiat nisi cursus id. Proin tempor, turpis laoreet porta dapibus, lectus mi porttitor nulla, id convallis ligula ligula nec libero."
            }

            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Bottom
                
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                
                ImageView { objectName: "typeImage"
                    verticalAlignment: VerticalAlignment.Center
                    minWidth:        conMan.source.getPropertyByName("notificationListItemTypeImageHeight")
                    preferredWidth:  conMan.source.getPropertyByName("notificationListItemTypeImageHeight")
                    maxWidth:        conMan.source.getPropertyByName("notificationListItemTypeImageHeight")
                    minHeight:       conMan.source.getPropertyByName("notificationListItemTypeImageHeight")
                    preferredHeight: conMan.source.getPropertyByName("notificationListItemTypeImageHeight")
                    maxHeight:       conMan.source.getPropertyByName("notificationListItemTypeImageHeight")
                    
                    imageSource: "asset:///images/photoDefault.png"
                }
                
                Label { id: timeLabel
                 	leftMargin: 8
                    verticalAlignment: VerticalAlignment.Center
                    
                    textStyle.color: root.isClicked ? Color.White : Color.create(Constants.SECONDARY_TEXT_COLOR)
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 6
                    
                    text: "Friday at 4:03 PM"
                }
            }
        }
    }

	Container { id: bottomDivider
        topMargin: 0
        minHeight: 1
        preferredHeight: 1
        maxHeight: 1

        horizontalAlignment: HorizontalAlignment.Fill
        background: Color.create(Constants.LIST_DIVIDER_COLOR)
    }
}

