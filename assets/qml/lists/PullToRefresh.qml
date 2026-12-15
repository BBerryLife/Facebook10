import bb.cascades 1.0
import "../../constants.js" as Constants
import "../controls"

import "../.."
Container {
    id: refresh
    objectName: "pullToRefresh"

	property real topOffset: 0
    property int refreshHeight: conMan.source.getPropertyByName("refreshListViewHeight")

	property real containerWidth: dd.screenWidth
    property bool isTouchUpTheMostRecentEvent: false
    
    
    layout: DockLayout {
    }

    signal update
    signal scrollToTopNeeded

    function startRefresh() {
        pull.opacity = 0.0;
        release.opacity = 0.0
        loading.opacity = 1.0
        arrow.visible = false;
        activityIndicator.start();
        refresh.update();
    }
    
    preferredHeight: conMan.source.getPropertyByName("refreshListViewHeight")
    preferredWidth: containerWidth

    property int y : 0
    property bool updating : false
    property bool shouldAnimateReset : true
    
    property variant list
    

    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Left

        leftPadding: 50

        ActivityIndicator {
            id: activityIndicator
            preferredWidth: 50
            preferredHeight: 50
            visible: activityIndicator.running
        }

        ImageView {
            id: arrow
            imageSource: "asset:///images/pullToRefreshArrow.png"
            preferredWidth: 50
            preferredHeight: 50
            rotationZ: 180
        }

        Container {
            layout : DockLayout {

            }

            leftMargin: 20
            verticalAlignment: VerticalAlignment.Center

            CustomLabel {
                id:loading
                textColor: Color.create(Constants.NEWSFEED_REFRESH_FONT_COLOR)
                shadowColor: Color.White
                text: qsTrId("loadingu2026")
                verticalAlignment: VerticalAlignment.Center
                shadowOffset: 2
                opacity: 0.0
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: Constants.NEWSFEED_REFRESH_FONT_SIZE
                textStyle.fontWeight: FontWeight.W500
                attachedObjects: [
                    ImplicitAnimationController {
                        propertyName: "opacity"
                        enabled: false
                    }
                ]
            }

            CustomLabel {
                id: pull
                textColor: Color.create(Constants.NEWSFEED_REFRESH_FONT_COLOR)
                shadowColor: Color.White
                text: qsTrId("pull_down_to_update");
                verticalAlignment: VerticalAlignment.Center
                shadowOffset: 2
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: Constants.NEWSFEED_REFRESH_FONT_SIZE
                textStyle.fontWeight: FontWeight.W500
                attachedObjects: [
                    ImplicitAnimationController {
                        propertyName: "opacity"
                        enabled: false
                    }
                ]
            }
            CustomLabel {
                id: release
                opacity: 0.0
                textColor: Color.create(Constants.NEWSFEED_REFRESH_FONT_COLOR)
                shadowColor: Color.White
                text: qsTrId("release_to_update")
                verticalAlignment: VerticalAlignment.Center
                shadowOffset: 2
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: Constants.NEWSFEED_REFRESH_FONT_SIZE
                textStyle.fontWeight: FontWeight.W500
                attachedObjects: [
                    ImplicitAnimationController {
                        propertyName: "opacity"
                        enabled: false
                    }
                ]
            }
        }
    }
    
    function onListTouchEvent(event) {
        if (event.touchType == TouchType.Up) {
            isTouchUpTheMostRecentEvent = true;
        } else {
            isTouchUpTheMostRecentEvent = false;
        }
        
        if (arrow.visible && event.touchType == TouchType.Up && release.opacity == 1.0) {
            startRefresh();
        }
    }
    
    function reset() {
        y = -1 * refresh.refreshHeight;
        pull.opacity = 1.0;
        release.opacity = 0.0
        loading.opacity = 0.0
        arrow.visible = true;
        arrow.rotationZ = 180;
        activityIndicator.stop();
        
        var animate = refresh.shouldAnimateReset;
        refresh.shouldAnimateReset = true;
        
        isTouchUpTheMostRecentEvent = false;
        
        return animate;
    }

    attachedObjects: [
        LayoutUpdateHandler {
            onLayoutFrameChanged: {
                refresh.y = layoutFrame.y;

                if (!arrow.visible) {
                    if (layoutFrame.y < topOffset) refresh.shouldAnimateReset = false;
                    return;
                }

                if (layoutFrame.y < topOffset) {
                    // show Pull to Refresh
                    arrow.rotationZ = 180;
                    pull.opacity = 1.0;
                    release.opacity = 0.0
                } else {
                    // show Release to Update
                    arrow.rotationZ = 360;
                    pull.opacity = 0.0;
                    release.opacity = 1.0;
                }

                if (isTouchUpTheMostRecentEvent && release.opacity == 1.0) {
                    // is not loading, so scroll back to first item, this is a
                    // hack to prevent the leading visual from getting stuck
                    refresh.scrollToTopNeeded();
                }

            }
        },
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    refresh.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    refresh.containerWidth = dd.screenHeight;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    refresh.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    refresh.containerWidth = dd.screenHeight;
                }
            }
        }
    ]
}
