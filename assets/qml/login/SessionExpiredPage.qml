import bb.cascades 1.0
import "../controls"

Container {
    id: root
    
    signal launchClicked
    
    background: Color.create("#eceef7")
    
    layout: DockLayout {
    }

	leftPadding: 30
	rightPadding: 30

    Container {
    	verticalAlignment: VerticalAlignment.Center
    	horizontalAlignment: HorizontalAlignment.Center

        CustomLabel {
            id: expiredText
            horizontalAlignment: HorizontalAlignment.Center
            
            text: qsTrId("session_expired")
            
            bottomMargin: 100
            
            textColor: Color.create("#3E4350")
            shadowColor: Color.White
            shadowOffset: 2
            
            multiline: true
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 14
            textStyle.fontWeight: FontWeight.W500
            textStyle.textAlign: TextAlign.Center
        }

		CustomLabel {
		    id: reloginText
		    horizontalAlignment: HorizontalAlignment.Center
		    
            text: qsTrId("please_relogin_to_renew_your_session")
		    
            textColor: Color.create("#3E4350")
		    shadowColor: Color.White
		    shadowOffset: 2
		    
		    multiline: true
		    
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 10
            textStyle.fontWeight: FontWeight.W500
            textStyle.textAlign: TextAlign.Center
		}

        CustomButton {
            id: button
            topMargin: 40
            
            horizontalAlignment: HorizontalAlignment.Center
            bgNormal: "asset:///images/error/retry_button.amd"
            bgPressed: "asset:///images/error/retry_button_pressed.amd"
            shadowOffset: -1
            textOffsetY: -2
            
			paddingLeft: 25
            paddingRight: 25
            
            paddingTop: 20
            paddingBottom: 20
            
            shadowColor: Color.DarkGray
            
            title: qsTrId("log_in_to_facebook")
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 7
            textStyle.fontWeight: FontWeight.W500
            
            onClicked: {
                root.launchClicked();
            }
        }
    }
}
