import bb.cascades 1.0
import "../divebar"
import "../.."
import "../navigation"

DivebarListItem {
    id: root
    
    property bool isFavourite: false
    property variant __data: null
    
    imageCount: 0

    signal unpinClicked(variant data);

    attachedObjects: [
        ConstantsManager { id: conMan },
        Container {
            id: favButton
            layout: DockLayout { }
            verticalAlignment: VerticalAlignment.Fill
            leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            ImageView {
                visible: !isFavourite
                verticalAlignment: VerticalAlignment.Center
                horizontalAlignment: HorizontalAlignment.Center
                preferredWidth: conMan.source.getPropertyByName("chatFavouritesPinIconSize")
                preferredHeight: conMan.source.getPropertyByName("chatFavouritesPinIconSize")
                scalingMethod: ScalingMethod.AspectFit
                imageSource: "asset:///images/favourites/add_normal.png"
            }
            ImageView { id: unpinIcon
                visible: isFavourite
                verticalAlignment: VerticalAlignment.Center
                horizontalAlignment: HorizontalAlignment.Center
                preferredWidth: conMan.source.getPropertyByName("chatFavouritesPinIconSize")
                preferredHeight: conMan.source.getPropertyByName("chatFavouritesPinIconSize")
                scalingMethod: ScalingMethod.AspectFit
                rotationZ: 0
                pivotY: -3 // This makes sure when we rotate the image it will rotate as if the shadow is not there.
                imageSource: "asset:///images/favourites/remove_normal.png"
            }
            
            onCreationCompleted: {
                compatibilityManager.setFocusable(favButton, true);
                compatibilityManager.setNavigationRightAllowed(favButton, false);
            }
            
            gestureHandlers: [
                TapHandler {
                    onTapped: {
                        if (!isFavourite) {
                            unpinIcon.rotationZ = 0;
                            isFavourite = true;
                        } else {
                            if (unpinIcon.rotationZ != -90) {
                                unpinIcon.rotationZ = -90;
                                compatibilityManager.setNavigationRightAllowed(favButton, true);
                            } else {
                                unpinIcon.rotationZ = 0;
                            }
                        }
                    }
                }
            ]
        }
    ]
    onCreationCompleted: {
        insert(0, favButton);
        compatibilityManager.setFocusable(root, false);
    }
    
    onUnpinClicked: {
        //After 'Unpin' is selected, focus returns to the Pin (+) button to prevent focus from being lost when the Unpin button disappears
        favButton.requestFocus();
    }
    
    BarButton {
        id: unpinButton
        
        visible: unpinIcon.rotationZ != 0
        topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        leftPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        rightPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        verticalAlignment: VerticalAlignment.Center
        
        title: qsTrId("unpin")
        bgNormal: "asset:///images/favourites/unpin_normal.amd"
        bgPressed: "asset:///images/favourites/unpin_pressed.amd"
        onClicked: {
            unpinIcon.rotationZ = 0;
            isFavourite = false;
            unpinClicked(__data);
        }
        
        onCreationCompleted: {
            compatibilityManager.setFocusable(unpinButton, true);                   
        }
    }
}
