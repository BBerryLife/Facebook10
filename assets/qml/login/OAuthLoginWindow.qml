import bb.cascades 1.0
import bb.system 1.0
import com.facebook.bb10 1.0

Page {
    id: root
    
    actionBarVisibility: ChromeVisibility.Hidden
    
    signal loginSuccess(string result)
    signal loginFailed(string result)
    
    onCreationCompleted: {
        orientationHandler.orientationAboutToChange(orientationHandler.orientation);
        clearStorage();
        lazyInit.start();
    }
    
    function clearStorage() {
        //Do not remove these two lines, they ensure cookies gets cleared;
        console.log("1. " + webview.storage.cookieJar.cookiesForUrl(loginWindow.oauthUrl));
        webview.storage.clearCookies();
        console.log("2. " + webview.storage.cookieJar.cookiesForUrl(loginWindow.oauthUrl));
    }
    
    onLoginSuccess: {
        loginWindow.loginSuccessful(result);
        loadCover.opacity = 1.0;
        webview.url = "about:blank"
    }
    onLoginFailed: {
        //fadeIn.play()
        loginWindow.loginSuccessful(result);
        loadCover.opacity = 1.0
        webview.url = "about:blank"
    }
    
    function checkUrl(uri, orientation) {
        if (uri.indexOf(loginWindow.redirectUrl) == 0) {
            var start = uri.indexOf(loginWindow.redirectUrl);
            if (start < 0)
                var params = "error=UNKNOWN ERROR";
            else
                var params = uri.slice(loginWindow.redirectUrl.length + 1, -1);
            
            start = params.indexOf("#");
            if (start != -1)
                params = params.slice(0, start);
            var paramList = params.split("&");
            
            var result = {
            };
            for (var i = 0; i < paramList.length; i ++) {
                var param = paramList[i].split("=");
                if (param.length == 2)
                    result[param[0]] = param[1];
            }
            
            root.loginSuccess(JSON.stringify(result));
            /*if (result["access_token"] !== undefined) {
                root.loginSuccess(JSON.stringify(result));
            } else {
                root.loginFailed(JSON.stringify(result));
            }*/
            return false;
        }
        
        if (orientation === undefined)
            orientation = orientationHandler.orientation
        if (uri.indexOf("https://m.facebook.com/login.php?") == 0 && fbDi.pixelSize.height > fbDi.pixelSize.width && orientation == UIOrientation.Portrait) {
            webContainer.bottomPadding = -6.785 * fbDi.devicePixelRatio
        } else {
            webContainer.bottomPadding = undefined
        }
        
        if (uri == "about:blank" || uri.indexOf("https://m.facebook.com/help/") == 0)
            return false;
        return true;
    
    }
    
    titleBar: TitleBar {
        visibility: loadCover.visible ? ChromeVisibility.Overlay : ChromeVisibility.Hidden
        dismissAction: ActionItem {
            title: qsTrId("close") + Retranslate.onLanguageChanged
            onTriggered: {
                root.loginFailed(JSON.stringify({
                            error: "access_denied",
                            error_code: 200,
                            error_description: "Permissions+error",
                            error_reason: "user_denied"
                }));
            }
        }
        title: "Facebook"
    }
    
    attachedObjects: [
        QTimer {
            id: lazyInit
            singleShot: true
            interval: 100
            onTimeout: {
                loadCover.opacity = 1.0;
                webview.url = loginWindow.oauthUrl;
            }  
        },
        DisplayInfo {
            id: fbDi
            property real devicePixelRatio: Math.round((fbDi.resolution.width + fbDi.resolution.height) / 78.7402) / 25.25 //160;
        },
        OrientationHandler {
            id: orientationHandler
            
            onOrientationAboutToChange: {
                checkUrl(webview.url.toString(), orientation)
                
                if (orientation == UIOrientation.Landscape) {
                    webview.minWidth = webContainer.minWidth = fbDi.pixelSize.height
                    webview.preferredHeight = webContainer.preferredHeight = fbDi.pixelSize.width
                    
                    webContainer.minHeight = undefined
                    webview.minHeight = undefined
                    webContainer.preferredWidth = undefined
                    webview.preferredWidth = undefined
                } else if (orientation == UIOrientation.Portrait) {
                    webview.preferredWidth = webContainer.preferredWidth = fbDi.pixelSize.width
                    webview.minHeight = webContainer.minHeight = fbDi.pixelSize.height
                    
                    webContainer.minWidth = undefined
                    webview.minWidth = undefined
                    webContainer.preferredHeight = undefined
                    webview.preferredHeight = undefined
                }
            
            }
        }
    ]
    
    Container {
        implicitLayoutAnimationsEnabled: false
        layout: DockLayout {
        }
        ScrollView {
            id: scrollView
            scrollViewProperties {
                scrollMode: (outsideLayout.layoutFrame.height >= insideLayout.layoutFrame.height) ? ScrollMode.None : ScrollMode.Vertical
                pinchToZoomEnabled: false
                overScrollEffectMode: OverScrollEffectMode.None
                scrollRailsPolicy: ScrollRailsPolicy.LockNearAxes
            }
            attachedObjects: [
                LayoutUpdateHandler {
                    id: outsideLayout
                }
            ]
            Container {
                id: webContainer
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                layout: DockLayout {
                }
                implicitLayoutAnimationsEnabled: false
                attachedObjects: [
                    LayoutUpdateHandler {
                        id: insideLayout
                    }
                ]
                WebView {
                    id: webview
                    visible: loadCover.opacity != 1.0
                    url: "about:blank"
                    onUrlChanged: {
                        console.log("====\t" + url);
                    }
                    
                    implicitLayoutAnimationsEnabled: false
                    horizontalAlignment: HorizontalAlignment.Fill
                    verticalAlignment: VerticalAlignment.Fill
                    property bool delayLoaded: false
                    onLoadingChanged: {
                        if (loadRequest.status == WebLoadStatus.Started) {
                            fadeIn.stop();
                            loadCover.opacity = 1.0;
                            fadeOut.play();
                        } else {
                            fadeOut.stop();
                            fadeIn.play();
                        }
                    }
                    onMinContentScaleChanged: {
                        scrollView.scrollViewProperties.minContentScale = minContentScale;
                        scrollView.zoomToPoint(0,0, minContentScale,ScrollAnimation.None)
                    }
                    onMaxContentScaleChanged: {
                        scrollView.scrollViewProperties.maxContentScale = maxContentScale;
                    }
                    settings {
                        background: (Application.themeSupport.theme.colorTheme.style == VisualStyle.Bright) ? Color.create("#F8F8F8") : Color.create("#121212")
                        viewport: {
                            "width": "auto",
                            "height": "auto",
                            "initial-scale": 1.0
                        }
                    }
                    onNavigationRequested: {
                        if (url == request.url) return;
                        if (!checkUrl(request.url.toString())) {
                            request.action = WebNavigationRequestAction.Ignore;
                        }
                    }
                    attachedObjects: [
                        QTimer {
                            id: loadedTimer
                            interval: 280
                            singleShot: true
                            onTimeout: {
                                if (! webview.loading) {
                                    if (! webview.delayLoaded) {
                                        webview.delayLoaded = true;
                                        loadedTimer.start();
                                    } else {
                                        //urlIndicator.stop();
                                        fadeOut();
                                    }
                                } else {
                                    webview.delayLoaded = false;
                                }
                            }
                        },
                        RenderFence {
                            raised: true
                            onReached: {
                                loadCover.opacity = 1.0
                                webview.storage.clearCookies()
                            }
                        }
                    ]
                }
                Container {
                    verticalAlignment: VerticalAlignment.Top
                    horizontalAlignment: HorizontalAlignment.Fill
                    preferredWidth: Infinity
                    minHeight: 6.785 * fbDi.devicePixelRatio
                    maxHeight: 6.785 * fbDi.devicePixelRatio
                    layout: DockLayout {
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        horizontalAlignment: HorizontalAlignment.Left
                        leftPadding: 0.6 * fbDi.devicePixelRatio
                        topPadding: 0.6 * fbDi.devicePixelRatio
                        rightPadding: 0.6 * fbDi.devicePixelRatio
                        bottomPadding: 0.6 * fbDi.devicePixelRatio
                        implicitLayoutAnimationsEnabled: false
                        Button {
                            implicitLayoutAnimationsEnabled: false
                            visible: ! loadCover.visible
                            horizontalAlignment: HorizontalAlignment.Left
                            verticalAlignment: VerticalAlignment.Center
                            text: qsTrId("close") + Retranslate.onLanguageChanged
                            maxHeight: 4.685 * fbDi.devicePixelRatio
                            minHeight: maxHeight
                            maxWidth: (text.length + 3) * fbDi.devicePixelRatio * 1.4
                            onClicked: {
                                root.loginFailed(JSON.stringify({
                                            error: "access_denied",
                                            error_code: 200,
                                            error_description: "Permissions+error",
                                            error_reason: "user_denied"
                                }));
                            }
                            opacity: 0.85
                        }
                    }
                }
            }
        }
        Container {
            id: loadCover
            visible: opacity != 0.0
            opacity: 0.0 //pi.osVersion.indexOf("10.1") == 0 ? 1.0 : 0.0
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            background: (Application.themeSupport.theme.colorTheme.style == VisualStyle.Bright) ? Color.create("#F8F8F8") : Color.create("#121212")
            layout: DockLayout {
            }
            /*attachedObjects: [
                PlatformInfo {
                    id: pi
                }
            ]*/
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Bottom
                leftPadding: 25
                rightPadding: 25
                bottomPadding: 25
                
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                
                Label {
                    text: qsTrId("generic_loading") + Retranslate.onLanguageChanged
                    preferredWidth: Infinity
                    horizontalAlignment: HorizontalAlignment.Left
                    verticalAlignment: VerticalAlignment.Center
                }
                ActivityIndicator {
                    id: urlIndicator
                    running: loadCover.visible
                    horizontalAlignment: HorizontalAlignment.Right
                    verticalAlignment: VerticalAlignment.Center
                }
            }
            animations: [
                FadeTransition {
                    id: fadeIn
                    delay: 450
                    toOpacity: 0.0
                    duration: 165
                    easingCurve: StockCurve.ExponentialOut
                },
                FadeTransition {
                    id: fadeOut
                    delay: 350
                    toOpacity: 1.0
                    duration: 165
                    easingCurve: StockCurve.ExponentialOut
                }
            ]
        }
    }
}
