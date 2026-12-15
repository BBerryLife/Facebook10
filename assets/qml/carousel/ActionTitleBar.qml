import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../../constants.js" as Constants
import "../controls"
import "../.."

Container { id: root
    property alias title: titleLabel.text
    property alias backButtonVisible: backButton.visible
    property int titleFontSize: Constants.LIKES_DETAIL_FONT_SIZE + 1

    property variant keyboardBpsHandler : KeyboardBpsEventHandler {
        id: keyboard
        
        onKeyboardHidden: {
            root.isKeyboardShown = false;
        }
        onKeyboardShown: {
            root.isKeyboardShown = true;
        }
    }

    property bool isKeyboardShown: true
    property bool isPortrait: true;

    visible: root.isPortrait || !root.isKeyboardShown

    signal doneClicked
    signal backClicked
    
    function setFocusToDoneButton() {
        compatibilityManager.setFocusable(doneButton,true);
        doneButton.requestFocus();
    }
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    layout: DockLayout {}

    minHeight:       conMan.source.getPropertyByName("carouselBubbleTitleBarHeight")
    preferredHeight: conMan.source.getPropertyByName("carouselBubbleTitleBarHeight")
    maxHeight:       conMan.source.getPropertyByName("carouselBubbleTitleBarHeight")

    attachedObjects: [
        ConstantsManager { id: conMan },
        OrientationHandler {
            id: handler
            onOrientationChanged: {
                updatePaddings();
            }
            
            onCreationCompleted: {
                updatePaddings();
            }
            
            function updatePaddings() {
                // can update the UI after the orientation changed
                if (handler.orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.isPortrait = true;
                } else if (handler.orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.isPortrait = false;
                }
            }
        }
    ]

    Container {
        verticalAlignment: VerticalAlignment.Center
        
	    layout: StackLayout {
	        orientation: LayoutOrientation.LeftToRight
	    }
	    
	    Container{
	        verticalAlignment: VerticalAlignment.Center
	        horizontalAlignment: HorizontalAlignment.Left
	        layoutProperties: StackLayoutProperties{
	            spaceQuota: 1.0            
	        }
	        CustomButton {
	            id: backButton
	            bgNormal: "asset:///images/feed/SendButton.amd"
	            bgPressed: "asset:///images/feed/SendButtonPressed.amd"
	            
	            textColor: Color.Black;
	            textStyle.fontWeight: FontWeight.W500
	            textStyle.fontSize: FontSize.PointValue
	            textStyle.fontSizeValue: Constants.COMMENT_BUBBLE_ACTION_BUTTON_FONT_SIZE
	            
	            paddingLeft: 30
	            paddingRight: 30
	            paddingTop: 20
	            paddingBottom: 20
	            
	            title: qsTrId("back__generic_nav_bar_back_button")
	            onClicked: {
	                root.backClicked();
	            }

                onCreationCompleted: {
                    compatibilityManager.setNavigationLeftAllowed(backButton,false);
                    compatibilityManager.setNavigationUpAllowed(backButton,false);
                }

                onVisibleChanged: {
                    if(!backButtonVisible) {
                        compatibilityManager.setNavigationLeftAllowed(doneButton,false);
                    } else {
                        compatibilityManager.setNavigationLeftAllowed(doneButton,true);
                    }
                }
	        }
	    }
	    
	    Container{
	        verticalAlignment: VerticalAlignment.Center
	        horizontalAlignment: HorizontalAlignment.Center
	        
	        layoutProperties: StackLayoutProperties{
	            spaceQuota: 2.0            
	        }
	        
	        Label {
	            id: titleLabel
	            text: "Test"
	            
	            verticalAlignment: VerticalAlignment.Center
	            horizontalAlignment: HorizontalAlignment.Center
	            
	            textStyle.color: Color.Black
	            textStyle.fontWeight: FontWeight.W500        
	            textStyle.fontSize: FontSize.PointValue
	            textStyle.fontSizeValue: root.titleFontSize
	        }
	    }
	    
	    
	    Container{
	        verticalAlignment: VerticalAlignment.Center
	        horizontalAlignment: HorizontalAlignment.Right
	        
	        layoutProperties: StackLayoutProperties{
	            spaceQuota: 1.0            
	        }

	        CustomButton {
	            id: doneButton
	            verticalAlignment: VerticalAlignment.Center
	            horizontalAlignment: HorizontalAlignment.Right
	            title: qsTrId("done_title_for_generic_done_button_that_dismisses_a_view_this_needs_to_be_a_short_string_to_avoid_truncation_1")
	            
	            textColor: Color.Black;
	            textStyle.fontWeight: FontWeight.W500
	            textStyle.fontSize: FontSize.PointValue
	            textStyle.fontSizeValue: Constants.COMMENT_BUBBLE_ACTION_BUTTON_FONT_SIZE
	            
	            bgNormal: "asset:///images/feed/SendButton.amd"
	            bgPressed: "asset:///images/feed/SendButtonPressed.amd"
	            
	            paddingLeft: 30
	            paddingRight: 30
	            paddingTop: 20
	            paddingBottom: 20
	        
	            textOffsetY: -2
	            
	            onClicked: {
	                root.doneClicked();
	            }

                onCreationCompleted: {
                    compatibilityManager.setNavigationRightAllowed(doneButton,false);
                    compatibilityManager.setNavigationUpAllowed(doneButton,false);
                }
	        }
	    }
    }
    
    Container {
        id: divider

        preferredHeight: 1
        minHeight: 1
        maxHeight: 1

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Bottom
        
        background: Color.create(Constants.LIST_DIVIDER_COLOR)
    }
}
