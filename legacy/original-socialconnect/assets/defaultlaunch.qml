import bb.cascades 1.4

Page {
    content: Container {
        id: containerID
	    // background: Color.Blue
        preferredWidth: ui.du(102.4)
        layout: StackLayout {
 
        }
        topPadding: ui.du(3.0)
        leftPadding: ui.du(2.5)
        rightPadding: leftPadding
        TextArea {
            backgroundVisible: false
            textStyle.base: SystemDefaults.TextStyles.BodyText
            text: "This application was launched without context." 
        }
    }
}
