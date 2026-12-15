// FacebookX v0.4.36 Bootloader Shell for BlackBerry Passport - Cascades 1.4, ES5 JS only.
import bb.cascades 1.4
import QtQuick 1.0 as QQ

NavigationPane {
    id: shell
    peekEnabled: false

    // Vuot tu dinh man hinh xuong: Gioi thieu ben trai, Cai dat ben phai (giong MessengerX)
    Menu.definition: MenuDefinition {
        helpAction: HelpActionItem {
            title: "Giới thiệu"
            onTriggered: shell.openAbout()
        }
        settingsAction: SettingsActionItem {
            title: "Cài đặt"
            onTriggered: shell.openSettings()
        }
    }

    property variant appPage: null
    property bool appLoaded: false
    property variant appComp: null
    property variant utilComp: null
    property string lastErr: ""
    property string videoMode: "webview"
    property bool videoModeDirty: false
    property bool reelsAutoPlay: true
    property string reelsPlayMode: "auto_overlay"
    property bool reelsAutoDirty: false

    function safeFs(p) {
        var v = parseInt(p, 10)
        if (v !== 85 && v !== 100 && v !== 115 && v !== 130 && v !== 150) return 100
        return v
    }

    function applyDark(on) {
        var b = on ? true : false
        if (typeof m10 !== "undefined") {
            m10.dark = b
        }
        try {
            Application.themeSupport.setVisualStyle(b ? VisualStyle.Dark : VisualStyle.Bright)
        } catch (e) {}
    }

    function applyFont(p) {
        var v = shell.safeFs(p)
        if (typeof m10 !== "undefined") {
            m10.fs = v
        }
    }

    function saveSetting(payload) {
        var x = new XMLHttpRequest()
        x.open("POST", "http://127.0.0.1:47835/api/settings", true)
        if (typeof m10 !== "undefined" && m10.token) {
            x.setRequestHeader("X-M10", m10.token)
        }
        x.setRequestHeader("Content-Type", "application/json")
        x.send(JSON.stringify(payload))
    }

    function setDark(on) {
        var b = on ? true : false
        shell.applyDark(b)
        shell.saveSetting({ "dark": b })
    }

    function setFont(p) {
        var v = shell.safeFs(p)
        shell.applyFont(v)
        shell.saveSetting({ "font": v })
    }

    function safeVideoMode(m) {
        var s = m ? ("" + m) : ""
        if (s !== "webview" && s !== "card_view" && s !== "card_http" && s !== "external") {
            return "webview"
        }
        return s
    }

    function applyVideoMode(m) {
        if (shell.videoModeDirty) return
        shell.videoMode = shell.safeVideoMode(m)
    }

    function setVideoMode(m) {
        var v = shell.safeVideoMode(m)
        shell.videoModeDirty = true
        shell.videoMode = v
        shell.saveSetting({ "video_mode": v })
    }

    function safeReelsPlayMode(m) {
        var s = m ? ("" + m) : ""
        if (s !== "tap_clean" && s !== "auto_clean" && s !== "auto_overlay") {
            return "auto_overlay"
        }
        return s
    }

    function applyReelsPlayMode(m) {
        if (shell.reelsAutoDirty) return
        var v = shell.safeReelsPlayMode(m)
        shell.reelsPlayMode = v
        shell.reelsAutoPlay = (v !== "tap_clean")
    }

    function setReelsPlayMode(m) {
        var v = shell.safeReelsPlayMode(m)
        shell.reelsAutoDirty = true
        shell.reelsPlayMode = v
        shell.reelsAutoPlay = (v !== "tap_clean")
        if (v !== "tap_clean" && shell.videoMode !== "webview") {
            shell.videoModeDirty = true
            shell.videoMode = "webview"
            shell.saveSetting({ "video_mode": "webview", "reels_play_mode": v, "reels_autoplay": true })
            return
        }
        shell.saveSetting({ "reels_play_mode": v, "reels_autoplay": (v !== "tap_clean") })
    }

    function applyReelsAutoPlay(on) {
        if (shell.reelsAutoDirty) return
        var v = on ? "auto_overlay" : "tap_clean"
        shell.reelsPlayMode = v
        shell.reelsAutoPlay = on ? true : false
    }

    function setReelsAutoPlay(on) {
        shell.setReelsPlayMode(on ? "auto_overlay" : "tap_clean")
    }

    function openUtilityPage(filename, objName, label, bindShell) {
        var n = shell.count()
        for (var i = 0; i < n; i++) {
            var existing = shell.at(i)
            if (existing && existing.objectName === objName) return
        }
        var c = null
        var err = ""
        try {
            c = Qt.createComponent(filename)
        } catch (e1) {
            err = "" + e1
            c = null
        }
        if (!c || c.status === 3) {
            if (c && c.status === 3) {
                try { err = c.errorString() } catch (e2) {}
            }
            try {
                var c2 = Qt.createComponent("asset:///" + filename)
                if (c2 && c2.status === 1) c = c2
            } catch (e3) {}
        }
        shell.utilComp = c
        if (!c || c.status !== 1) {
            if (shell.appLoaded) shell.appPage.showLoadErr(label, err)
            return
        }
        var p = null
        try {
            p = c.createObject(shell)
        } catch (e4) {
            if (shell.appLoaded) shell.appPage.showLoadErr(label, "" + e4)
            return
        }
        if (!p) {
            if (shell.appLoaded) shell.appPage.showLoadErr(label, "Không khởi tạo được trang " + label)
            return
        }
        p.isSubPage = true
        if (bindShell) {
            p.shellRef = shell
            p.shellRefReady = true
        }
        if (shell.appLoaded) {
            try { shell.appPage.stopReelInline(false) } catch (esr) {}
            shell.appPage.pageDepth = shell.appPage.pageDepth + 1
        }
        shell.peekEnabled = true
        shell.push(p)
    }

    function openAbout() {
        shell.openUtilityPage("AboutPage.qml", "aboutPage", "Giới thiệu", false)
    }

    function openSettings() {
        shell.openUtilityPage("SettingsPage.qml", "settingsPage", "Cài đặt", true)
    }

    onPopTransitionEnded: {
        if (page && typeof page.stopTimers === "function") {
            try { page.stopTimers() } catch (est) {}
        }
        if (page && page.isSubPage) {
            if (shell.appLoaded) {
                if (page.isEntityPage) {
                    shell.appPage.clearActiveEntity()
                }
                if (page.isProfilePage) {
                    shell.appPage.clearActiveProfile()
                }
                if (shell.appPage.pageDepth > 0) {
                    shell.appPage.pageDepth = shell.appPage.pageDepth - 1
                }
                shell.peekEnabled = (shell.appPage.pageDepth > 0)
                if (shell.appPage.pageDepth === 0) {
                    try {
                        if (page.objectName === "settingsPage") {
                            shell.appPage.reelAutoSuppressKey = ""
                            shell.appPage.reelHudVisible = true
                        }
                        shell.appPage.scheduleReelAutoPlay()
                    } catch (ear) {}
                }
            }
            page.destroy()
        } else if (shell.appLoaded) {
            shell.appLoaded = false
            shell.peekEnabled = false
            shell.showErr("Trang chính đã đóng bất ngờ. Anh bấm Thử mở lại nhé.")
        }
    }

    function showErr(msg) {
        shell.lastErr = msg
        statusTitle.text = "Không mở được giao diện chính (v0.4.36)"
        statusTitle.textStyle.color = Color.create("#C92A2A")
        statusLbl.text = msg
        statusLbl.textStyle.color = Color.create("#C92A2A")
        hintLbl.visible = true
        retryBtn.visible = true
    }

    function finishLoad(c, prevErr) {
        if (!c) {
            shell.showErr("Bước 1/3 lỗi: component rỗng.\n" + prevErr)
            return
        }
        if (c.status === 2) {
            statusLbl.text = "Bước 1/3: Đang đọc tệp AppPage.qml..."
            return
        }
        if (c.status !== 1) {
            var es = ""
            try { es = c.errorString() } catch (e0) { es = "" + e0 }
            var out = "Bước 1/3 lỗi biên dịch AppPage.qml (status=" + c.status + "):\n" + es
            if (prevErr && prevErr.length > 0 && prevErr !== es) {
                out = out + "\n--- Thử trước đó ---\n" + prevErr
            }
            shell.showErr(out)
            return
        }
        statusLbl.text = "Bước 2/3: Đang khởi tạo giao diện chính..."
        var p = null
        var cerr = ""
        try {
            p = c.createObject(shell)
        } catch (e1) {
            cerr = "createObject(shell): " + e1
            p = null
        }
        if (!p) {
            try {
                var es2 = c.errorString()
                if (es2 && es2.length > 0) cerr = cerr + "\nerrorString: " + es2
            } catch (e2) {}
            try {
                var cd = Qt.createQmlObject('import bb.cascades 1.4\nComponentDefinition { source: "AppPage.qml" }', shell, "cdApp")
                if (cd) p = cd.createObject()
            } catch (e3) {
                cerr = cerr + "\nComponentDefinition: " + e3
                p = null
            }
        }
        if (!p) {
            shell.showErr("Bước 2/3 lỗi khởi tạo AppPage.qml:\n" + cerr)
            return
        }
        try {
            p.shell = shell
            p.shellReady = true
            shell.appPage = p
            shell.appLoaded = true
            statusLbl.text = "Bước 3/3: Đang hiển thị FacebookX..."
            shell.push(p)
        } catch (e4) {
            shell.appLoaded = false
            shell.showErr("Bước 3/3 lỗi đẩy trang (push):\n" + e4)
            return
        }
        try {
            p.startApp()
        } catch (e5) {
            statusLbl.text = "Cảnh báo startApp: " + e5
        }
    }

    function loadApp() {
        if (shell.appLoaded) return
        statusTitle.text = "Đang mở FacebookX v0.4.36"
        statusTitle.textStyle.color = m10.dark ? Color.create("#E4E6EB") : Color.create("#050505")
        statusLbl.textStyle.color = m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
        statusLbl.text = "Bước 1/3: Đang nạp giao diện..."
        hintLbl.visible = false
        retryBtn.visible = false

        var c = null
        var err1 = ""
        try {
            c = Qt.createComponent("AppPage.qml")
        } catch (e1) {
            err1 = "AppPage.qml: " + e1
            c = null
        }
        if (!c || c.status === 3) {
            if (c && c.status === 3) {
                try { err1 = c.errorString() } catch (e2) { err1 = "" + e2 }
            }
            var c2 = null
            try {
                c2 = Qt.createComponent("asset:///AppPage.qml")
            } catch (e3) {
                err1 = err1 + "\nasset:///AppPage.qml: " + e3
                c2 = null
            }
            if (c2 && c2.status !== 3) {
                c = c2
            } else if (c2 && c2.status === 3 && err1.length === 0) {
                c = c2
            }
        }
        shell.appComp = c
        if (c && c.status === 2) {
            try {
                c.statusChanged.connect(function() {
                    shell.finishLoad(shell.appComp, err1)
                })
            } catch (e4) {
                shell.showErr("Lỗi gắn statusChanged: " + e4)
            }
            return
        }
        shell.finishLoad(c, err1)
    }

    onCreationCompleted: {
        if (typeof m10 !== "undefined") {
            if (!m10.fs) m10.fs = 100
            if (typeof m10.dark === "undefined") m10.dark = false
        }
        launchTimer.start()
    }

    attachedObjects: [
        QQ.Timer {
            id: launchTimer
            interval: 100
            repeat: false
            onTriggered: shell.loadApp()
        }
    ]

    Page {
        actionBarVisibility: ChromeVisibility.Hidden
        Container {
            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            layout: StackLayout {
                orientation: LayoutOrientation.TopToBottom
            }

            Container {
                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                horizontalAlignment: HorizontalAlignment.Fill
                preferredHeight: ui.du(9.2)
                leftPadding: ui.du(2.6)
                rightPadding: ui.du(2.6)
                layout: DockLayout {}
                Container {
                    verticalAlignment: VerticalAlignment.Center
                    horizontalAlignment: HorizontalAlignment.Left
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    Label {
                        text: "facebook"
                        verticalAlignment: VerticalAlignment.Center
                        textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.fontSize: FontSize.PointValue
                        textStyle.fontSizeValue: 14.2 * Math.min(115, m10.fs ? m10.fs : 100) / 100
                    }
                    Label {
                        leftMargin: ui.du(1.1)
                        text: "v0.4.36"
                        verticalAlignment: VerticalAlignment.Center
                        textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                }
            }
            Container {
                background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                preferredHeight: 1
                horizontalAlignment: HorizontalAlignment.Fill
            }

            ScrollView {
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    leftPadding: ui.du(3)
                    rightPadding: ui.du(3)
                    topPadding: ui.du(4)
                    bottomPadding: ui.du(3)
                    Container {
                        background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(2.8)
                        rightPadding: ui.du(2.8)
                        topPadding: ui.du(3.0)
                        bottomPadding: ui.du(3.0)
                        Label {
                            id: statusTitle
                            text: "Đang mở FacebookX v0.4.36"
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        Label {
                            id: statusLbl
                            topMargin: ui.du(1.2)
                            text: "Đang chuẩn bị giao diện..."
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        Label {
                            id: hintLbl
                            visible: false
                            topMargin: ui.du(1.6)
                            text: "Anh chụp lại màn hình chữ đỏ này gửi Bé để Bé sửa dứt điểm ngay nhé."
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        Button {
                            id: retryBtn
                            visible: false
                            topMargin: ui.du(2)
                            text: "Thử mở lại"
                            horizontalAlignment: HorizontalAlignment.Fill
                            onClicked: shell.loadApp()
                        }
                    }
                }
            }
        }
    }
}
