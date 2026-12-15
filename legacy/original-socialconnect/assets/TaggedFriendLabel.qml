import bb.cascades 1.4
import "fbconstants.js" as Constants

Container {
    bottomPadding: ui.du(1.0)
    rightPadding: bottomPadding
    leftPadding: bottomPadding
    
    navigation{
        focusPolicy: NavigationFocusPolicy.NotFocusable
    }
    
    layout: DockLayout {}
    
    Container {
        background: Color.create(Constants.TAGGED_FRIEND_BORDER)
        topPadding: ui.du(0.2)
        rightPadding: topPadding
        bottomPadding: topPadding
        leftPadding: topPadding
        preferredWidth: ui.du(128.0)
        
        Container {
            background: Color.create(Constants.TAGGED_FRIEND_FILL)
            leftPadding: ui.du(2.0)
            rightPadding: leftPadding
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Center
            layout: DockLayout {}
            
            Label {
                id: lbl1
                objectName: "taggedFriendLbl"
                horizontalAlignment: HorizontalAlignment.Left
                verticalAlignment: VerticalAlignment.Center
                textStyle.base: SystemDefaults.TextStyles.BodyText
                textStyle.color: Color.White
                text: "tagged user"
            }
            ImageButton {
                objectName: "deleteTagButton"
                horizontalAlignment: HorizontalAlignment.Right
                verticalAlignment: VerticalAlignment.Center
                defaultImageSource: Constants.TAGGED_FRIEND_DELETE_IMG
                accessibility {
                    name: qsTr("Delete Friend Tag") + Retranslate.onLanguageChanged
                }
            }
        }
    }
}
