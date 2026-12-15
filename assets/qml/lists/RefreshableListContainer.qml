import bb.cascades 1.0
import "../.."
import "../controls"
import "../feed"
import "../../constants.js" as Constants

Container { id: root
    layout: DockLayout {}
    
    // set to false so that overlayContainer may overlap the navbar
    clipContentToBounds: false
    
    background : Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)

    signal retry(string errorType);
    signal orientationChanged(int orientation);

    property int indicatorSize : 100
    property variant loadingOverlay : null
    property variant errorOverlay : null
    
    property alias listLeftPadding: listView.leftPadding
    property alias listRightPadding: listView.rightPadding
    property alias listTopPadding: listView.topPadding
    property alias listBottomPadding: listView.bottomPadding
    
    property variant aboveControls : null
    property variant belowControls : null
    property int errorFlags : 0

    function addAbove(container) {
        var above = aboveControls;
        if (!above) {
            above = [];
        }
        if (errorOverlay && (errorFlags & showAboveBelowFlags.showAbove)) {
            errorOverlay.insert(0, container);
        } else {
            content.insert(0, container);
        }
        above.push(container);
        aboveControls = above;
    }
    
    function addBelow(container) {
        var below = belowControls;
        if (!below) {
            below = [];
        }
        if (errorOverlay && (errorFlags & showAboveBelowFlags.showBelow)) {
            errorOverlay.add(container);
        } else {
            content.add(container);
        }
        below.push(container);
        belowControls = below;
        belowControls.push(container);
    }
    
    function addOuterTop(container) {
        outerContentTop.add(container);
    }
    
    function addOuterBottom(container) {
        outerContentBottom.add(container);
    }

    function setLoadingVisibility(visible) {
        if (visible) {
            showLoading();
        } else {
            hideLoading();
        }
    }
    
    function setErrorVisibility(visible, type) {
        if (visible) {
            showError(type);
        } else {
            hideError();
        }
    }

    function setExtendedErrorVisibility(visible, type, flags) {
        errorFlags = flags;
        setErrorVisibility(visible, type);
    }

    function showLoading() {
        if (!loadingOverlay) {
            loadingOverlay = loadingDefinition.createObject();
            loadingOverlay.indicatorSize = indicatorSize;
        }

        root.remove(loadingOverlay);
        root.add(loadingOverlay);
        
        hideError();
    }

    function hideLoading() {
        if (loadingOverlay) {
            root.remove(loadingOverlay);
            loadingOverlay.destroy();
            loadingOverlay = null;
        }
    }
    
    function showError(type) {
        if (!errorOverlay) {
            errorOverlay = errorDefinition.createObject();
            errorOverlay.retry.connect(root.retry);
        }

        errorOverlay.setError(type);

        root.remove(errorOverlay);
        root.add(errorOverlay);
        
        moveAboveBelowControlsTo(errorOverlay);

        hideLoading();
    }
    
    function hideError() {
        if (errorOverlay) {
            moveAboveBelowControlsTo(content);
            root.remove(errorOverlay);
            errorOverlay.destroy();
            errorOverlay = null;
        }
    }
    
    function moveAboveBelowControlsTo(control) {
        if (!control) return;

        if ((errorFlags & showAboveBelowFlags.showAbove) && aboveControls) {
            for (var i = 0; i < aboveControls.length ; ++i) {
                control.insert(0, aboveControls[i]);
            }
        }

        if ((errorFlags & showAboveBelowFlags.showBelow) && belowControls) {
            for (var i = 0; i < belowControls.length ; ++i) {
                control.add(belowControls[i]);
            }
        }
    }

    function showLeadingVisual() {
        listView.scrollToPosition(0, ScrollAnimation.None);
        listView.scroll(-1.0 * (conMan.source.getPropertyByName("refreshListViewHeight") + conMan.source.getPropertyByName("publisherBarHeight")), ScrollAnimation.None);
        listView.startRefresh();
    }

    function setOverlay(view) {
        overlayContainer.removeAll();
        overlayContainer.add(view);
    }
    
    function setOverlayVisible(visible) {
        overlayContainer.visible = visible;
    }

    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill

    Container {
        layout: DockLayout {
        }

        Container {
            id: content
            
            RefreshableListView {
                id: listView
                listObjectName: "listView"

                implicitLayoutAnimationsEnabled: false

                onCreationCompleted: {
                    if (listView.setBuiltInShortcutEnabled !== undefined) {
                        console.log("RefreshableListContainer::disabling shortcuts");
                        listView.setBuiltInShortcutEnabled(SystemShortcuts.JumpToTop, false)
                        listView.setBuiltInShortcutEnabled(SystemShortcuts.JumpToBottom, false)
                        listView.setBuiltInShortcutEnabled(SystemShortcuts.ScrollDownOneScreen, false)
                        listView.setBuiltInShortcutEnabled(SystemShortcuts.ScrollUpOneScreen, false)
                    }
                }
            }            
        }
        
        // "New Story" button - top of the newsfeed
        CustomContainer {
            id: outerContentTop
            objectName: "outerContainer"
            
            property real offset: 0
            
            layout: DockLayout {}

            verticalAlignment: VerticalAlignment.Top
            horizontalAlignment: HorizontalAlignment.Fill
            clipContentToBounds: false
            overlapTouchPolicy: OverlapTouchPolicy.Allow
        }
        
        // Publisher Bar - bottom of the newsfeed
        CustomContainer {
            id: outerContentBottom
            objectName: "outerContainerBottom"
            
            property real offset: 0
            
            layout: DockLayout {}
            
            verticalAlignment: VerticalAlignment.Bottom
            horizontalAlignment: HorizontalAlignment.Fill
            clipContentToBounds: false
        }
    }    
    
    // This overlay container has a negative translation so that it can
    // overlap the navbar
    Container { id: overlayContainer; objectName: "overlayContainer"
        property int overlayHeight: dd.screenHeight
        visible: false
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        preferredHeight: overlayHeight
        minHeight: overlayHeight
        maxHeight: overlayHeight
        translationY: -conMan.source.getPropertyByName("navigationBarHeight")
    }
    
    attachedObjects: [
        QtObject {
            id: showAboveBelowFlags
            property int showNone: 0
            property int showAbove: 1 << 0
            property int showBelow: 1 << 1
        },
        ComponentDefinition {
            id: loadingDefinition
            LoadingOverlay {

            }
        },
        ComponentDefinition {
            id: errorDefinition
            ErrorOverlay {

            }
        },
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    overlayContainer.overlayHeight = dd.screenHeight;
                } else if (orientation == UIOrientation.Landscape) {
                    overlayContainer.overlayHeight = dd.screenWidth;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    overlayContainer.overlayHeight = dd.screenHeight;
                } else if (orientation == UIOrientation.Landscape) {
                    overlayContainer.overlayHeight = dd.screenWidth;
                }
                root.orientationChanged(orientation);
            }
        }
    ]
}
