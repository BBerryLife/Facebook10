import bb.cascades 1.0

Label {
    id: root
    property variant textColor : Color.Black
    property int maxLines: 1
    
    multiline: true
    autoSize.maxLineCount: maxLines
    content.flags: TextContentFlag.Emoticons
    textStyle {
        color: root.textColor
    }
}
