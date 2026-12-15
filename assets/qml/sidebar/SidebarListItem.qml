import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../.."
import "../controls"
import "../../a11y"

Container { id: root
    signal gearClicked
    signal setFocusToNewsFeed
    
    property alias badgeCount: badgeCountLabel.text
    property alias gearVisible: gearContainer.visible
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        A11yLoader { id: a11yLoader }
    ]

    function setText(title) {
        titleView.text = title;
    }
    
    function setIsExpandable(expandable) {
        // does nothing, only here to avoid warning and be comp
    }
    
    layout: DockLayout {
    }

    onCreationCompleted: {
//        testLookAndFeel();
        if (infoContainer.accessibility !== undefined) {
            infoContainer.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11yListItem.qml", infoContainer);
        }
    }

    onSetFocusToNewsFeed: {
        if(gearVisible) {
            root.requestFocus();
        }
    }
    
    minHeight:       conMan.source.getPropertyByName("sidebarItemHeight")
    preferredHeight: conMan.source.getPropertyByName("sidebarItemHeight")
    maxHeight:       conMan.source.getPropertyByName("sidebarItemHeight")
 
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
         
    ImageView { id: backgroundImageView
        imageSource: "asset:///images/navCellBackground.png"

        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill        
    }

    Container { id: infoContainer
        property alias a11yName: titleView.text
        property string a11yDescription: ""

        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        
        leftPadding: conMan.source.getPropertyByName("sidebarItemIconSideMargin")
        rightPadding: 30
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        ImageView { objectName: "imageView"
            imageSource: "asset:///images/sidebar/newsfeedButton.png"
            
            minWidth:        conMan.source.getPropertyByName("sidebarItemIconSize")
            preferredWidth:  conMan.source.getPropertyByName("sidebarItemIconSize")
            maxWidth:        conMan.source.getPropertyByName("sidebarItemIconSize")
            minHeight:       conMan.source.getPropertyByName("sidebarItemIconSize")
            preferredHeight: conMan.source.getPropertyByName("sidebarItemIconSize")
            maxHeight:       conMan.source.getPropertyByName("sidebarItemIconSize")

            rightMargin: conMan.source.getPropertyByName("sidebarItemIconSideMargin")

            verticalAlignment: VerticalAlignment.Center
            scalingMethod: ScalingMethod.AspectFill
        }
        
        CustomLabel {
            id: titleView
            text: "Title"
            verticalAlignment: VerticalAlignment.Center
            leftMargin: 0
            
            maxWidth: Qt.sideBarWidth
            
            textColor: Color.create("#c4ccda")
            shadowColor: Color.create("#000000")
            shadowOffset: 1
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: conMan.source.getPropertyByName("sidebarItemFontSizeValue")
            
            layoutProperties: StackLayoutProperties {
            	spaceQuota: 1.0                
            }
            
            bottomPadding: 5
        }
    
        Container {
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Right
            
            background: backImage.imagePaint
            visible: false
            
            leftMargin: 20
            
            attachedObjects: [
                ImagePaintDefinition {
                    id: backImage
                    repeatPattern: RepeatPattern.Fill
                    imageSource: "asset:///images/sidebar/FBMenuBadgeBackground.amd"
                }
            ]
            
            Container {
	            leftPadding: 18
	            rightPadding: 14
	            topPadding:3
	            bottomPadding: 8
	            
	            Label {
					id: badgeCountLabel
                    textStyle.color: Color.create("#c4ccda")
                    textStyle.fontWeight: FontWeight.W500
	            }
            }
        }
        
        onTouch: {
            if (event.isDown()) {
                backgroundImageView.imageSource = "asset:///images/navCellBackgroundSelected.png"
            } else if (event.isUp()) {
                backgroundImageView.imageSource = "asset:///images/navCellBackground.png"
            } else if (event.isCancel()) {
                backgroundImageView.imageSource = "asset:///images/navCellBackground.png"
            }
        }
    }
    
    Container { id: gearContainer
        objectName: "gearContainer"
        horizontalAlignment: HorizontalAlignment.Right
        verticalAlignment: VerticalAlignment.Center
        rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        
        A11yImageButton { id: gear
            objectName: "sidebarSettingsIcon"
            imageWidth: conMan.source.getPropertyByName("sidebarItemGearIconSize")
            imageHeight: conMan.source.getPropertyByName("sidebarItemGearIconSize")
            a11yName: qsTrId("newsfeed_sort_order_options_screenreader_name")
            defaultImageSource: "asset:///images/sidebar/FBBookmarkSettings.png"
            pressedImageSource: "asset:///images/sidebar/FBBookmarkSettings.png"
            
            onClicked: {
                root.gearClicked();
            }
        }
        
        onCreationCompleted: {
            compatibilityManager.setFocusable(gearContainer, true)
            compatibilityManager.setNavigationLeft(gearContainer, root)
            compatibilityManager.setNavigationUp(gearContainer, root)
            compatibilityManager.setNavigationDown(gearContainer, root)            
        }
    }
}
