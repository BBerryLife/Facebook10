import bb.cascades 1.0
import "../../constants.js" as Constants

ListView {
    id: listView
    
    signal updateTriggered
     function startRefresh() {
         refresh.startRefresh();
     }
    property alias y : refresh.y
    property alias topOffset: refresh.topOffset
    property alias refreshHeight: refresh.refreshHeight
    
    property alias listObjectName: listView.objectName
    
    objectName: "refreshableListView"
    topPadding: topOffset

	leadingVisualSnapThreshold: 1.0

    leadingVisual: PullToRefresh {
        id: refresh

        onUpdate: {
            listView.updateTriggered();
        }
        
        onScrollToTopNeeded: {
            listView.scrollToPosition(ScrollPosition.Beginning, ScrollAnimation.Default);
        }
    }

    onTouch: {
        refresh.onListTouchEvent(event);
    }

    function updateFinished() {
        var shouldAnimate = refresh.reset();

        if (shouldAnimate) {
            listView.scrollToPosition(ScrollPosition.Beginning, ScrollAnimation.Default);
        }
    }
}
