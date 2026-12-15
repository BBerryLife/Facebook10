import bb.cascades 1.0
import com.facebook.bb10 1.0

import "../../constants.js" as Constants
import "../controls/"
import "../.."

Container {
    id: root

    property int borderWidth: Constants.PHOTO_HIGHLIGHT_BORDER_WIDTH
    property variant backgroundColor: Color.LightGray

    verticalAlignment:   VerticalAlignment.Center
    horizontalAlignment: HorizontalAlignment.Center
    implicitLayoutAnimationsEnabled: false
    background: backgroundColor


    function enableHighlight(enable) {
        var newPadding = enable ? borderWidth : 0
        backgroundColor = enable?compatibilityManager.getHighlightPrimaryColor(root):Color.LightGray;
        setTopPadding(newPadding);
        setBottomPadding(newPadding);
        setLeftPadding(newPadding);
        setRightPadding(newPadding);
    }
}
