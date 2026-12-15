import bb.cascades 1.0
import "../../.."
import "../../controls"
import "../../../constants.js" as Constants

Container { id: root
    attachedObjects: [
        ConstantsManager { id: conMan },
        ImagePaintDefinition {
            id: backgroundImage
            imageSource: "asset:///images/pages/page-action-buttons.amd"
        },
        ImagePaintDefinition {
            id: highlightImage
            imageSource: "asset:///images/pages/page-action-buttons-active.amd"
        },
        ImagePaintDefinition {
            id: separator
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Separator_Top_angora.png"
        }
    ]
    
    property alias button1Name: button1Label.text
    property alias button1ImageSource: button1Image.imageSource
    
    property alias button2Name: button2Label.text
    property alias button2ImageSource: button2Image.imageSource
    
    signal button1Clicked
    signal button2Clicked
    
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    
    background: backgroundImage.imagePaint
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    
    Container { id: button1
        property bool pressed
        
        verticalAlignment: VerticalAlignment.Fill
        background: pressed ? highlightImage.imagePaint : null
        
        layout: DockLayout {}
        
        onCreationCompleted: {
            compatibilityManager.setFocusable(button1, true);
        }
        
        Container {
            horizontalAlignment: HorizontalAlignment.Center
            verticalAlignment: VerticalAlignment.Center
            
            layout: StackLayout { orientation: LayoutOrientation.LeftToRight }
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
            
            ImageView { id: button1Image
                visible: imageSource.toString().length > 0
                horizontalAlignment: HorizontalAlignment.Center
                verticalAlignment: VerticalAlignment.Center
                preferredWidth: conMan.source.getPropertyByName("threadInfoActionIconSize")
                preferredHeight: conMan.source.getPropertyByName("threadInfoActionIconSize")
                rightMargin: button1Image.imageSource.toString().length > 0 ? 0 : conMan.source.getPropertyByName("defaultMediumPadding")
                
                scalingMethod: ScalingMethod.AspectFit
            }
            Label { id: button1Label
                topMargin: 0
                verticalAlignment: VerticalAlignment.Center
                
                textStyle {
                    fontSize: FontSize.PointValue
                    fontSizeValue: 7
                    fontWeight: FontWeight.W500
                    color: Color.create("#566073")
                }
            }
        }
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }
        
        gestureHandlers : TapHandler {
            onTapped: root.button1Clicked();
        }
        
        onTouch: {
            if (event.isDown()) {
                pressed = true;
            } else if (event.isUp() || event.isCancel()) {
                pressed = false;
            }
        }
    }
    
    Container {
        layoutProperties: StackLayoutProperties {spaceQuota: -1}
        visible: button2.visible
        opacity: !button2.pressed && !button1.pressed ? 1.0 : 0.0
        verticalAlignment: VerticalAlignment.Fill
        minWidth: 2; maxWidth: 2
        topPadding: 5; bottomPadding: 5
        layout: DockLayout {}
        Container {
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            background: separator.imagePaint
        }
    }
    
    Container { id: button2 
        visible: button2Label.text.length > 0 || button2Image.imageSource.toString().length > 0

        property bool pressed
        
        verticalAlignment: VerticalAlignment.Fill
        background: pressed ? highlightImage.imagePaint : null
        
        layout: DockLayout {}
        
        onCreationCompleted: {
            compatibilityManager.setFocusable(button2, true);
        }
        
        Container {
            horizontalAlignment: HorizontalAlignment.Center
            verticalAlignment: VerticalAlignment.Center
            
            layout: StackLayout { orientation: LayoutOrientation.LeftToRight }
            preferredHeight: conMan.source.getPropertyByName("publisherBarHeight")
            
            ImageView { id: button2Image
                visible: imageSource.toString().length > 0
                horizontalAlignment: HorizontalAlignment.Center
                verticalAlignment: VerticalAlignment.Center
                preferredWidth: conMan.source.getPropertyByName("threadInfoActionIconSize")
                preferredHeight: conMan.source.getPropertyByName("threadInfoActionIconSize")
                rightMargin: button2Image.imageSource.toString().length ? 0 : conMan.source.getPropertyByName("defaultMediumPadding")

                scalingMethod: ScalingMethod.AspectFit
            }
            Label { id: button2Label
                topMargin: 0
                horizontalAlignment: HorizontalAlignment.Center
                verticalAlignment: VerticalAlignment.Center
                textStyle {
                    fontSize: FontSize.PointValue
                    fontSizeValue: 7
                    fontWeight: FontWeight.W500
                    color: Color.create("#566073")
                }
            }
        }
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }
        
        gestureHandlers : TapHandler {
            onTapped: root.button2Clicked();
        }
        
        onTouch: {
            if (event.isDown()) {
                pressed = true;
            } else if (event.isUp() || event.isCancel()) {
                pressed = false;
            }
        }
    }
}
