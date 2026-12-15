// FacebookX v0.4.36 - VideoPlayerPage (Toan man hinh WebView HTML5, an thanh dieu khien khi phat, vuot doc de dong) - Cascades 1.4, ES5 JS only.
import bb.cascades 1.4
import QtQuick 1.0 as QQ

Page {
    id: playerPage
    objectName: "videoPlayerPage"
    actionBarVisibility: ChromeVisibility.Hidden

    property bool isSubPage: true
    property bool isEntityPage: false
    property bool isProfilePage: false
    property variant navPane: null
    property bool hostReady: false

    property string playerUrl: ""
    property string extUri: ""
    property string mediaMime: "video/mp4"
    property string qualityLabel: "SD"
    property string sizeLabel: ""
    property string durationLabel: ""
    property string statusText: "Đang nạp video..."
    property string errorText: ""

    property bool active: false
    property bool stopped: false
    property bool loadingPage: true
    property bool isPlaying: false
    property bool hasError: false
    property bool peekChrome: false

    property int stageW: 1440
    property int stageH: 1440
    property int reloadSeq: 0

    property bool swDown: false
    property int swX: 0
    property int swY: 0
    property double swMs: 0
    property double lastSwipeMs: 0
    property double lastTopTapMs: 0

    attachedObjects: [
        QQ.Timer {
            id: chromeHideTimer
            interval: 3500
            repeat: false
            onTriggered: playerPage.peekChrome = false
        }
    ]

    function formatDur(secVal) {
        var s = parseInt(secVal, 10)
        if (!s || s <= 0) return ""
        var h = Math.floor(s / 3600)
        var m = Math.floor((s % 3600) / 60)
        var r = s % 60
        var rs = (r < 10 ? "0" : "") + r
        if (h > 0) {
            var ms = (m < 10 ? "0" : "") + m
            return h + ":" + ms + ":" + rs
        }
        return m + ":" + rs
    }

    function headerText() {
        var t = "Video " + (playerPage.qualityLabel.length > 0 ? playerPage.qualityLabel : "SD")
        if (playerPage.sizeLabel.length > 0) t = t + " · " + playerPage.sizeLabel
        if (playerPage.durationLabel.length > 0) t = t + " · " + playerPage.durationLabel
        return t
    }

    function togglePeekChrome() {
        var now = (new Date()).getTime()
        if (now - playerPage.lastTopTapMs < 350) return
        playerPage.lastTopTapMs = now
        if (!playerPage.isPlaying) return
        playerPage.peekChrome = !playerPage.peekChrome
        if (playerPage.peekChrome) {
            chromeHideTimer.start()
        } else {
            chromeHideTimer.stop()
        }
    }

    function handleVerticalSwipe() {
        var now = (new Date()).getTime()
        if (now - playerPage.lastSwipeMs < 450) return
        playerPage.lastSwipeMs = now
        playerPage.closePage()
    }

    function handleTouchEvent(event) {
        if (!playerPage.active || playerPage.stopped) return
        try {
            if (event.isDown()) {
                playerPage.swDown = true
                playerPage.swX = Math.round(event.windowX)
                playerPage.swY = Math.round(event.windowY)
                playerPage.swMs = (new Date()).getTime()
            } else if (event.isCancel()) {
                playerPage.swDown = false
            } else if (event.isUp() && playerPage.swDown) {
                playerPage.swDown = false
                var dx = Math.round(event.windowX) - playerPage.swX
                var dy = Math.round(event.windowY) - playerPage.swY
                var dt = (new Date()).getTime() - playerPage.swMs
                if (dt > 1200) return
                var adx = Math.abs(dx)
                var ady = Math.abs(dy)
                var minDy = (playerPage.swY >= playerPage.stageH - 120) ? 160 : 95
                if (ady >= minDy && ady > adx * 1.45) {
                    playerPage.handleVerticalSwipe()
                    return
                }
                if (ady <= 18 && adx <= 18 && dt <= 350 && playerPage.swY <= 120) {
                    playerPage.togglePeekChrome()
                }
            }
        } catch (et) {}
    }

    function openVideo(pUrl, fallbackUri, mime, qual, sizeText, noteText) {
        chromeHideTimer.stop()
        playerPage.playerUrl = pUrl ? ("" + pUrl) : ""
        playerPage.extUri = fallbackUri ? ("" + fallbackUri) : ""
        playerPage.mediaMime = (mime && mime.length > 0) ? ("" + mime) : "video/mp4"
        playerPage.qualityLabel = (qual === "hd") ? "HD" : "SD"
        playerPage.sizeLabel = sizeText ? ("" + sizeText) : ""
        playerPage.durationLabel = ""
        playerPage.stopped = false
        playerPage.active = true
        playerPage.isPlaying = false
        playerPage.peekChrome = false
        playerPage.hasError = false
        playerPage.errorText = ""
        playerPage.loadingPage = true
        playerPage.statusText = (noteText && noteText.length > 0) ? ("" + noteText) : "Đang nạp video..."
        if (playerPage.playerUrl.length === 0) {
            playerPage.loadingPage = false
            playerPage.hasError = true
            playerPage.errorText = "Không có đường dẫn khung phát nội bộ."
            return
        }
        try {
            wv.url = playerPage.playerUrl
        } catch (e0) {
            playerPage.loadingPage = false
            playerPage.hasError = true
            playerPage.errorText = "Không mở được WebView: " + e0
        }
    }

    function reloadVideo() {
        if (playerPage.playerUrl.length === 0) return
        chromeHideTimer.stop()
        playerPage.reloadSeq = playerPage.reloadSeq + 1
        playerPage.stopped = false
        playerPage.active = true
        playerPage.isPlaying = false
        playerPage.peekChrome = false
        playerPage.hasError = false
        playerPage.errorText = ""
        playerPage.loadingPage = true
        playerPage.statusText = "Đang tải lại video..."
        var sep = (playerPage.playerUrl.indexOf("?") === -1) ? "?" : "&"
        try {
            wv.stop()
        } catch (e0) {}
        try {
            wv.url = playerPage.playerUrl + sep + "rv=" + playerPage.reloadSeq
        } catch (e1) {
            playerPage.loadingPage = false
            playerPage.hasError = true
            playerPage.errorText = "Không tải lại được WebView: " + e1
        }
    }

    function stopTimers() {
        chromeHideTimer.stop()
        if (playerPage.stopped) return
        playerPage.stopped = true
        playerPage.active = false
        playerPage.isPlaying = false
        playerPage.peekChrome = false
        try {
            wv.evaluateJavaScript("try{var v=document.getElementById('v');if(v){v.pause();v.removeAttribute('src');v.load();}}catch(e){}")
        } catch (e0) {}
        try {
            wv.stop()
        } catch (e1) {}
        try {
            wv.url = "about:blank"
        } catch (e2) {}
    }

    function closePage() {
        playerPage.stopTimers()
        if (playerPage.hostReady) {
            playerPage.navPane.pop()
        }
    }

    function openExternal() {
        var u = playerPage.extUri
        var m = playerPage.mediaMime
        var canCall = playerPage.hostReady
        playerPage.stopTimers()
        if (canCall) {
            playerPage.navPane.pop()
            if (u && u.length > 0) {
                playerPage.navPane.showToast("Đang mở bằng Media Player ngoài...")
                playerPage.navPane.openMediaExternal(u, m)
            } else {
                playerPage.navPane.showToast("Không có đường dẫn mở ngoài cho video này.")
            }
        }
    }

    function handleWebMsg(raw) {
        if (!playerPage.active || playerPage.stopped) return
        var d = raw ? ("" + raw) : ""
        if (d === "swipe:next" || d === "swipe:prev") {
            playerPage.handleVerticalSwipe()
            return
        }
        if (d === "top_tap") {
            playerPage.togglePeekChrome()
            return
        }
        if (d === "playing") {
            chromeHideTimer.stop()
            playerPage.loadingPage = false
            playerPage.hasError = false
            playerPage.isPlaying = true
            playerPage.peekChrome = false
            playerPage.statusText = ""
            return
        }
        if (d === "need_tap") {
            playerPage.loadingPage = false
            playerPage.isPlaying = false
            playerPage.statusText = "Chạm nút phát giữa màn hình để bắt đầu"
            return
        }
        if (d === "buffering") {
            playerPage.statusText = "Đang nạp thêm dữ liệu..."
            return
        }
        if (d === "paused") {
            chromeHideTimer.stop()
            playerPage.isPlaying = false
            playerPage.peekChrome = false
            playerPage.statusText = "Đang tạm dừng · Vuốt dọc để quay lại"
            return
        }
        if (d === "ended") {
            chromeHideTimer.stop()
            playerPage.isPlaying = false
            playerPage.peekChrome = false
            playerPage.statusText = "Đã phát xong · Chạm nút giữa để xem lại"
            return
        }
        if (d === "reloading") {
            chromeHideTimer.stop()
            playerPage.loadingPage = true
            playerPage.hasError = false
            playerPage.isPlaying = false
            playerPage.peekChrome = false
            playerPage.statusText = "Đang tải lại video..."
            return
        }
        if (d === "open_external") {
            playerPage.openExternal()
            return
        }
        if (d.indexOf("meta:") === 0) {
            var parts = d.split(":")
            if (parts.length >= 3) {
                var dur = playerPage.formatDur(parts[2])
                if (dur.length > 0) playerPage.durationLabel = dur
            }
            return
        }
        if (d.indexOf("error:") === 0) {
            chromeHideTimer.stop()
            var code = parseInt(d.substring(6), 10)
            var msg = "WebView không phát được clip này."
            if (code === 1) msg = "Quá trình nạp video đã bị dừng (mã 1)."
            else if (code === 2) msg = "Lỗi đọc luồng video nội bộ (mã 2)."
            else if (code === 3) msg = "WebView không giải mã được luồng hình hoặc tiếng (mã 3)."
            else if (code === 4) msg = "WebView chưa hỗ trợ định dạng hoặc codec của clip này (mã 4)."
            playerPage.loadingPage = false
            playerPage.isPlaying = false
            playerPage.peekChrome = false
            playerPage.hasError = true
            playerPage.errorText = msg
        }
    }

    // Full-screen DockLayout keeps WebView at constant 1440x1440 while chrome fades away on play
    Container {
        background: Color.create("#000000")
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        layout: DockLayout {}

        attachedObjects: [
            LayoutUpdateHandler {
                id: videoStageLayout
                onLayoutFrameChanged: {
                    if (layoutFrame.width >= 300) {
                        playerPage.stageW = Math.round(layoutFrame.width)
                    }
                    if (layoutFrame.height >= 300) {
                        playerPage.stageH = Math.round(layoutFrame.height)
                    }
                }
            }
        ]

        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            background: Color.create("#000000")
            layout: DockLayout {}
            onTouch: playerPage.handleTouchEvent(event)

            WebView {
                id: wv
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                minWidth: playerPage.stageW
                preferredWidth: playerPage.stageW
                maxWidth: playerPage.stageW
                minHeight: playerPage.stageH
                preferredHeight: playerPage.stageH
                maxHeight: playerPage.stageH
                settings.javaScriptEnabled: true

                onLoadingChanged: {
                    if (!playerPage.active || playerPage.stopped) return
                    if (loadRequest.status == WebLoadStatus.Started) {
                        playerPage.loadingPage = true
                        playerPage.hasError = false
                        playerPage.statusText = "Đang nạp khung phát..."
                    } else if (loadRequest.status == WebLoadStatus.Succeeded) {
                        playerPage.loadingPage = false
                        if (!playerPage.isPlaying && !playerPage.hasError) {
                            playerPage.statusText = "Đang khởi chạy video..."
                        }
                    } else if (loadRequest.status == WebLoadStatus.Failed) {
                        playerPage.loadingPage = false
                        playerPage.isPlaying = false
                        playerPage.hasError = true
                        playerPage.errorText = "Không tải được khung phát WebView nội bộ."
                    }
                }

                onMessageReceived: {
                    playerPage.handleWebMsg(message.data)
                }
            }
        }

        // Translucent top bar (hidden completely while playing unless paused or top edge tapped)
        Container {
            visible: !playerPage.isPlaying || playerPage.peekChrome || playerPage.hasError || playerPage.loadingPage
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Top
            background: Color.create("#CC141414")
            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 10.8 : ((m10.fs && m10.fs >= 130) ? 10.0 : 9.2))
            minHeight: ui.du((m10.fs && m10.fs >= 145) ? 10.8 : ((m10.fs && m10.fs >= 130) ? 10.0 : 9.2))
            leftPadding: ui.du(1.4)
            rightPadding: ui.du(1.8)
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }

            Container {
                preferredWidth: ui.du(7.8)
                verticalAlignment: VerticalAlignment.Fill
                layout: DockLayout {}
                ImageView {
                    imageSource: "asset:///icons/btn_back_white.png"
                    preferredWidth: ui.du(5.4)
                    preferredHeight: ui.du(5.4)
                    scalingMethod: ScalingMethod.AspectFit
                    horizontalAlignment: HorizontalAlignment.Center
                    verticalAlignment: VerticalAlignment.Center
                }
                gestureHandlers: TapHandler {
                    onTapped: playerPage.closePage()
                }
            }

            Label {
                text: playerPage.headerText()
                verticalAlignment: VerticalAlignment.Center
                horizontalAlignment: HorizontalAlignment.Fill
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                textStyle.color: Color.White
                textStyle.fontWeight: FontWeight.Bold
                textStyle.base: SystemDefaults.TextStyles.BodyText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
            }

            Container {
                verticalAlignment: VerticalAlignment.Center
                rightMargin: ui.du(1.2)
                background: Color.create("#2E3033")
                leftPadding: ui.du(1.6)
                rightPadding: ui.du(1.6)
                topPadding: ui.du(1.0)
                bottomPadding: ui.du(1.0)
                Label {
                    text: "Tải lại"
                    verticalAlignment: VerticalAlignment.Center
                    textStyle.color: Color.create("#E4E6EB")
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
                gestureHandlers: TapHandler {
                    onTapped: playerPage.reloadVideo()
                }
            }

            Container {
                verticalAlignment: VerticalAlignment.Center
                background: Color.create("#0866FF")
                leftPadding: ui.du(1.8)
                rightPadding: ui.du(1.8)
                topPadding: ui.du(1.0)
                bottomPadding: ui.du(1.0)
                Label {
                    text: "Mở ngoài"
                    verticalAlignment: VerticalAlignment.Center
                    textStyle.color: Color.White
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
                gestureHandlers: TapHandler {
                    onTapped: playerPage.openExternal()
                }
            }
        }

        // Loading indicator while HTML shell boots
        Container {
            visible: playerPage.loadingPage && !playerPage.hasError
            horizontalAlignment: HorizontalAlignment.Center
            verticalAlignment: VerticalAlignment.Center
            background: Color.create("#CC18191A")
            leftPadding: ui.du(3.2)
            rightPadding: ui.du(3.2)
            topPadding: ui.du(2.4)
            bottomPadding: ui.du(2.4)
            ActivityIndicator {
                running: playerPage.loadingPage && !playerPage.hasError
                horizontalAlignment: HorizontalAlignment.Center
                preferredWidth: ui.du(8.0)
                preferredHeight: ui.du(8.0)
            }
            Label {
                text: playerPage.statusText
                horizontalAlignment: HorizontalAlignment.Center
                topMargin: ui.du(1.2)
                textStyle.color: Color.White
                textStyle.base: SystemDefaults.TextStyles.SmallText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
            }
        }

        // Native fallback dialog overlay on playback or WebView failure
        Container {
            visible: playerPage.hasError
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Center
            leftMargin: ui.du(4.0)
            rightMargin: ui.du(4.0)
            background: Color.create("#EE1C1E21")
            leftPadding: ui.du(3.2)
            rightPadding: ui.du(3.2)
            topPadding: ui.du(3.0)
            bottomPadding: ui.du(3.0)

            Label {
                text: "Chưa phát được trong WebView"
                horizontalAlignment: HorizontalAlignment.Center
                textStyle.color: Color.White
                textStyle.fontWeight: FontWeight.Bold
                textStyle.base: SystemDefaults.TextStyles.BodyText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
            }

            Label {
                text: playerPage.errorText
                multiline: true
                horizontalAlignment: HorizontalAlignment.Fill
                textStyle.textAlign: TextAlign.Center
                topMargin: ui.du(1.0)
                textStyle.base: SystemDefaults.TextStyles.BodyText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                textStyle.color: Color.create("#B0B3B8")
            }

            Container {
                horizontalAlignment: HorizontalAlignment.Center
                topMargin: ui.du(2.4)
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }

                Container {
                    rightMargin: ui.du(1.6)
                    background: Color.create("#3A3B3C")
                    leftPadding: ui.du(2.8)
                    rightPadding: ui.du(2.8)
                    topPadding: ui.du(1.5)
                    bottomPadding: ui.du(1.5)
                    Label {
                        text: "Thử lại"
                        textStyle.color: Color.White
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    gestureHandlers: TapHandler {
                        onTapped: playerPage.reloadVideo()
                    }
                }

                Container {
                    background: Color.create("#0866FF")
                    leftPadding: ui.du(2.8)
                    rightPadding: ui.du(2.8)
                    topPadding: ui.du(1.5)
                    bottomPadding: ui.du(1.5)
                    Label {
                        text: "Mở Media Player"
                        textStyle.color: Color.White
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    gestureHandlers: TapHandler {
                        onTapped: playerPage.openExternal()
                    }
                }
            }
        }

        // Subtle status bar (hidden completely once playing)
        Container {
            visible: (!playerPage.isPlaying || playerPage.peekChrome) && !playerPage.hasError && playerPage.statusText.length > 0
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Bottom
            background: Color.create("#CC141414")
            leftPadding: ui.du(2.2)
            rightPadding: ui.du(2.2)
            topPadding: ui.du(1.0)
            bottomPadding: ui.du(1.0)
            Label {
                text: playerPage.statusText
                horizontalAlignment: HorizontalAlignment.Center
                textStyle.textAlign: TextAlign.Center
                textStyle.color: Color.create("#B0B3B8")
                textStyle.base: SystemDefaults.TextStyles.SmallText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
            }
        }
    }
}
