import bb.cascades 1.0
import "../../constants.js" as Constants

Container {
    topMargin: 0
    background: Color.create(Constants.LIST_DIVIDER_COLOR)
    
    minHeight: 1
    preferredHeight: 1
    maxHeight: 1
    
    horizontalAlignment: HorizontalAlignment.Fill
}
