import bb.cascades 1.0
import "../../constants.js" as Constants

Container { id: root
    topPadding: 20
    leftPadding: 20
    rightPadding: 20
    bottomPadding: 20
    
    background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
    layout: StackLayout {
        orientation: LayoutOrientation.TopToBottom
    }
    preferredHeight: Infinity

    signal testRequestsClicked
    signal emailLogsClicked
    signal emailOldLogsClicked
    signal emailCurrentLogsClicked
    signal sendDiagnosticRequestClicked

    Label {
        text: "Application Version:"
        textStyle {
            base: SystemDefaults.TextStyles.TitleText
        }
    }
    
    TextArea { objectName: "applicationVersionTextArea"
        leftPadding: 0
        topPadding: 0
        bottomPadding: 0
        rightPadding: 0
        backgroundVisible: false
        
        editable: false
        inputMode: TextAreaInputMode.Text
        input.flags: TextInputFlag.SpellCheckOff
        
        textStyle {
            base: SystemDefaults.TextStyles.PrimaryText
            fontFamily: "Monospace"
        }
    }
    
    Label {
        text: "Access Token:"
        textStyle {
            base: SystemDefaults.TextStyles.TitleText
        }
    }
    
    TextArea { objectName: "accessTokenTextArea"
        leftPadding: 0
        topPadding: 0
        bottomPadding: 0
        rightPadding: 0
        backgroundVisible: false
        
        editable: false
        inputMode: TextAreaInputMode.Text
        input.flags: TextInputFlag.SpellCheckOff
        
        textStyle {
            base: SystemDefaults.TextStyles.SmallText
            fontFamily: "Monospace"
        }
    }
    
    Button {
        text: "Requests"
        onClicked: {
            root.testRequestsClicked();
        }
    }
    
//    Button {
//        text: "Email hidden logs (~4MB)"
//        onClicked: {
//            root.emailLogsClicked();
//        }
//    }
    Button {
        text: "Email old logs (~2MB)"
        onClicked: {
            root.emailOldLogsClicked();
        }
    }
    Button {
        text: "Email current logs (~2MB)"
        onClicked: {
            root.emailCurrentLogsClicked();
        }
    }
    
    Button {
        text: "Send diagnostic request"
        onClicked: {
            root.sendDiagnosticRequestClicked();
        }
    }
}