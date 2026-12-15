import bb.cascades 1.0
import "../../constants.js" as Constants

Container { id: root
    property string text: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit, sed diam nonummy nibh euismod tincidunt ut laoreet dolore magna aliquam erat volutpat."

    background: background.imagePaint
    
    function setTitle(title) {
        root.text = title;
    }
    
    leftPadding: 16
    rightPadding: 8
    verticalAlignment: VerticalAlignment.Fill
    layout: DockLayout {}
    
    Label {
        verticalAlignment: VerticalAlignment.Center
        text: root.text
        multiline: true
        autoSize {
            maxLineCount: 2
        }
        textStyle {
            color: Color.White
            fontSize: FontSize.Small
            fontWeight: FontWeight.W500
        }
    }
    
    attachedObjects: [
        ImagePaintDefinition {
            id: background
            repeatPattern: RepeatPattern.Fill
            imageSource: "asset:///images/navigation/nav_background.amd"
        }
    ]
}
