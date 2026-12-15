import bb.cascades 1.0
import "../feed"
import "../../constants.js" as Constants

WriteCommentContainer { id: writeCommentContainer
    postButtonFontSize: Constants.COMMENT_BUBBLE_POST_BUTTON_FONT_SIZE
    postTextColor: "#000000"
    
    transparentBackground: true

    paddingLeft: 0
    paddingRight: 0
    onVisibleChanged: {
        if(!visible) {
            compatibilityManager.setFocusable(writeCommentContainer,false);
        }
    }    
}
