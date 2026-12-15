import bb.cascades 1.0
import "../controls"
import "../.."

CustomButton {
    onCreationCompleted: {
//        testLookAndFeel();
    }

    function testLookAndFeel() {
        maxHeight = 80;
        maxWidth = 120;
    }
    
    attachedObjects: ConstantsManager { id: conMan }
    
    bgNormal: "asset:///images/navigation/bar_button.amd"
    bgPressed: "asset:///images/navigation/bar_button_pressed.amd"
    
    shadowOffset: -1
    textOffsetY: -2
    
    paddingLeft: conMan.source.getPropertyByName("barButtonSidePadding")
    paddingRight: conMan.source.getPropertyByName("barButtonSidePadding")
    paddingTop: conMan.source.getPropertyByName("barButtonTopBottomPadding")
    paddingBottom: conMan.source.getPropertyByName("barButtonTopBottomPadding")

    textStyle.fontSize: FontSize.PointValue
    textStyle.fontSizeValue: 6
    textStyle.fontWeight: FontWeight.W500
}
