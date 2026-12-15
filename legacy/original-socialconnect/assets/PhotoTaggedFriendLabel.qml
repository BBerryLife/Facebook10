import bb.cascades 1.4
import "fbconstants.js" as Constants

Container {
    
    Container {
        background: Color.create(Constants.TAGGED_FRIEND_BORDER)
        topPadding: ui.du(0.2)
        rightPadding: topPadding
        bottomPadding: topPadding
        leftPadding: topPadding
        touchPropagationMode: TouchPropagationMode.Full // required to propagate touch events to the delete buttons properly
        overlapTouchPolicy: OverlapTouchPolicy.Allow  // required to propagate touch events to the delete buttons properly
        
        Container {
            background: Color.create(Constants.TAGGED_FRIEND_FILL)
            leftPadding: ui.du(1.0)
            rightPadding: leftPadding
            verticalAlignment: VerticalAlignment.Center
            touchPropagationMode: TouchPropagationMode.Full // required to propagate touch events to the delete buttons properly
            overlapTouchPolicy: OverlapTouchPolicy.Allow  // required to propagate touch events to the delete buttons properly
            
            layout: StackLayout {
            	orientation: (_shareTargetTextDirection == "LeftToRight" ) ? LayoutOrientation.LeftToRight : LayoutOrientation.RightToLeft 
            }
            
            ImageButton {
                objectName: "deleteTagButton"
                verticalAlignment: VerticalAlignment.Center
                defaultImageSource: Constants.TAGGED_FRIEND_DELETE_IMG
                accessibility {
                    name: qsTr("Delete Friend Tag") + Retranslate.onLanguageChanged
                }
            }
            Label {
                id: lbl1
                objectName: "taggedFriendLbl"
                verticalAlignment: VerticalAlignment.Center
                textStyle.base: SystemDefaults.TextStyles.BodyText
                textStyle.color: Color.White
                text: "tagged user"
            }
        }
    }
}
