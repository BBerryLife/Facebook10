import bb.cascades 1.0
import "../.."

Container { id: rootContainer
    property int currentPage: 0
    property bool hasButtons: false

    implicitLayoutAnimationsEnabled: false
    preferredWidth: dd.screenWidth
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill

    layoutProperties: StackLayoutProperties {
        spaceQuota: 1.0
    }

    onCreationCompleted: {
        updateNewOrientation(orientationHandler.orientation)
    }
    
    signal emojiTapped(string chars)
    signal frameChanged(double width, double height)

    function addPageDots(count) {
        pageDots.removeAll();
        for(var i = 0; i < count; i++) {
            var dot = pageDot.createObject();
            pageDots.add(dot);
        }
        currentPage = 0;
    }
    
    function setPageDot(page) {
        if (currentPage < pageDots.count() ) {
            pageDots.at(currentPage).setImageSource("asset:///images/emoji/inactivePageDot.png");
        }

        if (page < pageDots.count() ) {
            pageDots.at(page).setImageSource("asset:///images/emoji/activePageDot.png");
        }

        currentPage = page;
    }

    function updateNewOrientation(orientation) {
        if (orientation == UIOrientation.Landscape) {
            rootContainer.preferredWidth = dd.screenHeight;
        } else {
            rootContainer.preferredWidth = dd.screenWidth;
        }
    }

    ActivityIndicator {
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
        visible: !rootContainer.hasButtons
        running: !rootContainer.hasButtons
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
        preferredWidth:  conMan.source.getPropertyByName("defaultMediumActivityIndicatorSize")
        preferredHeight: conMan.source.getPropertyByName("defaultMediumActivityIndicatorSize")
    }

    ListView {  objectName: "emojiListView"
        id: emojiList
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        scrollIndicatorMode: ScrollIndicatorMode.None
        snapMode: SnapMode.LeadingEdge
        visible: rootContainer.hasButtons
        flickMode: FlickMode.SingleItem
        
        onCreationCompleted: {
            compatibilityManager.setFocusable(emojiList, false);
        }

        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }

        layout: StackListLayout {
            orientation: LayoutOrientation.LeftToRight
            headerMode: ListHeaderMode.None
        }

        listItemComponents: [
            ListItemComponent {
                Container {
                    layout: DockLayout {}
                    verticalAlignment: VerticalAlignment.Center
                    property variant data: ListItemData;
                    onDataChanged: {
                        if (count() > 0) {
                            replace(0, data["page"]);
                        } else {
                            add(data["page"]);
                        }
                    }
                }
            }
        ]
        attachedObjects: [
            LayoutUpdateHandler {
                onLayoutFrameChanged: {
                    rootContainer.frameChanged(layoutFrame.width, layoutFrame.height);
                }
            }
        ]
    }
    Container { id: pageDots
        implicitLayoutAnimationsEnabled: false
        visible: rootContainer.hasButtons
        topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        horizontalAlignment: HorizontalAlignment.Center

        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        ImageView {
            // We have this initial 'dot' to prevent extra layoutFrameChange
            // from being dispatched by the listview when the emoji pages are added
            imageSource: "asset:///images/emoji/inactivePageDot.png";
            verticalAlignment: VerticalAlignment.Center
        }
    }
    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        ComponentDefinition { id: pageDot
            ImageView {
                verticalAlignment: VerticalAlignment.Center
                implicitLayoutAnimationsEnabled: false
                imageSource: "asset:///images/emoji/inactivePageDot.png";
            }
        },
        OrientationHandler { id: orientationHandler
            onOrientationAboutToChange: {
                updateNewOrientation(orientation)
            }
        }
    ]
}
