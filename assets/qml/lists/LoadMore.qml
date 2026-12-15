import bb.cascades 1.0
import "../.."

Container { id: root
    signal loadingVisible
    function emitLoadingVisible() {
        if (! root.finished) {
            root.loadingVisible();
        }
    }
    
    layout: DockLayout {}
    
    property bool finished : false
    property bool error : false
    property real containerWidth: dd.screenWidth
    
    onFinishedChanged: {
        if (finished)
        {
            indicator.stop();
        }
        else
        {
            indicator.start();
        }
    }
    
    horizontalAlignment: HorizontalAlignment.Fill
    preferredWidth: containerWidth
    topPadding: conMan.source.getPropertyByName("defaultMediumPadding");
    bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding");
    
    ActivityIndicator { id: indicator
        visible: !finished
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
    }
    
    Label {
        objectName: "endOfNewsFeed"
        text : "\u2022"
        visible : finished && !error
        
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
        
        textStyle {
            fontSize: FontSize.PointValue
            fontSizeValue: 8
            color: Color.Gray
        }
    }
    
    Label {
        objectName: "endOfNewsFeedError"
        text : "\u2716"
        visible : finished && error
        
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
        
        textStyle {
            fontSize: FontSize.PointValue
            fontSizeValue: 8
            color: Color.Red
        }
    }
    
    onCreationCompleted: {
        indicator.start();
    }
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
        }
    ]
}
