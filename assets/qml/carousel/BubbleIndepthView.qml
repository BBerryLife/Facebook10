import bb.cascades 1.0
import "../controls"
import "../feed"
import "../../constants.js" as Constants

Container {
    id: indepthContainer

    property alias viewTitle: actionTitleBar.title

    signal doneClicked
    signal backClicked
    
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    
    function setFocusToDoneButton() {
        actionTitleBar.setFocusToDoneButton();
    }

    ActionTitleBar {
        id: actionTitleBar
        
        titleFontSize: 7
        
        onDoneClicked: {
            indepthContainer.doneClicked();
        }
        
        onBackClicked: {
            indepthContainer.backClicked();
        }
    }

    Container {
        id: divider

        preferredHeight: 1
        minHeight: 1
        maxHeight: 1

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Bottom

        background: Color.create(Constants.LIST_DIVIDER_COLOR)
    }
}