import bb.cascades 1.0
import "../constants.js" as Constants
import "controls"
import "../a11y"
import ".."

Container { id: bubble
    property alias arrowOffset: topArrow.translationX

    property string title: "Messages"
    
    signal composeMessageButtonClicked
    signal backKeyClicked

    function setContainer(container) {
        if (mainContainer.count() == 0){
           mainContainer.add(container);
        }else{
           mainContainer.replace(0,container);
        }
    }
    
    //when showing the compose button, we need to make sure to explicitly define the navigation down
    //to focus on the compose button vs the list (which is the default)
    function showComposeMessageButton(component) {
        composeMessageButton.setVisible(true);
        compatibilityManager.setNavigationDown(component, composeMessageImage);
    }
    
    //when we aren't showing the compose button, we also need to be sure that the navigation
    //down is sent to the list. Note we do actually need to explicitly define this (even though it's the default action)
    //because one bubble is shared for all of the QV panels, and whether it's showing or not is determined
    //as the panel is opened
    function hideComposeMessageButton(component) {
        composeMessageButton.setVisible(false);
        compatibilityManager.setNavigationDown(component, bubble);
    }
    
    attachedObjects: ConstantsManager{ id: conMan } 
    
    
    layout: DockLayout {}
    
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    
    onCreationCompleted: {
        compatibilityManager.emitSignalOnBackKey(bubble);
        compatibilityManager.setNavigationLeftAllowed(bubble, false);
        compatibilityManager.setNavigationRightAllowed(bubble, false);
        compatibilityManager.setNavigationDownAllowed(bubble, false);
    }
    
    Container { id: titleBar
        topPadding: conMan.source.getPropertyByName("bubbleArrowHeight") - conMan.source.getPropertyByName("bubbleArrowTitleGapOffset")
        layout: DockLayout{}
        
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        
        ImageView {
            imageSource: "asset:///images/popover/PopoverPortrait.amd"
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
        }
        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            topPadding: conMan.source.getPropertyByName("bubbleLabelTopPadding")
            Label {
                text: bubble.title
                horizontalAlignment: HorizontalAlignment.Fill
                textStyle.textAlign: TextAlign.Center
                textStyle.fontWeight: FontWeight.W500
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 8
                textStyle.color: Color.create("#ffffff")
            }
        }
        
        Container {
            topPadding: conMan.source.getPropertyByName("bubbleBorderTopPadding")
            
            bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            
            layout: DockLayout{}
            
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            
            overlapTouchPolicy: OverlapTouchPolicy.Allow
                 
            Container {
                id: mainContainer
                background: Color.White
                verticalAlignment: VerticalAlignment.Fill
                horizontalAlignment: HorizontalAlignment.Fill
            }

            ImageView {
                touchPropagationMode: TouchPropagationMode.None
                imageSource: "asset:///images/popover/PopoverContentBorder.amd"
                verticalAlignment: VerticalAlignment.Fill
                horizontalAlignment: HorizontalAlignment.Fill
            }
        }

        Container {
            id: composeMessageButton
            topPadding: conMan.source.getPropertyByName("bubbleComposeMessagePadding")
            rightPadding: conMan.source.getPropertyByName("bubbleComposeMessagePadding")
            horizontalAlignment: HorizontalAlignment.Right
            
            A11yImageButton {
                id: composeMessageImage
                objectName: "composeMessageImage"
                a11yName: qsTrId("newmessage_button_screenreader_name")
                defaultImageSource: "asset:///images/popover/navBarComposeIcon.png"
                pressedImageSource: "asset:///images/popover/navBarComposeIcon_pressed.png"
                imageWidth: conMan.source.getPropertyByName("bubbleComposeIconSize")
                imageHeight: conMan.source.getPropertyByName("bubbleComposeIconSize")
                onClicked: {
                    bubble.composeMessageButtonClicked();
                }
            }

        }
    }
    Container { id: topEdge
        leftPadding: conMan.source.getPropertyByName("bubblePopOverTopCornerPadding")
        rightPadding: conMan.source.getPropertyByName("bubblePopOverTopCornerPadding")
        topPadding: conMan.source.getPropertyByName("bubbleArrowHeight") - conMan.source.getPropertyByName("bubbleArrowTitleGapOffset")
        
        horizontalAlignment: HorizontalAlignment.Fill

        ImageView {
            imageSource: "asset:///images/popover/PopoverPortraitTopTile.png"
            preferredHeight: conMan.source.getPropertyByName("bubbleTopEdgeHeight")
            horizontalAlignment: HorizontalAlignment.Fill
        }
    }
    Container { id: topArrow
        horizontalAlignment: HorizontalAlignment.Center
        
        ImageView {
            objectName: "bubbleTopArrowImageView"
            imageSource: "asset:///images/popover/PopoverPortraitArrow.png"
            preferredWidth: conMan.source.getPropertyByName("bubbleArrowWidth")
            preferredHeight: conMan.source.getPropertyByName("bubbleArrowHeight")
        }
        
        attachedObjects: [
            ImplicitAnimationController {
                enabled: false
                propertyName: "translationX"
            }
        ]
    }
}
