import bb.cascades 1.0
import "../../constants.js" as Constants
import "../controls"
import "../.."

CustomContainer {
    id: menuItem

    property int index: -1
    property alias name: nameLabel.text
    property int type: -1
    
    signal itemClicked(int index)

    onClicked: {
        itemClicked(index);
    }

//	onCreationCompleted: {
//	    name = "Followers"
//	    type = 2;
//	}
	
    onTypeChanged: {
        if (type == 0) {
            addTriPaneImageView();
        } else if (type == 1) {
            addProfileFaceMash();
        } else if (type == 2) {
            addBackgroundView();
        }
    }
    
    function addTriPaneImageView() {
        var imageView = triPaneImageViewComponent.createObject(componentContainer);
        componentContainer.insert(0,imageView);
    }

    function addProfileFaceMash() {
        var faceMash = faceMashComponent.createObject(componentContainer);
        componentContainer.insert(0,faceMash);
    }

	function addBackgroundView() {
        var bgView = backgroundViewComponent.createObject(componentContainer);
        componentContainer.insert(0, bgView);
	}

    minWidth:       conMan.source.getPropertyByName("profileMenuItemWidth")
    preferredWidth: conMan.source.getPropertyByName("profileMenuItemWidth")
    maxWidth:       conMan.source.getPropertyByName("profileMenuItemWidth")
    bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")

    Container {
        id: itemContainer

        layout: DockLayout {
        }

        horizontalAlignment: HorizontalAlignment.Fill

        minHeight: conMan.source.getPropertyByName("profileMenuItemImageHeight")
        preferredHeight: conMan.source.getPropertyByName("profileMenuItemImageHeight")
        maxHeight: conMan.source.getPropertyByName("profileMenuItemImageHeight")

        ImageView {
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            
            imageSource: "asset:///images/feed/PhotoStretchableShadow.amd"
            scalingMethod: ScalingMethod.Fill
            
            opacity: 2.0
        }

        Container { id: componentContainer
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            
            leftPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
            topPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
            rightPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
            bottomPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
            
            layout: DockLayout {}
            
	        Container {
	            id: highlight
	            
	            verticalAlignment: VerticalAlignment.Fill
	            horizontalAlignment: HorizontalAlignment.Fill
	            background: Color.Black
	            
	            opacity: menuItem.isClicked ? 0.3 : 0.0
	        }
        }
    }

    Label {
        id: nameLabel
        horizontalAlignment: HorizontalAlignment.Center
        topMargin: conMan.source.getPropertyByName("defaultXSmallPadding")
        textStyle.base: horizontalScrollMenuStyle.style
    }

    attachedObjects: [
        ConstantsManager { id: conMan },
        TextStyleDefinition {
            id: horizontalScrollMenuStyle
            fontWeight: FontWeight.W500
            fontSize: FontSize.PointValue
            fontSizeValue: Constants.PROFILE_HEADER_FONT_SIZE
            color: Color.create(Constants.PROFILE_HEADER_FONT_COLOR)
        },
        ComponentDefinition {
            id: triPaneImageViewComponent
            content: TriPaneImageView {
                id: triPaneImageView
                objectName: "triPaneImageView"
            
                background: Color.Transparent
            }
        },
        ComponentDefinition {
            id: faceMashComponent
            content: ProfileFacemash {
                id: profileFacemash
                objectName: "profileFacemash"
                
                background: Color.Transparent
            }
        },
        ComponentDefinition {
            id: backgroundViewComponent
            content: ProfileBackgroundView {
                id: backgroundView
                objectName: "backgroundView"
                
                background: Color.Transparent
            }
        }
    ]
}

