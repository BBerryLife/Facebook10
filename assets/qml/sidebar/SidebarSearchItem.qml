import bb.cascades 1.0
import "../.."
import "../controls"

CustomContainer { id: root
    property int indexPath: -1

    property alias title: titleView.text
    property alias subtext: subTextView.text
    
    attachedObjects: ConstantsManager { id: conMan }

    signal rightImageClicked(int indexPath);

    layout: DockLayout {}
    
    minHeight:       conMan.source.getPropertyByName("sidebarItemHeight")
    preferredHeight: conMan.source.getPropertyByName("sidebarItemHeight")
    maxHeight:       conMan.source.getPropertyByName("sidebarItemHeight")
    
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    
    ImageView {
        id: backgroundImageView
        imageSource: root.isClicked ? "asset:///images/navCellBackgroundSelected.png" : "asset:///images/navCellBackground.png"
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
    }
    
    Container {
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        ImageView { objectName: "imageView"
            preferredWidth:  conMan.source.getPropertyByName("sidebarItemHeight")
            preferredHeight: conMan.source.getPropertyByName("sidebarItemHeight")
            rightMargin: conMan.source.getPropertyByName("sidebarItemIconSideMargin")
                
            scalingMethod: ScalingMethod.AspectFill
        }
        Container {
        	layoutProperties: StackLayoutProperties {
            	spaceQuota: 1
            }
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Fill
            layout: StackLayout {
                orientation: LayoutOrientation.TopToBottom
            }
            CustomLabel { id: titleView
                text: "Title"
                textColor: Color.create("#c4ccda")
                shadowColor: Color.create("#000000")
                shadowOffset: 1
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: conMan.source.getPropertyByName("sidebarItemFontSizeValue")
                textStyle.fontWeight: FontWeight.W500
            }
            CustomLabel { id: subTextView
                visible: text.length > 0
                text: "Subtext"
                textColor: Color.create("#979797")
                shadowColor: Color.create("#000000")
                shadowOffset: 1
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: conMan.source.getPropertyByName("sidebarSearchItemSecondaryTextFontSizeValue")
            }
        }
	    Container {
	        horizontalAlignment: HorizontalAlignment.Right
	        verticalAlignment: VerticalAlignment.Center
	        rightPadding: 20
	        ImageButton {
	            id: rightImageButton
	            objectName: "rightImageButton"

	            minHeight: 54
	            maxHeight: 54
	            minWidth: 52
	            maxWidth: 52

	            onClicked:{
	                rightImageClicked(indexPath);
	            }
	        }
            onCreationCompleted: {
                compatibilityManager.setFocusable(rightImageButton, true)
                compatibilityManager.setNavigationLeft(rightImageButton, root)
                compatibilityManager.setNavigationUp(rightImageButton, root)
                compatibilityManager.setNavigationDown(rightImageButton, root)
            }
	    }
    }
    
}

