import bb.cascades 1.0
import "../controls"
import "../publisher"
import "../lists/errors.js" as Errors

Container {
    id: root
    property alias showFeedErrorBar: noInternetConnectionErrorBar.visible
    property string errorType : ""
    
    signal tapped();

    function setError(errorType) {
        console.log("FeedHeaderBar.qml setError errorType: " + errorType);
        var bundle = Errors.getBundle(errorType);
        noInternetConnectionErrorBar.text = bundle.text; 
        root.errorType = errorType;
    }
    
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Top
    
    clipContentToBounds: false
    onCreationCompleted: {
        compatibilityManager.setFocusable(root, false);
    }
    
    FeedErrorBar {
        id: noInternetConnectionErrorBar
        onClicked: {
            if (errorType == "operation timeout") {
                root.tapped();
            }
        }
    }
    
}
