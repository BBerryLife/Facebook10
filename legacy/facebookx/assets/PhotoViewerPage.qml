// FacebookX v0.4.36 - PhotoViewerPage (Xem album anh, phong to, luu anh) - Cascades 1.4, ES5 JS only.
import bb.cascades 1.4
import bb.system 1.2

Page {
    id: viewerPage
    actionBarVisibility: ChromeVisibility.Hidden

    property bool isSubPage: true
    property bool isEntityPage: false
    property variant navPane: null
    property bool hostReady: false
    property string base: "http://127.0.0.1:47835"
    property string photosJson: "[]"
    property string localsJson: "[]"
    property int curIndex: 0
    property int totalCount: 0
    property string currentUri: ""
    property string currentLocal: ""
    property string currentUrl: ""
    property bool loadingImg: false
    property bool savingImg: false
    property string statusNote: ""
    property double zoomScale: 1.0
    property int fetchSeq: 0
    property bool hasPostVideo: false
    property int videoSlot: -1

    function authToken() {
        return (typeof m10 !== "undefined" && m10.token) ? m10.token : (viewerPage.hostReady ? viewerPage.navPane.getToken() : "")
    }

    function parseList(raw) {
        if (!raw || raw.length === 0) return []
        try {
            var a = JSON.parse(raw)
            return (a && a.length >= 0) ? a : []
        } catch (e) {
            return []
        }
    }

    function toFileUri(p) {
        if (!p || p.length === 0) return ""
        return (p.indexOf("file://") === 0) ? p : ("file://" + p)
    }

    function stripFileUri(p) {
        if (!p || p.length === 0) return ""
        return (p.indexOf("file://") === 0) ? p.substring(7) : p
    }

    function openAt(idx) {
        var urls = viewerPage.parseList(viewerPage.photosJson)
        var locs = viewerPage.parseList(viewerPage.localsJson)
        var n = urls.length > locs.length ? urls.length : locs.length
        viewerPage.totalCount = n
        if (n <= 0) {
            viewerPage.statusNote = "Không có ảnh để hiển thị."
            return
        }
        var target = idx
        if (target < 0) target = 0
        if (target >= n) target = n - 1
        viewerPage.curIndex = target
        viewerPage.zoomScale = 1.0
        viewerPage.statusNote = ""
        try { photoScroll.zoomToPoint(0, 0, 1.0, ScrollAnimation.None) } catch (ez) {}

        var rawLoc = (target < locs.length && locs[target]) ? ("" + locs[target]) : ""
        var rawUrl = (target < urls.length && urls[target]) ? ("" + urls[target]) : ""
        viewerPage.currentLocal = viewerPage.stripFileUri(rawLoc)
        viewerPage.currentUrl = rawUrl

        if (rawLoc.length > 0) {
            viewerPage.loadingImg = false
            viewerPage.currentUri = viewerPage.toFileUri(rawLoc)
            return
        }
        viewerPage.currentUri = ""
        if (rawUrl.length === 0) {
            viewerPage.statusNote = "Ảnh này chưa có đường dẫn tải."
            return
        }
        viewerPage.fetchRemote(target, rawUrl)
    }

    function fetchRemote(idx, rawUrl) {
        viewerPage.fetchSeq = viewerPage.fetchSeq + 1
        var mySeq = viewerPage.fetchSeq
        viewerPage.loadingImg = true
        viewerPage.statusNote = ""
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            if (mySeq !== viewerPage.fetchSeq) return
            viewerPage.loadingImg = false
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok || !r.local_path) {
                viewerPage.statusNote = (r && r.error) ? r.error : ("Chưa tải được ảnh (HTTP " + x.status + ").")
                return
            }
            var locs = viewerPage.parseList(viewerPage.localsJson)
            while (locs.length <= idx) locs.push("")
            locs[idx] = r.local_path
            viewerPage.localsJson = JSON.stringify(locs)
            viewerPage.currentLocal = r.local_path
            viewerPage.currentUri = viewerPage.toFileUri(r.local_path)
        }
        x.open("POST", viewerPage.base + "/api/image/fetch", true)
        var tok = viewerPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.setRequestHeader("Content-Type", "application/json")
        x.send(JSON.stringify({
            "url": rawUrl,
            "max_width": 1440
        }))
    }

    function stepZoom(dir) {
        var levels = [1.0, 1.5, 2.0, 3.0, 4.0]
        var cur = viewerPage.zoomScale
        var best = 0
        for (var i = 0; i < levels.length; i++) {
            if (Math.abs(levels[i] - cur) < Math.abs(levels[best] - cur)) best = i
        }
        var next = best + dir
        if (next < 0) next = 0
        if (next >= levels.length) next = levels.length - 1
        viewerPage.zoomScale = levels[next]
    }

    function resetZoom() {
        viewerPage.zoomScale = 1.0
        try { photoScroll.zoomToPoint(0, 0, 1.0, ScrollAnimation.Default) } catch (ez) {}
    }

    function zoomLabel() {
        if (viewerPage.zoomScale === 1.5) return "1.5x"
        return Math.round(viewerPage.zoomScale) + "x"
    }

    function saveCurrentPhoto() {
        if (viewerPage.savingImg) return
        if (viewerPage.currentLocal.length === 0 && viewerPage.currentUrl.length === 0) {
            viewerPage.statusNote = "Chưa có ảnh để lưu."
            return
        }
        viewerPage.savingImg = true
        viewerPage.statusNote = "Đang lưu ảnh vào máy..."
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            viewerPage.savingImg = false
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) {
                viewerPage.statusNote = (r && r.error) ? r.error : ("Không lưu được ảnh (HTTP " + x.status + ").")
                return
            }
            var lbl = r.saved_label ? ("Đã lưu: " + r.saved_label) : "Đã lưu ảnh vào máy."
            viewerPage.statusNote = lbl
            if (viewerPage.hostReady) viewerPage.navPane.showToast(lbl)
        }
        x.open("POST", viewerPage.base + "/api/image/save", true)
        var tok = viewerPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.setRequestHeader("Content-Type", "application/json")
        x.send(JSON.stringify({
            "local_path": viewerPage.currentLocal,
            "url": viewerPage.currentUrl
        }))
    }

    Container {
        background: Color.create("#000000")
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        layout: StackLayout {
            orientation: LayoutOrientation.TopToBottom
        }

        // Top dark bar
        Container {
            background: Color.create("#141414")
            horizontalAlignment: HorizontalAlignment.Fill
            preferredHeight: ui.du(9.2)
            leftPadding: ui.du(1.6)
            rightPadding: ui.du(2.0)
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }

            Container {
                preferredWidth: ui.du(8.0)
                verticalAlignment: VerticalAlignment.Fill
                layout: DockLayout {}
                ImageView {
                    imageSource: "asset:///icons/btn_back_white.png"
                    preferredWidth: ui.du(5.6)
                    preferredHeight: ui.du(5.6)
                    scalingMethod: ScalingMethod.AspectFit
                    horizontalAlignment: HorizontalAlignment.Center
                    verticalAlignment: VerticalAlignment.Center
                }
                gestureHandlers: TapHandler {
                    onTapped: {
                        if (viewerPage.hostReady) viewerPage.navPane.pop()
                    }
                }
            }

            Label {
                text: viewerPage.totalCount > 0 ? ((viewerPage.curIndex + 1) + " / " + viewerPage.totalCount) : "Ảnh"
                verticalAlignment: VerticalAlignment.Center
                horizontalAlignment: HorizontalAlignment.Center
                textStyle.textAlign: TextAlign.Center
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                textStyle.color: Color.White
                textStyle.fontWeight: FontWeight.Bold
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 8.6 * (m10.fs ? m10.fs : 100) / 100
            }

            Container {
                verticalAlignment: VerticalAlignment.Center
                background: viewerPage.savingImg ? Color.create("#3A3B3C") : Color.create("#0866FF")
                leftPadding: ui.du(1.8)
                rightPadding: ui.du(2.0)
                topPadding: ui.du(1.0)
                bottomPadding: ui.du(1.0)
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                ImageView {
                    imageSource: "asset:///icons/ic_download_white.png"
                    preferredWidth: ui.du(3.8)
                    preferredHeight: ui.du(3.8)
                    scalingMethod: ScalingMethod.AspectFit
                    verticalAlignment: VerticalAlignment.Center
                }
                Label {
                    leftMargin: ui.du(0.8)
                    text: viewerPage.savingImg ? "Đang lưu" : "Lưu ảnh"
                    verticalAlignment: VerticalAlignment.Center
                    textStyle.color: Color.White
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 7.4 * (m10.fs ? m10.fs : 100) / 100
                }
                gestureHandlers: TapHandler {
                    onTapped: viewerPage.saveCurrentPhoto()
                }
            }
        }

        // Main pinch/button zoomable image canvas
        Container {
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            background: Color.create("#000000")
            layout: DockLayout {}

            ScrollView {
                id: photoScroll
                scrollRole: ScrollRole.Main
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                scrollViewProperties.scrollMode: ScrollMode.Both
                scrollViewProperties.pinchToZoomEnabled: true
                scrollViewProperties.minContentScale: 1.0
                scrollViewProperties.maxContentScale: 4.0

                Container {
                    minWidth: 1440
                    minHeight: 1120
                    preferredWidth: Math.round(1440 * viewerPage.zoomScale)
                    preferredHeight: Math.round(1120 * viewerPage.zoomScale)
                    background: Color.create("#000000")
                    layout: DockLayout {}

                    ImageView {
                        visible: viewerPage.currentUri.length > 0
                        imageSource: viewerPage.currentUri
                        preferredWidth: Math.round(1440 * viewerPage.zoomScale)
                        preferredHeight: Math.round(1120 * viewerPage.zoomScale)
                        scalingMethod: ScalingMethod.AspectFit
                        horizontalAlignment: HorizontalAlignment.Center
                        verticalAlignment: VerticalAlignment.Center
                    }
                }
            }

            Container {
                visible: viewerPage.loadingImg
                horizontalAlignment: HorizontalAlignment.Center
                verticalAlignment: VerticalAlignment.Center
                ActivityIndicator {
                    running: viewerPage.loadingImg
                    preferredWidth: ui.du(8.0)
                    preferredHeight: ui.du(8.0)
                    horizontalAlignment: HorizontalAlignment.Center
                }
                Label {
                    topMargin: ui.du(1.4)
                    text: "Đang tải ảnh nét cao..."
                    horizontalAlignment: HorizontalAlignment.Center
                    textStyle.color: Color.White
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
            }

            Container {
                visible: viewerPage.hasPostVideo && (viewerPage.videoSlot < 0 || viewerPage.curIndex === viewerPage.videoSlot)
                horizontalAlignment: HorizontalAlignment.Center
                verticalAlignment: VerticalAlignment.Bottom
                bottomMargin: viewerPage.statusNote.length > 0 ? ui.du(7.2) : ui.du(2.4)
                leftPadding: ui.du(2.6)
                rightPadding: ui.du(2.6)
                topPadding: ui.du(1.4)
                bottomPadding: ui.du(1.4)
                background: Color.create("#E60866FF")
                Label {
                    text: "▶ Bài có kèm video — chạm để quay lại phát"
                    textStyle.color: Color.White
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 7.4 * (m10.fs ? m10.fs : 100) / 100
                }
                gestureHandlers: TapHandler {
                    onTapped: {
                        if (viewerPage.hostReady) viewerPage.navPane.pop()
                    }
                }
            }

            Container {
                visible: viewerPage.statusNote.length > 0
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Bottom
                leftPadding: ui.du(2.4)
                rightPadding: ui.du(2.4)
                topPadding: ui.du(1.2)
                bottomPadding: ui.du(1.2)
                background: Color.create("#CC1C1E21")
                Label {
                    multiline: true
                    horizontalAlignment: HorizontalAlignment.Fill
                    textStyle.textAlign: TextAlign.Center
                    text: viewerPage.statusNote
                    textStyle.color: Color.White
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
            }
        }

        // Bottom nav & zoom controls
        Container {
            background: Color.create("#141414")
            horizontalAlignment: HorizontalAlignment.Fill
            preferredHeight: ui.du(8.6)
            leftPadding: ui.du(1.8)
            rightPadding: ui.du(1.8)
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }

            Container {
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1.4
                }
                verticalAlignment: VerticalAlignment.Center
                preferredHeight: ui.du(6.4)
                rightMargin: ui.du(1.0)
                background: viewerPage.curIndex > 0 ? Color.create("#2C2D30") : Color.create("#1B1C1E")
                layout: DockLayout {}
                Label {
                    text: "‹ Trước"
                    horizontalAlignment: HorizontalAlignment.Center
                    verticalAlignment: VerticalAlignment.Center
                    textStyle.color: viewerPage.curIndex > 0 ? Color.White : Color.create("#55575A")
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 7.4 * (m10.fs ? m10.fs : 100) / 100
                }
                gestureHandlers: TapHandler {
                    onTapped: {
                        if (viewerPage.curIndex > 0) viewerPage.openAt(viewerPage.curIndex - 1)
                    }
                }
            }

            Container {
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                verticalAlignment: VerticalAlignment.Center
                preferredHeight: ui.du(6.4)
                rightMargin: ui.du(0.8)
                background: Color.create("#2C2D30")
                layout: DockLayout {}
                Label {
                    text: "−"
                    horizontalAlignment: HorizontalAlignment.Center
                    verticalAlignment: VerticalAlignment.Center
                    textStyle.color: Color.White
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 10.5 * (m10.fs ? m10.fs : 100) / 100
                }
                gestureHandlers: TapHandler {
                    onTapped: viewerPage.stepZoom(-1)
                }
            }

            Container {
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                verticalAlignment: VerticalAlignment.Center
                preferredHeight: ui.du(6.4)
                rightMargin: ui.du(0.8)
                background: Color.create("#2C2D30")
                layout: DockLayout {}
                Label {
                    text: viewerPage.zoomLabel()
                    horizontalAlignment: HorizontalAlignment.Center
                    verticalAlignment: VerticalAlignment.Center
                    textStyle.color: Color.create("#4599FF")
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 7.5 * (m10.fs ? m10.fs : 100) / 100
                }
                gestureHandlers: TapHandler {
                    onTapped: viewerPage.resetZoom()
                }
            }

            Container {
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                verticalAlignment: VerticalAlignment.Center
                preferredHeight: ui.du(6.4)
                rightMargin: ui.du(1.0)
                background: Color.create("#2C2D30")
                layout: DockLayout {}
                Label {
                    text: "+"
                    horizontalAlignment: HorizontalAlignment.Center
                    verticalAlignment: VerticalAlignment.Center
                    textStyle.color: Color.White
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 10.5 * (m10.fs ? m10.fs : 100) / 100
                }
                gestureHandlers: TapHandler {
                    onTapped: viewerPage.stepZoom(1)
                }
            }

            Container {
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1.4
                }
                verticalAlignment: VerticalAlignment.Center
                preferredHeight: ui.du(6.4)
                background: (viewerPage.curIndex + 1 < viewerPage.totalCount) ? Color.create("#2C2D30") : Color.create("#1B1C1E")
                layout: DockLayout {}
                Label {
                    text: "Sau ›"
                    horizontalAlignment: HorizontalAlignment.Center
                    verticalAlignment: VerticalAlignment.Center
                    textStyle.color: (viewerPage.curIndex + 1 < viewerPage.totalCount) ? Color.White : Color.create("#55575A")
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 7.4 * (m10.fs ? m10.fs : 100) / 100
                }
                gestureHandlers: TapHandler {
                    onTapped: {
                        if (viewerPage.curIndex + 1 < viewerPage.totalCount) viewerPage.openAt(viewerPage.curIndex + 1)
                    }
                }
            }
        }
    }
}
