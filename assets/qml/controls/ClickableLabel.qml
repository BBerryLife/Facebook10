import bb.cascades 1.0
import "../../constants.js" as Constants

Container {
    id: labelContainer
    
    property alias text: label.text
    property alias textStyle: label.textStyle 

    property variant activeBackgroundColor: Color.create(Constants.LABEL_CLICK_BACKGROUND)
    property variant inactiveBackgroundColor: Color.Transparent

    signal clicked
    
    Label {
        id: label
    }

    property bool isClicked: false
    background: (labelContainer.isClicked) ? labelContainer.activeBackgroundColor : labelContainer.inactiveBackgroundColor
    
    onTouch: {
        if (event.isDown()) {
            isClicked = true;
        } else if (event.isUp()) {
            if (isClicked) {
                labelContainer.clicked();
            }
            isClicked = false;
        } else if (event.isCancel()) {
            isClicked = false;
        }
    }
}
