import bb.cascades 1.2
import "layoutProps/layoutProperties.js" as LayoutProps


Container {
    objectName: "mainPanel"
    background: LayoutProps.cardBackgroundColor
    ScrollView {
        id: scrollView
        scrollViewProperties {
            scrollMode: ScrollMode.Vertical
        }
        
        WebView {
            id: bodyContent
            objectName: "bodyContent"
            minWidth: ui.du(128.0)
            minHeight: minWidth
            settings {
                viewport: { "width" : "device-width", "initial-scale" : 0.5 }
            }
            html: "<html><head><style>body{background:" + LayoutProps.webMainBackgroundColor + "}</style><body></body></html>"
            onLoadingChanged: {
                if (loadRequest.status == WebLoadStatus.Started) {
                     console.log("**NOTIF WEB START LOADING");
                    viewActivityIndicator.stop();
                } else if (loadRequest.status == WebLoadStatus.Succeeded) {
                  console.log("**NOTIF WEB START STOP");
                    viewActivityIndicator.stop();
                    viewActivityIndicator.visible = false;
                } else if (loadRequest.status == WebLoadStatus.Failed) {
                    viewActivityIndicator.stop();
                    viewActivityIndicator.visible = false;
                }
            }
    
        }
    
         onCreationCompleted: {
             // set orientation to SupportedDisplayOrientation.All when the document is loaded
             OrientationSupport.supportedDisplayOrientation = SupportedDisplayOrientation.All;
         }
    }
    ActivityIndicator {
        id: viewActivityIndicator
        objectName: "viewActivityIndicator"
        preferredWidth: ui.du(20.0)
        preferredHeight: preferredWidth
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Center
    }
}
