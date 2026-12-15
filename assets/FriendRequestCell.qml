import bb.cascades 1.0
import "qml/controls"
import "constants.js" as Constants

Container {
    id: friendRequest

    property int index: -1        
    property alias fromName: fromNameLabel.text

    property bool userResponded: false
    property alias confirmText: confirmTextLabel.text
    
    signal friendResponseClicked(int index, bool confirm);
    
    attachedObjects: ConstantsManager { id: conMan }

    layout: StackLayout {
    }

    background: !userResponded ? Color.White : Color.create(Constants.BUBBLE_CELL_BACKGROUND_ACTIVE)
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    Container { id: topDivider
        topMargin: 0
        minHeight: 1
        preferredHeight: 1
        maxHeight: 1
        
        horizontalAlignment: HorizontalAlignment.Fill
        background: Color.create(Constants.LIST_DIVIDER_COLOR)
    }
    
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }

        ImageView { objectName: "fromImage"
            imageSource: "asset:///images/personHuge.png"

            minWidth:        conMan.source.getPropertyByName("defaultElaborateItemHeight")
            preferredWidth:  conMan.source.getPropertyByName("defaultElaborateItemHeight")
            maxWidth:        conMan.source.getPropertyByName("defaultElaborateItemHeight")
            minHeight:       conMan.source.getPropertyByName("defaultElaborateItemHeight")
            preferredHeight: conMan.source.getPropertyByName("defaultElaborateItemHeight")
            maxHeight:       conMan.source.getPropertyByName("defaultElaborateItemHeight")
            
            scalingMethod: ScalingMethod.AspectFill
            rightMargin: 15
        }
        
        Container {id: messageContainer
            minHeight:       conMan.source.getPropertyByName("defaultElaborateItemHeight")
            preferredHeight: conMan.source.getPropertyByName("defaultElaborateItemHeight")
            maxHeight:       conMan.source.getPropertyByName("defaultElaborateItemHeight")
            topPadding: 5
            leftPadding: 5
            bottomPadding: 10

            layout: StackLayout {}
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            
            Container {
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1.0
                }

                Label {
                    id: fromNameLabel
                    text: "{ FROM NAME }"
                    verticalAlignment: VerticalAlignment.Top
                    horizontalAlignment: HorizontalAlignment.Fill

                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: conMan.source.getPropertyByName("friendRequestFontSizeValue")
                    textStyle.fontWeight: FontWeight.W500
                }
            }

            Container {
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1.0
                }

                layout: DockLayout {}
                topMargin: 0
                
	            Container {
	                id: textContainer
	                visible: friendRequest.userResponded
	                
	                layout: DockLayout {
	                }
	                
	                horizontalAlignment: HorizontalAlignment.Fill
	                verticalAlignment: VerticalAlignment.Fill
	
	                bottomMargin: 0
	
	                Label { id: confirmTextLabel
	                    verticalAlignment: VerticalAlignment.Center
	
	                    text: "{Confirm Text}"
	                    textStyle.fontSize: FontSize.PointValue
	                    textStyle.fontSizeValue: 7
	                    textStyle.fontWeight: FontWeight.W500
	                }
	            }
	
	            Container {
	                id: btnContainer
	                visible: !friendRequest.userResponded

	                layout: StackLayout {
	                    orientation: LayoutOrientation.LeftToRight
	                }
	                
	                topMargin: 0
	
	                CustomButton {
	                    title: qsTrId("confirm")

	                    preferredHeight: 70
	                    preferredWidth: 210
	                    rightMargin: 18
                        textFontSizeValue: 7

	                    verticalAlignment: VerticalAlignment.Center
	                    
	                    bgNormal: "asset:///images/button_primary.amd"
	                    bgPressed: "asset:///images/button_primary_pressed.amd"
	
	                    onClicked: {
	                        friendRequest.friendResponseClicked(friendRequest.index, true);
	                    }
	                }

	                CustomButton {
	                    title: qsTrId("not_now")
	                    preferredHeight: 70
	                    preferredWidth: 210
                        textFontSizeValue: 7
	                    verticalAlignment: VerticalAlignment.Center
	
	                    bgNormal: "asset:///images/button_secondary.amd"
	                    bgPressed: "asset:///images/button_secondary_pressed.amd"
	                    
	                    onClicked: {
                            friendRequest.friendResponseClicked(friendRequest.index, false);
                        }
	                }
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