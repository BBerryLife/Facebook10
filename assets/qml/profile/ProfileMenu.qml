import bb.cascades 1.0
import "../../constants.js" as Constants
import "../controls"
import "../.."

ScrollView {
    id: menuScrollView

    scrollViewProperties {
        scrollMode: ScrollMode.Horizontal
    }

    signal itemClicked(int index)

    /*
     *  0: TriPane
     *  1: PhotoFacemash
     *  Anything else: INVALID
     */
    function addItem(name, type) {
        var menuItem = menuItemComponent.createObject(itemsContainer);
        menuItem.name = name;
        menuItem.type = type;
        menuItem.index = itemsContainer.count();
        menuItem.objectName = "menuItem" + menuItem.index

        itemsContainer.add(menuItem);
    }

    attachedObjects: [
        ConstantsManager { id: conMan },
        ComponentDefinition {
            id: menuItemComponent
            content: ProfileMenuItem {
                id: menuItem
                property int index: -1

                leftMargin: conMan.source.getPropertyByName("defaultSmallPadding")
                rightMargin: conMan.source.getPropertyByName("defaultSmallPadding")

                onItemClicked: {
                    menuScrollView.itemClicked(index);
                }
            }
        }
    ]

    Container {
        id: itemsContainer

        background: Color.Transparent
        
        leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")

        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }

        attachedObjects: [
            TextStyleDefinition {
                id: horizontalScrollMenuStyle
                fontWeight: FontWeight.W500
                fontSize: FontSize.PointValue
                fontSizeValue: Constants.PROFILE_HEADER_FONT_SIZE
                color: Color.create(Constants.PROFILE_HEADER_FONT_COLOR)
            }
        ]
    }
}
