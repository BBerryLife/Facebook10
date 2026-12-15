import bb.cascades 1.4
import "fbconstants.js" as Constants


Page {
    Container {
        background: Color.create(Constants.COMPOSER_BACKGROUND_COLOR)

        layout: StackLayout {
        }
        
        NotificationsHeader {
        }
        
        NotificationWebViewContainer {
        }
    }
}
