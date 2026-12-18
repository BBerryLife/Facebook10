import bb.cascades 1.4

// Ô nhập dùng đúng hình nền của ô đăng nhập Facebook gốc (login_text_background), tách thành
// phần trên / phần dưới / ô đơn để chiều cao theo nội dung và không lệch trên màn hình vuông.
Container {
    id: entry
    property alias text1: f1.text
    property alias text2: f2.text
    property string hint1: ""
    property string hint2: ""
    property int mode1: TextFieldInputMode.Default
    property int mode2: TextFieldInputMode.Default
    property bool digitsOnly: false
    property int maxDigits: 6
    property bool two: hint2.length > 0
    signal submitted()

    function clear() { f1.text = ""; f2.text = ""; }
    function focusFirst() { f1.requestFocus(); }

    horizontalAlignment: HorizontalAlignment.Fill

    Container {
        layout: DockLayout {}
        horizontalAlignment: HorizontalAlignment.Fill
        ImageView {
            imageSource: entry.two ? "asset:///images/login/login_entry_top.amd" : "asset:///images/login/login_entry_single.amd"
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            scalingMethod: ScalingMethod.Fill
        }
        Container {
            topPadding: 6
            bottomPadding: 2
            leftPadding: 10
            rightPadding: 10
            horizontalAlignment: HorizontalAlignment.Fill
            TextField {
                id: f1
                hintText: entry.hint1
                inputMode: entry.mode1
                backgroundVisible: false
                focusHighlightEnabled: false
                topMargin: 0
                bottomMargin: 0
                input.submitKey: entry.two ? SubmitKey.Next : SubmitKey.Submit
                input.onSubmitted: { if (!entry.two) entry.submitted(); }
                onTextChanging: {
                    if (!entry.digitsOnly) return;
                    var d = text.replace(/[^0-9]/g, "").substr(0, entry.maxDigits);
                    if (d !== text) f1.text = d;
                }
            }
        }
    }
    Container {
        visible: entry.two
        layout: DockLayout {}
        horizontalAlignment: HorizontalAlignment.Fill
        ImageView {
            imageSource: "asset:///images/login/login_entry_bottom.amd"
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            scalingMethod: ScalingMethod.Fill
        }
        Container {
            topPadding: 2
            bottomPadding: 6
            leftPadding: 10
            rightPadding: 10
            horizontalAlignment: HorizontalAlignment.Fill
            TextField {
                id: f2
                hintText: entry.hint2
                inputMode: entry.mode2
                backgroundVisible: false
                focusHighlightEnabled: false
                topMargin: 0
                bottomMargin: 0
                input.submitKey: SubmitKey.Submit
                input.onSubmitted: entry.submitted()
            }
        }
    }
}
