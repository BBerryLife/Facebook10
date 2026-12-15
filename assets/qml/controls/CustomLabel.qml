import bb.cascades 1.0

Container {
    id : customLabel
    
    property int y: 0
    property int x: 0
    property int width: 0
    property int height: 0
    
    signal frameChanged(variant layoutFrame)
    
    property alias text : mainLabel.text
    property alias textStyle : mainLabel.textStyle
    property alias shadowOffset: shadowLabel.translationY
    property alias multiline: mainLabel.multiline
    
    property int maxLineCount: -1
    
    property variant textColor : Color.White
    property variant shadowColor : Color.Black 
    
    layout: DockLayout {}


    Label {
        id: shadowLabel
        visible:  customLabel.shadowOffset != 0
        multiline : mainLabel.multiline
        autoSize.maxLineCount: customLabel.maxLineCount
        
        textStyle {
            color : customLabel.shadowColor
            fontFamily: mainLabel.textStyle.fontFamily
            fontSize: mainLabel.textStyle.fontSize
            fontSizeValue: mainLabel.textStyle.fontSizeValue
            fontStyle: mainLabel.textStyle.fontStyle
            fontWeight: mainLabel.textStyle.fontWeight
            textAlign: mainLabel.textStyle.textAlign
        }
        horizontalAlignment: customLabel.horizontalAlignment
    }
    Label {
        id: mainLabel
        
        textStyle {
            color : customLabel.textColor
        }
        onTextChanged: {
            shadowLabel.text = text;
        }
        horizontalAlignment: customLabel.horizontalAlignment
        autoSize.maxLineCount: customLabel.maxLineCount
    }
    
    attachedObjects: [
        LayoutUpdateHandler {
            onLayoutFrameChanged: {
                customLabel.y = layoutFrame.y;
                customLabel.x = layoutFrame.x;
                customLabel.height = layoutFrame.height;
                customLabel.width = layoutFrame.width;
                customLabel.frameChanged(layoutFrame);
            }
        }
    ]
}
