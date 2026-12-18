import bb.cascades 1.4

// Dự phòng nếu ComposerBar gốc không nạp được
Container {
    id: lite
    property alias text: field.text
    signal send(string message)
    function loseTextFocus() { field.loseFocus(); }
    layout: StackLayout { orientation: LayoutOrientation.LeftToRight }
    leftPadding: 10
    rightPadding: 10
    TextField {
        id: field
        hintText: "Write a message..."
        layoutProperties: StackLayoutProperties { spaceQuota: 1 }
        input.submitKey: SubmitKey.Send
        input.onSubmitted: { var t = field.text; field.text = ""; lite.send(t); }
    }
    Button {
        text: "Send"
        preferredWidth: 160
        onClicked: { var t = field.text; field.text = ""; lite.send(t); }
    }
}
