import bb.cascades 1.0
import "../../constants.js" as Constants

Container { id: root
    
    signal executeClicked(string selectedRequestType)
    signal clearClicked
    signal copyClicked
    
    function addHexEncodedStringToLog(text) {
        // The property defaultHTML contains functions for converting a hex array 
        // representation of a string back to a string. We marshal in a string in 
        // this way because we can only evalualte javascript using a string 
        // representation of the javascript, instead of an arugment passing system 
        // which means that characters to be displayed could change the function 
        // signature and cause unwanted behaviour.  
        var hexArrayToAdd = "[" + text + "]";     
        webView.evaluateJavaScript("addHexEncodedStringArrayToLog(" + hexArrayToAdd + ")");
    }
    
    function setStatusText(status) {
        statusLabel.text = status;
    }
   
    animations: [
        TranslateTransition { id: scrollTimer
        	// Add a slight delay to scrolling to the bottom of the webview. This
        	// is to allow the webview to finish resizing and rendering before
        	// attempting to find the bottom.  Without the delay it would often
        	// scroll close, but not all the way, to the end. 
            duration: 200
            toX: 0
            onEnded: {
                scrollView.scrollToPoint(0, 10000000, ScrollAnimation.None);
            }
        }
    ]
    
    property bool webViewInitialized: false
    property string defaultHTML: "<html><head><script type=\"text/javascript\">function constructString(array) { var result = \"\"; for (var i = 0; i < array.length; i++) { result += String.fromCharCode(array[i]); } return result; } function addHexEncodedStringArrayToLog(logArray) { var logLine = constructString(logArray); var div = document.getElementById('logDiv'); div.innerHTML = div.innerHTML + logLine + \"<br />\"; }</script></head><body><div id=\"logDiv\" style=\"font-size:30px;padding:10px;\">- initialized -<br /><br /></div><div id=\"bottomDiv\"></div></body></html>"
    
    topPadding: 20
    leftPadding: 20
    rightPadding: 20
    bottomPadding: 20
    background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    
    layout: StackLayout {
        orientation: LayoutOrientation.TopToBottom
    }
    
    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        Label {
            text: "Requests:"
            layoutProperties: StackLayoutProperties {
                spaceQuota: 0
            }
        }
        
        DropDown { id: requestsDropDown
            visible: webViewInitialized
            Option {
                text: "Newsfeed FQL"
                selected: true
                value: "newsfeed_fql"
            }
            Option {
                text: "Newsfeed Graph"
                selected: false
                value: "newsfeed_graph"
            }
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
        }
    }
    
    
    Container { id: buttonsContainer
        visible: webViewInitialized
        topMargin: 20
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        Button {
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            text: "Execute"
            onClicked: {
                root.executeClicked(requestsDropDown.selectedValue);
            }
        }
        Button {
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            text: "Clear"
            onClicked: {
                webView.html = defaultHTML;
                root.clearClicked();
            }
        }
        Button {
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            text: "Copy"
            onClicked: {
                root.copyClicked();
            }
        }
    }
    
    Label { id: statusLabel
        implicitLayoutAnimationsEnabled: false
        text: "Initializing..."
    }

    Container { id: scrollViewContainer
        visible: webViewInitialized
        topMargin: 20
        background: Color.White
        horizontalAlignment: HorizontalAlignment.Fill
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }
        implicitLayoutAnimationsEnabled: false
        
	    ScrollView { id: scrollView
	        horizontalAlignment: HorizontalAlignment.Fill
	        scrollViewProperties {
	            scrollMode: ScrollMode.Both
	            pinchToZoomEnabled: true
	        }
            implicitLayoutAnimationsEnabled: false
            
            WebView { id: webView
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                property real height: 0
                html: defaultHTML   
                settings.textAutosizingEnabled: false
                settings.zoomToFitEnabled: false      
                
                onMinContentScaleChanged: {
                    scrollView.scrollViewProperties.minContentScale = minContentScale;
                }
                onMaxContentScaleChanged: {
                    scrollView.scrollViewProperties.maxContentScale = maxContentScale;
                }
                implicitLayoutAnimationsEnabled: false
                
                onLoadingChanged: {
                    if (loadRequest.status == WebLoadStatus.Succeeded) {
                        webViewInitialized = true;
                        statusLabel.text = "Initialized";
                    }
                }
                
                attachedObjects: [
                    LayoutUpdateHandler {
                        onLayoutFrameChanged: {
                            if (webView.height != layoutFrame.height) {
                                webView.height = layoutFrame.height;
                                scrollTimer.play();
                            }
                        }
                    }
                ]
            }
	    }
    }
}
