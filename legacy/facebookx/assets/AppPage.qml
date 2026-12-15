// FacebookX v0.4.36 AppPage for BlackBerry Passport (1440x1440) - Cascades 1.4, ES5 JS only.
import bb.cascades 1.4
import QtQuick 1.0 as QQ
import bb.system 1.2

Page {
    id: nav
    actionBarVisibility: ChromeVisibility.Hidden
    property bool isSubPage: false
    property bool isEntityPage: false
    property variant shell: null
    property bool shellReady: false
    property variant subComp: null
    property string lastMediaUri: ""
    property bool cardPending: false
    property string cardPendingUri: ""
    property string cardPendingMime: "video/mp4"
    property string cardModeTag: "card_view"
    property string cardSizeSuffix: ""
    property bool reelOverlayOpen: false
    property bool reelPlaying: false
    property bool reelLoadingPage: false
    property bool reelHasError: false
    property bool reelPeekChrome: false
    property bool reelPreparingInline: false
    property int reelReqSeq: 0
    property int reelReloadSeq: 0
    property int appRootW: 1440
    property int appRootH: 1440
    property int reelStageW: 1440
    property int reelStageH: 1241
    property double lastCardActMs: 0
    property string reelPlayerUrl: ""
    property string reelExtUri: ""
    property string reelMime: "video/mp4"
    property string reelQual: "SD"
    property string reelSizeLabel: ""
    property string reelDurLabel: ""
    property string reelStatusText: ""
    property string reelErrorText: ""
    property string reelActiveKey: ""
    property string reelAutoSuppressKey: ""
    property bool reelSwDown: false
    property int reelSwX: 0
    property int reelSwY: 0
    property double reelSwMs: 0
    property double reelLastSwipeMs: 0
    property double reelLastTopTapMs: 0
    property int bottomBarH: 199
    property bool reelKeepHud: false
    property bool reelHudVisible: true
    property bool reelNeedTap: false
    property double reelLastHudTapMs: 0
    property string reelHudAuthor: "Reels Facebook"
    property bool reelHudHasAvatar: false
    property string reelHudAvatarUri: ""
    property string reelHudAvatarFallback: "asset:///icons/av_0.png"
    property string reelHudInitial: "R"
    property bool reelHudHasMeta: false
    property string reelHudMetaLine: ""
    property string reelHudCaption: ""
    property string reelHudStatsLine: "↑ Vuốt dọc để chuyển Reel"
    property bool reelHudLiked: false
    property string reelHudRxIcon: "asset:///icons/ic_like.png"
    property string reelHudLikeLabel: "Thích"
    property string reelHudCommentLabel: "B.luận"
    property bool reelHudHasHD: false
    property string reelHudCounter: ""
    property variant dynOpener: null
    property bool dynOpenerReady: false
    property variant messxOpener: null
    property bool messxOpenerReady: false
    property variant activeEntityPage: null
    property bool activeEntityReady: false
    property variant activeProfilePage: null
    property bool activeProfileReady: false

    property string base: "http://127.0.0.1:47835"
    property bool engineUp: false
    property string coreVersion: "fbcore-0.4.36"
    property int bootTries: 0
    property bool bootFailed: false
    property int pageDepth: 0
    property bool uiPrefsApplied: false

    property bool loggedIn: false
    property string loginMode: "password"
    property string loginFlow: "ios"
    property bool busy: false
    property string busyText: ""
    property string errorMsg: ""

    // Active Bloks login step (explicit bools; never compare variant to null in Qt4)
    property bool hasLoginStep: false
    property string stepType: ""
    property string stepInstr: ""
    property string stepFieldId: ""
    property string stepFieldLabel: "Mã xác thực"
    property bool stepFieldSecret: false
    property string stepWaitData: ""
    property bool stepCanCancel: false
    property string opt0: ""
    property string opt1: ""
    property string opt2: ""
    property string opt3: ""

    // Account state
    property string userMasked: ""
    property string displayName: ""
    property string selfAvatarUri: ""
    property string authMethod: ""
    property string cookieKeysText: ""
    property bool cookieFileExists: false
    property bool reportExists: false
    property int reportBytes: 0
    property string reportPath: "Documents/facebookx1/fbx_khao_sat.txt"

    // Capabilities (Relay auto-discovery)
    property bool capCanLike: false
    property bool capCanComment: false
    property bool capCanLoadComments: false
    property bool capCanPost: false
    property int capTotalDocs: 0
    property string capRev: ""
    property bool discovering: false

    // Tab navigation: feed | videos | groups | notifs | search | settings
    property string tab: "feed"

    // Batch-boundary lookahead prefetch config (20 posts per batch, last 40 persisted)
    property int batchSize: 20
    property int reelsBatchSize: 10
    property int reelsCardH: 1241
    property bool reelsBootScheduled: false
    property bool reelsHydrating: false
    property int videosCurIdx: 0
    property int videosTopupTries: 0
    property int feedTopupTries: 0
    property bool hasNativeFirstVisible: false

    // Feed tab + filter (#1)
    property string feedFilter: "all"
    property bool feedLoaded: false
    property bool feedLoading: false
    property bool feedLoadingMore: false
    property bool feedHasMore: false
    property string feedMeta: ""
    property string feedError: ""
    property int feedCount: 0
    property double feedMoreAfter: 0
    property int feedNextTriggerIdx: -1
    property bool feedUserScrolled: false
    property bool feedScrolling: false
    property int feedMaxSeenIdx: -1
    property int feedHintLastIdx: -1
    property double feedHintLastAt: 0
    property double feedInitAt: 0
    property double feedBatchLoadedAt: 0
    property int feedReqGen: 0
    property int feedMediaSeq: 0
    property int feedMediaPending: 0
    property bool feedMediaPolling: false
    property int feedMediaErrs: 0
    property bool feedToppingUp: false

    // Videos / Reels tab
    property bool videosLoaded: false
    property bool videosLoading: false
    property bool videosLoadingMore: false
    property bool videosHasMore: false
    property string videosMeta: ""
    property string videosError: ""
    property int videosCount: 0
    property bool videoPreparing: false
    property double videosMoreAfter: 0
    property int videosNextTriggerIdx: -1
    property bool videosUserScrolled: false
    property bool videosScrolling: false
    property int videosMaxSeenIdx: -1
    property double videosInitAt: 0
    property double videosBatchLoadedAt: 0
    property int videosReqGen: 0
    property int videosMediaSeq: 0
    property int videosMediaPending: 0
    property bool videosMediaPolling: false
    property int videosMediaErrs: 0
    property bool videosToppingUp: false

    // Groups tab
    property string groupSubTab: "posts"
    property bool groupsLoaded: false
    property bool groupsLoading: false
    property bool groupsLoadingMore: false
    property bool groupsHasMore: false
    property string groupsMeta: ""
    property string groupsError: ""
    property int groupPostCount: 0
    property int groupCount: 0
    property double groupsMoreAfter: 0
    property int groupsNextTriggerIdx: -1
    property bool groupsUserScrolled: false
    property bool groupsScrolling: false
    property int groupsMaxSeenIdx: -1
    property double groupsInitAt: 0
    property double groupsBatchLoadedAt: 0
    property int groupsReqGen: 0
    property int groupsMediaSeq: 0
    property int groupsMediaPending: 0
    property bool groupsMediaPolling: false
    property int groupsMediaErrs: 0
    property bool groupsToppingUp: false

    // Notifications tab
    property bool notifsLoaded: false
    property bool notifsLoading: false
    property bool notifsHasMore: false
    property string notifsMeta: ""
    property string notifsError: ""
    property int notifCount: 0
    property int notifUnread: 0
    property double notifsMoreAfter: 0
    property int notifAvatarSeq: 0
    property int notifAvatarPending: 0
    property bool notifAvatarPolling: false
    property int notifAvatarErrors: 0
    property bool notifsAutoTopped: false
    property bool notifsNeedsSilentRefresh: false

    // Search tab
    property string searchSubTab: "entities"
    property bool searchRan: false
    property bool searchLoading: false
    property bool searchLoadingMore: false
    property bool searchHasMore: false
    property string searchQuery: ""
    property string searchError: ""
    property int searchEntCount: 0
    property int searchPostCount: 0
    property double searchMoreAfter: 0
    property int searchNextTriggerIdx: -1
    property bool searchUserScrolled: false
    property bool searchScrolling: false
    property int searchMaxSeenIdx: -1
    property double searchInitAt: 0
    property double searchBatchLoadedAt: 0
    property int searchReqGen: 0

    // Floating 7-reaction picker overlay state
    property bool rxPickerOpen: false
    property string rxTargetPostId: ""
    property string rxTargetFbId: ""
    property string rxTargetPermalink: ""
    property string rxTargetAuthor: ""
    property int rxTargetCur: 0
    property int rxTargetReacts: 0
    property int rxTargetComms: 0
    property int rxTargetShares: 0

    // Probe & diagnostics state
    property bool probing: false
    property string probeHeadline: ""
    property string probeCountsLine: ""
    property string probeDetails: ""
    property string probeError: ""
    property bool showPreview: false
    property string previewText: ""
    property string netSummary: ""
    property bool netBusy: false

    function startApp() {
        bootTimer.start()
        nav.pingCore()
    }

    function push(p) {
        nav.stopReelInline(false)
        if (nav.shellReady && p) {
            nav.shell.peekEnabled = (nav.pageDepth > 0)
            nav.shell.push(p)
        }
    }

    function pop() {
        if (nav.shellReady && nav.pageDepth > 0) {
            nav.shell.pop()
        }
    }

    function showLoadErr(label, detail) {
        errDialog.title = "Lỗi mở " + label
        errDialog.body = (detail && detail.length > 0) ? detail : "Không tạo được giao diện."
        errDialog.show()
    }

    function createSubPage(filename, label) {
        var c = null
        var err = ""
        try {
            c = Qt.createComponent(filename)
        } catch (e1) {
            err = "createComponent(" + filename + "): " + e1
            c = null
        }
        if (!c || c.status === 3) {
            if (c && c.status === 3) err = c.errorString()
            var c2 = null
            try {
                c2 = Qt.createComponent("asset:///" + filename)
            } catch (e2) {
                err = err + "\nasset:///: " + e2
                c2 = null
            }
            if (c2 && c2.status !== 3) {
                c = c2
            } else if (c2 && c2.status === 3 && err.length === 0) {
                err = c2.errorString()
            }
        }
        if (!c || c.status !== 1) {
            var st = c ? c.status : -1
            var es = c ? c.errorString() : err
            nav.showLoadErr(label, filename + " (status=" + st + "):\n" + es)
            return null
        }
        nav.subComp = c
        var p = null
        var parentObj = nav.shellReady ? nav.shell : nav
        try {
            p = c.createObject(parentObj)
        } catch (e3) {
            err = "createObject: " + e3
            p = null
        }
        if (!p) {
            try {
                var cd = Qt.createQmlObject('import bb.cascades 1.4\nComponentDefinition { source: "' + filename + '" }', parentObj, "cd_" + filename)
                if (cd) p = cd.createObject()
            } catch (e4) {
                err = err + "\nComponentDefinition: " + e4
                p = null
            }
        }
        if (!p) {
            nav.showLoadErr(label, filename + ":\n" + c.errorString() + (err.length > 0 ? ("\n" + err) : ""))
            return null
        }
        return p
    }

    function uriKindOf(uri) {
        var s = uri ? ("" + uri) : ""
        if (s.length === 0) return "none"
        if (s.indexOf("file:///accounts/1000/shared/") === 0) return "file_shared"
        if (s.indexOf("file:///accounts/1000/appdata/") === 0) return "file_appdata"
        if (s.indexOf("file://") === 0) return "file_other"
        if (s.indexOf("http://127.0.0.1:") === 0) return "http_local"
        if (s.indexOf("http://") === 0 || s.indexOf("https://") === 0) return "http_other"
        return "other"
    }

    function logVideoCard(mode, ev, uri, mime, note) {
        try {
            var payload = {
                "mode": mode ? ("" + mode) : "webview",
                "ev": ev ? ("" + ev) : "ev",
                "uri_kind": nav.uriKindOf(uri),
                "mime": mime ? ("" + mime) : "video/mp4",
                "note": note ? ("" + note).slice(0, 80) : ""
            }
            nav.api("POST", "/api/video/diag", payload, function(r) {})
        } catch (eLog) {}
    }

    function currentVideoMode() {
        if (nav.shellReady && nav.shell && nav.shell.videoMode) {
            return "" + nav.shell.videoMode
        }
        return "webview"
    }

    function currentReelsPlayMode() {
        if (nav.shellReady && nav.shell && nav.shell.reelsPlayMode) {
            var m = "" + nav.shell.reelsPlayMode
            if (m === "tap_clean" || m === "auto_clean" || m === "auto_overlay") return m
            return "auto_overlay"
        }
        return "auto_overlay"
    }

    function reelsAutoPlayEnabled() {
        if (nav.currentVideoMode() !== "webview") return false
        return nav.currentReelsPlayMode() !== "tap_clean"
    }

    function currentReelRow() {
        if (nav.videosCount <= 0) return null
        var idx = nav.videosCurIdx
        if (idx < 0) idx = 0
        if (idx >= nav.videosCount) idx = nav.videosCount - 1
        var row = videoModel.value(idx)
        if (!row || row.isMore) return null
        return row
    }

    function syncReelHudMeta() {
        var row = nav.currentReelRow()
        var pos = (nav.videosCount > 0) ? ((nav.videosCurIdx < nav.videosCount ? nav.videosCurIdx : (nav.videosCount - 1)) + 1) : 0
        if (pos < 1 && nav.videosCount > 0) pos = 1
        nav.reelHudCounter = (nav.videosCount > 0) ? (pos + "/" + nav.videosCount) : ""
        if (!row) return
        nav.reelHudAuthor = (row.authorName && row.authorName.length > 0) ? ("" + row.authorName) : "Reels Facebook"
        var hasAv = !!(row.hasAvatar && row.avatarUri && ("" + row.avatarUri).length > 0)
        nav.reelHudHasAvatar = hasAv
        nav.reelHudAvatarUri = hasAv ? ("" + row.avatarUri) : ""
        nav.reelHudAvatarFallback = (row.avatarFallback && ("" + row.avatarFallback).length > 0) ? ("" + row.avatarFallback) : "asset:///icons/av_0.png"
        nav.reelHudInitial = (row.initial && ("" + row.initial).length > 0) ? ("" + row.initial) : "R"
        var gName = (row.groupName && ("" + row.groupName).length > 0) ? ("" + row.groupName) : ""
        var mLine = (row.metaLine && ("" + row.metaLine).length > 0) ? ("" + row.metaLine) : ""
        nav.reelHudHasMeta = !!(row.hasMeta || gName.length > 0)
        nav.reelHudMetaLine = (gName.length > 0) ? (gName + (mLine.length > 0 ? ("  ·  " + mLine) : "")) : mLine
        var rawTxt = (row.text && ("" + row.text).length > 0) ? ("" + row.text) : ""
        nav.reelHudCaption = (rawTxt.length > 140) ? (rawTxt.substring(0, 140) + "...") : rawTxt
        nav.reelHudStatsLine = (row.hasStats && row.statsLine && ("" + row.statsLine).length > 0) ? ("" + row.statsLine + "  ·  ↑ Vuốt dọc") : "↑ Vuốt dọc để chuyển Reel"
        nav.reelHudLiked = !!row.viewerLiked
        nav.reelHudRxIcon = (row.rxIcon && ("" + row.rxIcon).length > 0) ? ("" + row.rxIcon) : "asset:///icons/ic_like.png"
        nav.reelHudLikeLabel = (row.reactions && row.reactions > 0) ? nav.formatShortCount(row.reactions) : "Thích"
        nav.reelHudCommentLabel = (row.comments && row.comments > 0) ? nav.formatShortCount(row.comments) : "B.luận"
        nav.reelHudHasHD = !!row.hasHD
    }

    function reelHudDoLike() {
        var row = nav.currentReelRow()
        if (row) nav.quickToggleLike(row)
    }

    function reelHudDoReact() {
        var row = nav.currentReelRow()
        if (row) nav.openReactionPicker(row)
    }

    function reelHudDoComment() {
        var row = nav.currentReelRow()
        if (row) nav.openPostDetail(row)
    }

    function reelHudDoOpenAuthor() {
        var row = nav.currentReelRow()
        if (row) nav.openAuthorProfile(row)
    }

    function reelHudToggleHD() {
        var row = nav.currentReelRow()
        if (!row || !row.videoKey || !row.hasHD) return
        var nextQ = (nav.reelQual === "HD") ? "sd" : "hd"
        nav.playReelInline("" + row.videoKey, nextQ, false)
    }

    function formatReelDur(secVal) {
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

    function reelHeaderText() {
        var t = "Reel " + (nav.reelQual.length > 0 ? nav.reelQual : "SD")
        if (nav.videosCount > 0) {
            var pos = (nav.videosCurIdx < nav.videosCount ? nav.videosCurIdx : (nav.videosCount - 1)) + 1
            if (pos < 1) pos = 1
            t = t + " · " + pos + "/" + nav.videosCount
        }
        if (nav.reelSizeLabel.length > 0) t = t + " · " + nav.reelSizeLabel
        if (nav.reelDurLabel.length > 0) t = t + " · " + nav.reelDurLabel
        return t
    }

    function cancelReelAutoTimer() {
        try { reelAutoTimer.stop() } catch (e0) {}
    }

    function scheduleReelAutoPlay() {
        nav.cancelReelAutoTimer()
        if (!nav.reelsAutoPlayEnabled()) return
        if (!nav.loggedIn || nav.tab !== "videos" || nav.pageDepth > 0) return
        if (nav.reelOverlayOpen || nav.reelPreparingInline || nav.videosScrolling || nav.reelsHydrating || nav.rxPickerOpen) return
        if (nav.videosCount <= 0) return
        reelAutoTimer.interval = (nav.currentReelsPlayMode() === "auto_overlay") ? 260 : 450
        reelAutoTimer.start()
    }

    function runReelAutoPlay() {
        if (!nav.reelsAutoPlayEnabled()) return
        if (!nav.loggedIn || nav.tab !== "videos" || nav.pageDepth > 0) return
        if (nav.reelOverlayOpen || nav.reelPreparingInline || nav.videosScrolling || nav.reelsHydrating || nav.rxPickerOpen) return
        if (nav.videosCount <= 0) return
        var idx = nav.videosCurIdx
        if (idx < 0) idx = 0
        if (idx >= nav.videosCount) return
        var row = videoModel.value(idx)
        // Strictly skip entries without a pre-resolved MP4 key (no automatic background HTML hydrate)
        if (!row || row.isMore || !row.hasPlayable || !row.videoKey || row.videoKey.length === 0) return
        var vk = "" + row.videoKey
        if (nav.reelAutoSuppressKey.length > 0 && vk === nav.reelAutoSuppressKey) return
        nav.playReelInline(vk, "sd", true)
    }

    function stopReelInline(suppressCurrentAuto) {
        nav.cancelReelAutoTimer()
        try { reelChromeTimer.stop() } catch (ec) {}
        nav.reelReqSeq = nav.reelReqSeq + 1
        if (suppressCurrentAuto && nav.reelActiveKey.length > 0) {
            nav.reelAutoSuppressKey = nav.reelActiveKey
        }
        var hadWeb = nav.reelOverlayOpen || nav.reelPlayerUrl.length > 0
        nav.reelPreparingInline = false
        nav.reelOverlayOpen = false
        nav.reelPlaying = false
        nav.reelLoadingPage = false
        nav.reelHasError = false
        nav.reelPeekChrome = false
        nav.reelKeepHud = false
        nav.reelNeedTap = false
        nav.reelStatusText = ""
        nav.reelErrorText = ""
        nav.reelSwDown = false
        if (hadWeb) {
            nav.reelPlayerUrl = ""
            try {
                reelInlineWeb.evaluateJavaScript("try{var v=document.getElementById('v');if(v){v.pause();v.removeAttribute('src');v.load();}}catch(e){}")
            } catch (e0) {}
            try { reelInlineWeb.stop() } catch (e1) {}
            try { reelInlineWeb.url = "about:blank" } catch (e2) {}
        }
    }

    function toggleReelPeekChrome() {
        var now = (new Date()).getTime()
        if (now - nav.reelLastTopTapMs < 350) return
        nav.reelLastTopTapMs = now
        if (!nav.reelOverlayOpen || !nav.reelPlaying || nav.reelKeepHud) return
        nav.reelPeekChrome = !nav.reelPeekChrome
        if (nav.reelPeekChrome) {
            reelChromeTimer.start()
        } else {
            reelChromeTimer.stop()
        }
    }

    function toggleReelHudVisible() {
        var now = (new Date()).getTime()
        if (now - nav.reelLastHudTapMs < 320) return
        nav.reelLastHudTapMs = now
        if (!nav.reelOverlayOpen || !nav.reelKeepHud || nav.reelHasError || nav.rxPickerOpen) return
        nav.reelHudVisible = !nav.reelHudVisible
        try {
            reelInlineWeb.evaluateJavaScript("try{if(window.__fbxSetHud)window.__fbxSetHud(" + (nav.reelHudVisible ? "true" : "false") + ");}catch(e){}")
        } catch (eh) {}
    }

    function swipeReelInline(delta) {
        var now = (new Date()).getTime()
        if (now - nav.reelLastSwipeMs < 450) return
        nav.reelLastSwipeMs = now
        nav.logVideoCard("reel_inline", delta > 0 ? "swipe_next" : "swipe_prev", "", nav.reelMime, "idx=" + nav.videosCurIdx)
        var nextIdx = nav.videosCurIdx + (delta > 0 ? 1 : -1)
        if (nextIdx < 0) {
            nav.showToast("Đang ở Reel đầu tiên.")
            return
        }
        nav.reelAutoSuppressKey = ""
        nav.stopReelInline(false)
        if (nextIdx >= nav.videosCount) {
            if (nav.videosHasMore) {
                nav.showToast("Đang tải thêm Reels mới...")
                if (!nav.videosLoading) {
                    nav.triggerManualMore("videos")
                }
            } else {
                nav.showToast("Đã hết danh sách Reels.")
            }
            return
        }
        nav.videosCurIdx = nextIdx
        nav.videosUserScrolled = true
        nav.syncReelHudMeta()
        if (nextIdx > nav.videosMaxSeenIdx) nav.videosMaxSeenIdx = nextIdx
        try {
            videoList.scrollToItem([nextIdx], ScrollAnimation.Smooth)
        } catch (es) {}
        nav.checkBatchPrefetch("videos", nextIdx)
        nav.scheduleReelAutoPlay()
    }

    function handleReelTouchEvent(event, allowHudTap) {
        if (!nav.reelOverlayOpen) return
        try {
            if (event.isDown()) {
                nav.reelSwDown = true
                nav.reelSwX = Math.round(event.windowX)
                nav.reelSwY = Math.round(event.windowY)
                nav.reelSwMs = (new Date()).getTime()
            } else if (event.isCancel()) {
                nav.reelSwDown = false
            } else if (event.isUp() && nav.reelSwDown) {
                nav.reelSwDown = false
                var dx = Math.round(event.windowX) - nav.reelSwX
                var dy = Math.round(event.windowY) - nav.reelSwY
                var dt = (new Date()).getTime() - nav.reelSwMs
                if (dt > 1200) return
                var adx = Math.abs(dx)
                var ady = Math.abs(dy)
                var minDy = (!nav.reelKeepHud && nav.reelSwY >= nav.reelStageH - 120) ? 160 : 88
                if (ady >= minDy && ady > adx * 1.45) {
                    nav.swipeReelInline(dy < 0 ? 1 : -1)
                    return
                }
                if (nav.reelKeepHud) {
                    if (allowHudTap && !nav.reelNeedTap && !nav.reelHasError && ady <= 20 && adx <= 20 && dt <= 380) {
                        nav.toggleReelHudVisible()
                    }
                } else if (ady <= 18 && adx <= 18 && dt <= 350 && nav.reelSwY <= 120) {
                    nav.toggleReelPeekChrome()
                }
            }
        } catch (et) {}
    }

    function reloadReelInline() {
        if (!nav.reelOverlayOpen || nav.reelPlayerUrl.length === 0) return
        reelChromeTimer.stop()
        nav.reelReloadSeq = nav.reelReloadSeq + 1
        nav.reelPlaying = false
        nav.reelPeekChrome = false
        nav.reelHasError = false
        nav.reelErrorText = ""
        nav.reelLoadingPage = true
        nav.reelStatusText = "Đang tải lại video..."
        var sep = (nav.reelPlayerUrl.indexOf("?") === -1) ? "?" : "&"
        try { reelInlineWeb.stop() } catch (e0) {}
        try {
            reelInlineWeb.url = nav.reelPlayerUrl + sep + "rv=" + nav.reelReloadSeq
        } catch (e1) {
            nav.reelLoadingPage = false
            nav.reelHasError = true
            nav.reelErrorText = "Không tải lại được WebView: " + e1
        }
    }

    function openReelExternal() {
        var u = nav.reelExtUri
        var m = nav.reelMime
        nav.stopReelInline(true)
        if (u && u.length > 0) {
            nav.showToast("Đang mở bằng Media Player ngoài...")
            nav.openMediaExternal(u, m)
        } else {
            nav.showToast("Không có đường dẫn mở ngoài cho video này.")
        }
    }

    function handleReelWebMsg(raw) {
        if (!nav.reelOverlayOpen) return
        var d = raw ? ("" + raw) : ""
        if (d === "swipe:next") {
            nav.swipeReelInline(1)
            return
        }
        if (d === "swipe:prev") {
            nav.swipeReelInline(-1)
            return
        }
        if (d === "hud_tap") {
            nav.toggleReelHudVisible()
            return
        }
        if (d === "top_tap") {
            nav.toggleReelPeekChrome()
            return
        }
        if (d === "playing") {
            reelChromeTimer.stop()
            nav.reelLoadingPage = false
            nav.reelHasError = false
            nav.reelNeedTap = false
            nav.reelPlaying = true
            nav.reelPeekChrome = false
            nav.reelStatusText = ""
            return
        }
        if (d === "need_tap") {
            nav.reelLoadingPage = false
            nav.reelPlaying = false
            nav.reelNeedTap = true
            nav.reelStatusText = "Chạm nút phát giữa màn hình · Vuốt dọc để chuyển bài"
            return
        }
        if (d === "buffering") {
            nav.reelStatusText = "Đang nạp thêm dữ liệu..."
            return
        }
        if (d === "paused") {
            reelChromeTimer.stop()
            nav.reelPlaying = false
            nav.reelPeekChrome = false
            nav.reelStatusText = "Đang tạm dừng · Vuốt dọc để chuyển bài"
            return
        }
        if (d === "ended") {
            reelChromeTimer.stop()
            nav.reelPlaying = false
            nav.reelPeekChrome = false
            nav.reelStatusText = "Đã phát xong · Vuốt lên để sang bài tiếp"
            return
        }
        if (d === "reloading") {
            reelChromeTimer.stop()
            nav.reelNeedTap = false
            nav.reelLoadingPage = true
            nav.reelHasError = false
            nav.reelPlaying = false
            nav.reelPeekChrome = false
            nav.reelStatusText = "Đang tải lại video..."
            return
        }
        if (d === "open_external") {
            nav.openReelExternal()
            return
        }
        if (d.indexOf("meta:") === 0) {
            var parts = d.split(":")
            if (parts.length >= 3) {
                var dur = nav.formatReelDur(parts[2])
                if (dur.length > 0) nav.reelDurLabel = dur
            }
            return
        }
        if (d.indexOf("error:") === 0) {
            reelChromeTimer.stop()
            var code = parseInt(d.substring(6), 10)
            var msg = "WebView không phát được clip này."
            if (code === 1) msg = "Quá trình nạp video đã bị dừng (mã 1)."
            else if (code === 2) msg = "Lỗi đọc luồng video nội bộ (mã 2)."
            else if (code === 3) msg = "WebView không giải mã được luồng hình hoặc tiếng (mã 3)."
            else if (code === 4) msg = "WebView chưa hỗ trợ định dạng hoặc codec của clip này (mã 4)."
            nav.reelLoadingPage = false
            nav.reelPlaying = false
            nav.reelPeekChrome = false
            nav.reelHasError = true
            nav.reelErrorText = msg
        }
    }

    function playReelInline(videoKey, quality, isAuto) {
        if (!videoKey || videoKey.length === 0) {
            if (!isAuto) nav.showToast("Video này chưa có link phát trực tiếp.")
            return
        }
        var autoFlag = isAuto ? true : false
        var q = (!autoFlag && quality === "hd") ? "hd" : "sd"
        if (nav.currentVideoMode() !== "webview") {
            if (!autoFlag) nav.playVideo(videoKey, q)
            return
        }
        nav.cancelReelAutoTimer()
        reelChromeTimer.stop()
        nav.reelReqSeq = nav.reelReqSeq + 1
        var mySeq = nav.reelReqSeq
        if (!autoFlag) {
            nav.reelAutoSuppressKey = ""
        }
        nav.reelPreparingInline = true
        nav.reelActiveKey = "" + videoKey
        nav.reelQual = (q === "hd") ? "HD" : "SD"
        nav.reelSizeLabel = ""
        nav.reelDurLabel = ""
        nav.reelHasError = false
        nav.reelErrorText = ""
        nav.reelKeepHud = (nav.currentReelsPlayMode() === "auto_overlay")
        nav.reelNeedTap = false
        nav.syncReelHudMeta()
        nav.reelPlaying = false
        nav.reelPeekChrome = false
        if (!autoFlag) {
            nav.reelLoadingPage = true
            nav.reelStatusText = (q === "hd") ? "Đang tải đệm Reel HD..." : "Đang tải đệm Reel..."
            nav.reelOverlayOpen = true
        }
        var reqBody = {
            "id": "" + videoKey,
            "quality": q,
            "fast_stream": autoFlag
        }
        nav.api("POST", "/api/video/prepare", reqBody, function(r) {
            if (mySeq !== nav.reelReqSeq) return
            nav.reelPreparingInline = false
            if (nav.tab !== "videos" || nav.pageDepth > 0 || (autoFlag && nav.videosScrolling)) {
                if (nav.reelOverlayOpen) nav.stopReelInline(false)
                return
            }
            if (!r || !r.ok) {
                if (autoFlag) return
                nav.stopReelInline(true)
                nav.showToast((r && r.error) ? r.error : "Chưa mở được video này.")
                return
            }
            var fileTarget = (r.file_uri && r.file_uri.length > 0) ? ("" + r.file_uri) : ""
            var httpTarget = (r.stream_url && r.stream_url.length > 0) ? ("" + r.stream_url) : ""
            var extTarget = (fileTarget.length > 0) ? fileTarget : httpTarget
            var pUrl = (r.player_url && r.player_url.length > 0) ? ("" + r.player_url) : ""
            var mime = r.mime ? ("" + r.mime) : "video/mp4"
            if (pUrl.length === 0) {
                if (autoFlag) return
                nav.stopReelInline(true)
                nav.openMediaExternal(extTarget, mime)
                return
            }
            var wantHud = (nav.currentReelsPlayMode() === "auto_overlay")
            nav.reelKeepHud = wantHud
            nav.syncReelHudMeta()
            var iSep = (pUrl.indexOf("?") === -1) ? "?" : "&"
            pUrl = pUrl + iSep + "inline=1"
            if (wantHud) {
                pUrl = pUrl + "&hud=1&hudvis=" + (nav.reelHudVisible ? "1" : "0")
            }
            nav.reelPlayerUrl = pUrl
            nav.reelExtUri = extTarget
            nav.reelMime = mime
            nav.reelQual = (r.quality === "hd") ? "HD" : "SD"
            nav.reelSizeLabel = (r.size_bytes && r.size_bytes > 0) ? nav.fmtSize(r.size_bytes) : ""
            nav.reelLoadingPage = true
            nav.reelHasError = false
            nav.reelErrorText = ""
            nav.reelPlaying = false
            nav.reelPeekChrome = false
            nav.reelStatusText = autoFlag ? "Đang tự phát..." : "Đang khởi chạy video..."
            nav.reelOverlayOpen = true
            nav.logVideoCard("reel_inline", autoFlag ? "auto_start" : "tap_start", extTarget, mime, "q=" + q)
            try {
                reelInlineWeb.stop()
            } catch (e0) {}
            try {
                reelInlineWeb.url = pUrl
            } catch (e1) {
                nav.reelLoadingPage = false
                nav.reelHasError = true
                nav.reelErrorText = "Không mở được WebView: " + e1
            }
        })
    }

    function openMediaExternal(uri, mime) {
        if (!uri || uri.length === 0) return
        var m = (mime && mime.length > 0) ? ("" + mime) : "video/mp4"
        var ok = false
        try { ok = Qt.openUrlExternally(uri) } catch (e0) { ok = false }
        nav.logVideoCard("external", ok ? "ext_url_ok" : "ext_url_false", uri, m, "")
        if (ok) return
        if (m.length > 0) {
            if (!nav.dynOpenerReady) {
                var qmlStr = 'import bb.cascades 1.4\n' +
                    'Invocation {\n' +
                    '    property bool want: false\n' +
                    '    query: InvokeQuery { id: mq; invokeActionId: "bb.action.VIEW" }\n' +
                    '    function go(u, m) { want = true; mq.mimeType = m; mq.uri = u; mq.updateQuery() }\n' +
                    '    function again() { trigger("bb.action.VIEW") }\n' +
                    '    onArmed: { if (want) { want = false; trigger("bb.action.VIEW") } }\n' +
                    '}'
                try {
                    var inv = Qt.createQmlObject(qmlStr, nav, "dynMediaOpener")
                    if (inv) {
                        nav.dynOpener = inv
                        nav.dynOpenerReady = true
                    }
                } catch (e1) {
                    nav.logVideoCard("external", "dyn_err", uri, m, "" + e1)
                    nav.showLoadErr("trình phát video", "Không khởi tạo được trình mở video:\n" + e1)
                    return
                }
            }
            if (nav.dynOpenerReady) {
                if (uri === nav.lastMediaUri) {
                    nav.dynOpener.again()
                    return
                }
                nav.lastMediaUri = uri
                nav.dynOpener.go(uri, m)
                return
            }
        }
        nav.showToast("Không mở được đường dẫn phát video.")
    }

    function fallbackExternalFromCard(reason) {
        var u = nav.cardPendingUri
        var m = nav.cardPendingMime
        videoCardTimer.stop()
        videoCardUnbound.want = false
        nav.cardPending = false
        if (!u || u.length === 0) return
        nav.logVideoCard(nav.cardModeTag, "fallback_ext", u, m, reason ? ("" + reason) : "")
        nav.showToast("Thẻ phủ chưa phản hồi, mở Media Player ngoài...")
        nav.openMediaExternal(u, m)
    }

    function handleVideoCardArmed() {
        if (!nav.cardPending) return
        videoCardTimer.stop()
        nav.cardPending = false
        var tid = ""
        try {
            tid = videoCardUnboundQuery.invokeTargetId ? ("" + videoCardUnboundQuery.invokeTargetId) : ""
        } catch (et) {
            tid = ""
        }
        nav.logVideoCard(nav.cardModeTag, "armed", nav.cardPendingUri, nav.cardPendingMime, tid.length > 0 ? ("tid=" + tid) : "unbound")
        nav.showToast("Đang mở trình xem BB10" + nav.cardSizeSuffix + "...")
        try {
            videoCardUnbound.trigger("bb.action.VIEW")
            nav.logVideoCard(nav.cardModeTag, "triggered", nav.cardPendingUri, nav.cardPendingMime, "ok")
        } catch (e2) {
            nav.logVideoCard(nav.cardModeTag, "trigger_err", nav.cardPendingUri, nav.cardPendingMime, "" + e2)
            nav.fallbackExternalFromCard("trigger_err")
        }
    }

    function openMediaCard(uri, mime, sizeBytes, note, modeTag) {
        if (!uri || uri.length === 0) {
            nav.showToast("Không có đường dẫn phát video.")
            return
        }
        var u = "" + uri
        var m = (mime && mime.length > 0) ? ("" + mime) : "video/mp4"
        var tag = (modeTag && modeTag.length > 0) ? ("" + modeTag) : "card_view"
        videoCardTimer.stop()
        videoCardUnbound.want = false
        nav.cardPending = true
        nav.cardPendingUri = u
        nav.cardPendingMime = m
        nav.cardModeTag = tag
        nav.cardSizeSuffix = (sizeBytes && sizeBytes > 0) ? (" (" + nav.fmtSize(sizeBytes) + ")") : ""
        nav.logVideoCard(tag, "start", u, m, (sizeBytes && sizeBytes > 0) ? ("bytes=" + sizeBytes) : "")
        if (note && note.length > 0 && nav.cardSizeSuffix.length === 0) {
            nav.showToast("" + note)
        }
        if (videoCardUnbound.isArmed && u === videoCardUnbound.lastUri && m === videoCardUnbound.lastMime) {
            nav.cardPending = false
            nav.logVideoCard(tag, "retrigger", u, m, "")
            nav.showToast("Đang mở trình xem BB10" + nav.cardSizeSuffix + "...")
            try {
                videoCardUnbound.trigger("bb.action.VIEW")
                nav.logVideoCard(tag, "triggered", u, m, "reuse")
            } catch (er) {
                nav.logVideoCard(tag, "trigger_err", u, m, "" + er)
                nav.fallbackExternalFromCard("reuse_err")
            }
            return
        }
        videoCardTimer.start()
        try {
            videoCardUnbound.isArmed = false
            videoCardUnbound.want = true
            videoCardUnbound.lastUri = u
            videoCardUnbound.lastMime = m
            videoCardUnboundQuery.invokeActionId = "bb.action.VIEW"
            videoCardUnboundQuery.mimeType = m
            videoCardUnboundQuery.uri = u
            videoCardUnboundQuery.updateQuery()
        } catch (e1) {
            nav.logVideoCard(tag, "query_err", u, m, "" + e1)
            nav.fallbackExternalFromCard("query_err")
        }
    }

    function openVideoPlayer(playerUrl, extUri, mime, qual, sizeBytes, note) {
        var m = (mime && mime.length > 0) ? ("" + mime) : "video/mp4"
        var pUrl = playerUrl ? ("" + playerUrl) : ""
        var fbUri = extUri ? ("" + extUri) : ""
        nav.logVideoCard("webview", "open_webview", fbUri, m, "q=" + (qual ? qual : "sd"))
        if (pUrl.length === 0) {
            nav.openMediaExternal(fbUri, m)
            return
        }
        var p = nav.createSubPage("VideoPlayerPage.qml", "trình phát video")
        if (!p) {
            if (fbUri.length > 0) {
                nav.showToast("Chuyển sang Media Player ngoài...")
                nav.openMediaExternal(fbUri, m)
            }
            return
        }
        var sz = (sizeBytes && sizeBytes > 0) ? nav.fmtSize(sizeBytes) : ""
        p.navPane = nav
        p.hostReady = true
        nav.pageDepth = nav.pageDepth + 1
        nav.push(p)
        p.openVideo(pUrl, fbUri, m, qual, sz, note ? ("" + note) : "")
    }

    function openMediaURI(uri, mime) {
        if (nav.currentVideoMode() === "card_view" || nav.currentVideoMode() === "card_http") {
            nav.openMediaCard(uri, mime, 0, "", "card_uri")
            return
        }
        nav.openMediaExternal(uri, mime)
    }

    function getToken() {
        return (typeof m10 !== "undefined" && m10.token) ? m10.token : ""
    }

    function showToast(msg) {
        toast.body = msg
        toast.show()
    }

    function clearActiveEntity() {
        nav.activeEntityReady = false
    }

    function clearActiveProfile() {
        nav.activeProfileReady = false
    }

    function launchMessXApp(toastText) {
        var msg = (toastText && toastText.length > 0) ? toastText : "Đang mở MessengerX..."
        if (!nav.messxOpenerReady) {
            var qmlStr = 'import bb.cascades 1.4\n' +
                'Invocation {\n' +
                '    property bool want: true\n' +
                '    query: InvokeQuery {\n' +
                '        invokeTargetId: "com.vinhpassport.messengerxlite.chat"\n' +
                '        invokeActionId: "bb.action.OPEN"\n' +
                '        uri: "messengerxlite://open"\n' +
                '    }\n' +
                '    function fire() { trigger("bb.action.OPEN") }\n' +
                '    onArmed: { if (want) { want = false; trigger("bb.action.OPEN") } }\n' +
                '}'
            try {
                var inv = Qt.createQmlObject(qmlStr, nav, "dynMessXOpener")
                if (inv) {
                    nav.messxOpener = inv
                    nav.messxOpenerReady = true
                    nav.showToast(msg)
                    return
                }
            } catch (e0) {}
        } else {
            try {
                nav.showToast(msg)
                nav.messxOpener.fire()
                return
            } catch (e1) {}
        }
        var ok = false
        try { ok = Qt.openUrlExternally("messengerxlite://open") } catch (e2) { ok = false }
        if (ok) {
            nav.showToast(msg)
        } else {
            nav.showToast("Chưa mở được MessengerX. Anh kiểm tra đã cài MessengerX trên máy chưa nhé.")
        }
    }

    function openMessX() {
        nav.api("POST", "/api/messx/clear-chat", {}, function(r, st) {
            nav.launchMessXApp("Đang mở MessengerX...")
        })
    }

    function openMessXChat(fbId, profileUrl, displayName, onDone) {
        var payload = {
            "fb_id": fbId ? ("" + fbId) : "",
            "url": profileUrl ? ("" + profileUrl) : "",
            "name": displayName ? ("" + displayName) : ""
        }
        nav.api("POST", "/api/messx/prepare-chat", payload, function(r, st) {
            var rid = (r && r.fb_id) ? ("" + r.fb_id) : ""
            if (onDone) {
                try { onDone(rid) } catch (ec) {}
            }
            if (!r || !r.ok) {
                var errTxt = (r && r.error) ? r.error : "Chưa chuyển được yêu cầu nhắn tin sang MessengerX."
                nav.showToast(errTxt)
                return
            }
            var who = (r.name && r.name.length > 0) ? ("" + r.name) : payload.name
            var tip = (who && who.length > 0) ? ("Đang mở cuộc chat với " + who + " trong MessengerX...") : "Đang mở cuộc chat trong MessengerX..."
            nav.launchMessXApp(tip)
        })
    }

    function api(method, path, body, done) {
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            var r = null
            if (x.status === 200) {
                try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            }
            if (done) done(r, x.status)
        }
        x.open(method, nav.base + path, true)
        if (typeof m10 !== "undefined" && m10.token) {
            x.setRequestHeader("X-M10", m10.token)
        }
        if (body !== null && body !== undefined) {
            x.setRequestHeader("Content-Type", "application/json")
            x.send(JSON.stringify(body))
        } else {
            x.send()
        }
    }

    function toFileUri(p) {
        if (!p || p.length === 0) return ""
        return (p.indexOf("file://") === 0) ? p : ("file://" + p)
    }

    function pad2(n) { return (n < 10 ? "0" : "") + n }

    function fmtUnix(ts) {
        if (!ts || ts <= 0) return ""
        var d = new Date(ts * 1000)
        return pad2(d.getDate()) + "/" + pad2(d.getMonth() + 1) + " " + pad2(d.getHours()) + ":" + pad2(d.getMinutes())
    }

    function fmtSize(b) {
        if (!b || b <= 0) return "0 B"
        if (b < 1024) return b + " B"
        if (b < 1048576) return (Math.round(b / 102.4) / 10) + " KB"
        return (Math.round(b / 104857.6) / 10) + " MB"
    }

    function fmtCount(n) {
        if (!n || n <= 0) return "0"
        if (n >= 1000000) return (Math.round(n / 100000) / 10) + "M"
        if (n >= 1000) return (Math.round(n / 100) / 10) + "K"
        return "" + n
    }

    function rxMetaIcon(k) {
        if (k === 1) return "asset:///icons/rx_1.png"
        if (k === 2) return "asset:///icons/rx_2.png"
        if (k === 16) return "asset:///icons/rx_16.png"
        if (k === 4) return "asset:///icons/rx_4.png"
        if (k === 3) return "asset:///icons/rx_3.png"
        if (k === 7) return "asset:///icons/rx_7.png"
        if (k === 8) return "asset:///icons/rx_8.png"
        return "asset:///icons/ic_like.png"
    }

    function rxMetaLabel(k) {
        if (k === 1) return "Thích"
        if (k === 2) return "Yêu thích"
        if (k === 16) return "Thương"
        if (k === 4) return "Haha"
        if (k === 3) return "Wow"
        if (k === 7) return "Buồn"
        if (k === 8) return "Phẫn nộ"
        return "Thích"
    }

    function rxMetaColor(k) {
        if (k === 1) return "#0866FF"
        if (k === 2) return "#F33E58"
        if (k === 16) return "#F7B125"
        if (k === 4) return "#F7B125"
        if (k === 3) return "#F7B125"
        if (k === 7) return "#F7B125"
        if (k === 8) return "#E9710F"
        return "#65676B"
    }

    function buildStatsLine(r, c, s, rxKey) {
        var parts = []
        if (r > 0) parts.push(nav.fmtCount(r))
        else if (rxKey > 0) parts.push("1")
        if (c > 0) parts.push(nav.fmtCount(c) + " bình luận")
        if (s > 0) parts.push(nav.fmtCount(s) + " chia sẻ")
        return parts.join("  ·  ")
    }

    function methodLabel(m) {
        if (m === "password") return "Mật khẩu"
        if (m === "cookie") return "Dán Cookie"
        if (m === "file") return "File cookie.txt"
        return m ? m : "-"
    }

    function headerUserLabel() {
        if (nav.displayName.length > 0) return nav.displayName
        if (nav.userMasked.length > 0) return "ID " + nav.userMasked
        return ""
    }

    function applyCaps(c) {
        if (!c) return
        nav.capCanLike = !!c.can_like
        nav.capCanComment = !!c.can_comment
        nav.capCanLoadComments = !!c.can_load_comments
        nav.capCanPost = !!c.can_post
        nav.capTotalDocs = c.total_doc_ids ? c.total_doc_ids : 0
        if (c.client_rev) nav.capRev = c.client_rev
    }

    function pickAvatarFallback(name) {
        var s = name ? ("" + name) : "F"
        var h = 0
        for (var i = 0; i < s.length; i++) {
            h = (h * 31 + s.charCodeAt(i)) % 997
        }
        return "asset:///icons/av_" + (h % 6) + ".png"
    }

    function pickInitial(name) {
        var s = name ? ("" + name).replace(/^\s+|\s+$/g, "") : ""
        if (s.length === 0) return "F"
        return s.charAt(0).toUpperCase()
    }

    function makeMoreRow(label, loading) {
        return {
            "rowIdx": -1,
            "isMore": true,
            "moreLoading": !!loading,
            "moreLabel": loading ? "Đang tải thêm..." : label,
            "postId": "",
            "permalink": "",
            "authorId": "",
            "authorUrl": "",
            "authorAvatarUrl": "",
            "authorName": "",
            "initial": "F",
            "avatarFallback": "asset:///icons/av_0.png",
            "hasAvatar": false,
            "avatarUri": "",
            "authorLine": "",
            "groupName": "",
            "groupUrl": "",
            "hasGroupHeader": false,
            "headerTitle": "",
            "headerSub": "",
            "isPinnedAnchor": false,
            "metaLine": "",
            "hasMeta": false,
            "text": "",
            "fullText": "",
            "videoTitle": "",
            "hasVideo": false,
            "hasPlayable": false,
            "hasHD": false,
            "videoKey": "",
            "videoSlot": -1,
            "videoCount": 0,
            "videoPermalink": "",
            "hasImage": false,
            "imageUri": "",
            "hasImage2": false,
            "image2Uri": "",
            "hasExtraPhotos": false,
            "extraPhotosText": "",
            "imagesJson": "[]",
            "imagesLocalJson": "[]",
            "feedbackId": "",
            "viewerLiked": false,
            "viewerReaction": 0,
            "rxIcon": "asset:///icons/ic_like.png",
            "rxLabel": "Thích",
            "rxColor": "#65676B",
            "reactions": 0,
            "comments": 0,
            "shares": 0,
            "statsLine": "",
            "hasStats": false,
            "hasStatsRx": false,
            "statsRxIcon": "asset:///icons/rx_1.png",
            "previewCommentsJson": "[]",
            "kind": "",
            "name": "",
            "subtitle": "",
            "hasSub": false,
            "url": "",
            "canOpen": false,
            "timeStr": "",
            "hasTime": false,
            "unread": false
        }
    }

    function extractGroupUrlFromPerm(perm) {
        if (!perm || perm.length === 0) return ""
        var m = ("" + perm).match(/https?:\/\/[^\/]*facebook\.com\/groups\/([^\/?#]+)/i)
        if (!m || m.length < 2) return ""
        var slug = m[1]
        var low = slug.toLowerCase()
        if (slug.length === 0 || low === "feed" || low === "discover" || low === "joins" || low === "search" || low === "create") return ""
        return "https://web.facebook.com/groups/" + slug + "/"
    }

    function normalizePost(it, rowIdx) {
        var author = (it && it.author && it.author.length > 0) ? it.author : "Facebook"
        var ctx = (it && it.context && it.context.length > 0) ? it.context : ""
        var permStr = (it && it.permalink) ? ("" + it.permalink) : ""
        var groupUrl = (it && it.group_url) ? ("" + it.group_url) : ""
        if (groupUrl.length === 0 && permStr.length > 0) {
            groupUrl = nav.extractGroupUrlFromPerm(permStr)
        }
        var hasGroupHeader = (ctx.length > 0)
        var authorLine = hasGroupHeader ? (author + " › " + ctx) : author
        var hasVideo = !!(it && it.has_video)
        var hasPlayable = !!(it && it.has_playable)
        var hasHD = !!(it && it.has_hd)
        var videoKey = (it && it.video_key) ? it.video_key : ""
        var videoTitle = (it && it.video_title) ? it.video_title : ""
        var videoSlot = (it && typeof it.video_slot === "number") ? it.video_slot : -1
        var videoCount = (it && typeof it.video_count === "number" && it.video_count > 0) ? it.video_count : (hasVideo || hasPlayable ? 1 : 0)
        var videoPermalink = (it && it.video_permalink) ? ("" + it.video_permalink) : ""
        var timeStr = (it && it.time_label && it.time_label.length > 0) ? it.time_label : nav.fmtUnix(it ? it.time_unix : 0)
        var metaParts = []
        if (timeStr.length > 0) metaParts.push(timeStr)
        if (hasHD) metaParts.push("HD")
        else if (hasPlayable || hasVideo) metaParts.push("Video")
        var metaLine = metaParts.join("  ·  ")
        var headerTitle = hasGroupHeader ? ctx : author
        var subParts = []
        if (hasGroupHeader) subParts.push(author)
        if (metaLine.length > 0) subParts.push(metaLine)
        var headerSub = subParts.join("  ·  ")
        var bodyText = ""
        if (it && it.text && it.text.length > 0) bodyText = it.text
        else if (videoTitle.length > 0) bodyText = videoTitle
        else if (hasVideo) bodyText = "(Bài viết video)"
        else bodyText = "(Bài viết hình ảnh)"
        var fullText = (it && it.full_text && it.full_text.length > 0) ? it.full_text : bodyText

        var avLoc = (it && it.author_avatar_local) ? ("" + it.author_avatar_local) : ""
        var hasAv = avLoc.length > 0
        var avUri = hasAv ? nav.toFileUri(avLoc) : ""

        var imgs = (it && it.images && it.images.length > 0) ? it.images : []
        var locs = (it && it.images_local && it.images_local.length > 0) ? it.images_local : []
        var imgLocal = (it && it.image_local) ? ("" + it.image_local) : ""
        if (imgLocal.length === 0 && locs.length > 0 && locs[0]) imgLocal = "" + locs[0]
        if (locs.length === 0 && imgLocal.length > 0) locs = [imgLocal]
        if (imgs.length === 0 && it && it.image_url) imgs = [it.image_url]

        var shown = []
        if (imgLocal.length > 0) shown.push(nav.toFileUri(imgLocal))
        for (var i = 0; i < locs.length; i++) {
            if (locs[i]) {
                var u0 = nav.toFileUri("" + locs[i])
                if (shown.indexOf(u0) === -1) shown.push(u0)
            }
        }
        var hasImg = shown.length > 0
        var imgUri = hasImg ? shown[0] : ""
        var hasImg2 = shown.length > 1
        var img2Uri = hasImg2 ? shown[1] : ""
        var totalPhotos = imgs.length > shown.length ? imgs.length : shown.length
        var hasExtra = false
        var extraTxt = ""
        if (hasImg2 && totalPhotos > 2) {
            hasExtra = true
            extraTxt = "+" + (totalPhotos - 2)
        } else if (hasImg && !hasImg2 && totalPhotos > 1) {
            hasExtra = true
            extraTxt = "+" + (totalPhotos - 1) + ((hasVideo || hasPlayable) ? "" : " ảnh")
        }
        if ((hasVideo || hasPlayable) && videoSlot < 0 && hasImg && !hasImg2) {
            videoSlot = 0
        }

        var reacts = (it && it.reactions > 0) ? it.reactions : 0
        var comms = (it && it.comments > 0) ? it.comments : 0
        var shares = (it && it.shares > 0) ? it.shares : 0
        var rxKey = (it && typeof it.viewer_reaction === "number" && it.viewer_reaction > 0) ? it.viewer_reaction : ((it && it.viewer_liked) ? 1 : 0)
        var statsLine = nav.buildStatsLine(reacts, comms, shares, rxKey)
        var pcJson = "[]"
        if (it && it.preview_comments && it.preview_comments.length > 0) {
            try { pcJson = JSON.stringify(it.preview_comments) } catch (ep) { pcJson = "[]" }
        }
        return {
            "rowIdx": (typeof rowIdx === "number") ? rowIdx : -1,
            "isMore": false,
            "moreLoading": false,
            "moreLabel": "",
            "postId": (it && it.id) ? it.id : "",
            "permalink": (it && it.permalink) ? it.permalink : "",
            "authorId": (it && it.author_id) ? ("" + it.author_id) : "",
            "authorUrl": (it && it.author_url) ? ("" + it.author_url) : "",
            "authorAvatarUrl": (it && it.author_avatar_url) ? ("" + it.author_avatar_url) : "",
            "authorName": author,
            "initial": nav.pickInitial(author),
            "avatarFallback": nav.pickAvatarFallback(author),
            "hasAvatar": hasAv,
            "avatarUri": avUri,
            "authorLine": authorLine,
            "groupName": ctx,
            "groupUrl": groupUrl,
            "hasGroupHeader": hasGroupHeader,
            "headerTitle": headerTitle,
            "headerSub": headerSub,
            "isPinnedAnchor": false,
            "metaLine": metaLine,
            "hasMeta": metaLine.length > 0,
            "text": bodyText,
            "fullText": fullText,
            "videoTitle": videoTitle,
            "hasVideo": hasVideo,
            "hasPlayable": hasPlayable,
            "hasHD": hasHD,
            "videoKey": videoKey,
            "videoSlot": videoSlot,
            "videoCount": videoCount,
            "videoPermalink": videoPermalink,
            "hasImage": hasImg,
            "imageUri": imgUri,
            "hasImage2": hasImg2,
            "image2Uri": img2Uri,
            "hasExtraPhotos": hasExtra,
            "extraPhotosText": extraTxt,
            "imagesJson": JSON.stringify(imgs),
            "imagesLocalJson": JSON.stringify(locs),
            "feedbackId": (it && it.feedback_id) ? it.feedback_id : "",
            "viewerLiked": rxKey > 0,
            "viewerReaction": rxKey,
            "rxIcon": nav.rxMetaIcon(rxKey),
            "rxLabel": nav.rxMetaLabel(rxKey),
            "rxColor": nav.rxMetaColor(rxKey),
            "reactions": reacts,
            "comments": comms,
            "shares": shares,
            "statsLine": statsLine,
            "hasStats": statsLine.length > 0,
            "hasStatsRx": reacts > 0 || rxKey > 0,
            "statsRxIcon": rxKey > 0 ? nav.rxMetaIcon(rxKey) : "asset:///icons/rx_1.png",
            "previewCommentsJson": pcJson
        }
    }

    function fillPostModel(model, arr, hasMore, moreLabel, appendOnly) {
        var list = arr ? arr : []
        var cnt = list.length
        if (appendOnly && model.size() > 0 && cnt > 0) {
            var existingSize = model.size()
            var tail = model.value(existingSize - 1)
            var hasTailMore = !!(tail && tail.isMore)
            var existingPosts = hasTailMore ? (existingSize - 1) : existingSize
            var firstOld = existingPosts > 0 ? model.value(0) : false
            var firstNewId = list[0].id ? list[0].id : ""
            var firstNewAuthor = (list[0].author && list[0].author.length > 0) ? list[0].author : "Facebook"
            if (existingPosts > 0 && cnt >= existingPosts && firstOld && firstOld.postId === firstNewId && firstOld.authorName === firstNewAuthor) {
                var addedCount = cnt - existingPosts
                if (addedCount > 0) {
                    var start = existingPosts
                    if (hasTailMore) {
                        model.replace(existingSize - 1, nav.normalizePost(list[start], start))
                        start = start + 1
                    }
                    for (var j = start; j < cnt; j++) {
                        model.append(nav.normalizePost(list[j], j))
                    }
                    if (hasMore) {
                        model.append(nav.makeMoreRow(moreLabel, false))
                    }
                } else {
                    if (hasMore) {
                        if (hasTailMore) model.replace(existingSize - 1, nav.makeMoreRow(moreLabel, false))
                        else model.append(nav.makeMoreRow(moreLabel, false))
                    } else if (hasTailMore) {
                        if (typeof model.removeAt === "function") model.removeAt(existingSize - 1)
                        else model.replace(existingSize - 1, nav.makeMoreRow("Đã hết bài viết", false))
                    }
                }
                return cnt
            }
        }
        model.clear()
        for (var i = 0; i < cnt; i++) {
            model.append(nav.normalizePost(list[i], i))
        }
        if (hasMore && cnt > 0) {
            model.append(nav.makeMoreRow(moreLabel, false))
        }
        return cnt
    }

    function appendPostDelta(model, deltaArr, hasMore, moreLabel) {
        var list = deltaArr ? deltaArr : []
        var existingSize = model.size()
        var tail = existingSize > 0 ? model.value(existingSize - 1) : false
        var hasTailMore = !!(tail && tail.isMore)
        var existingPosts = hasTailMore ? (existingSize - 1) : existingSize
        var seen = {}
        for (var k = 0; k < existingPosts; k++) {
            var ex = model.value(k)
            if (ex && ex.postId && ex.postId.length > 0) seen[ex.postId] = true
        }
        var fresh = []
        for (var i = 0; i < list.length; i++) {
            var cand = list[i]
            if (!cand) continue
            var cid = cand.id ? ("" + cand.id) : ""
            if (cid.length > 0 && seen[cid]) continue
            if (cid.length > 0) seen[cid] = true
            fresh.push(cand)
        }
        if (fresh.length > 0) {
            var writeIdx = existingPosts
            var start = 0
            if (hasTailMore) {
                model.replace(existingSize - 1, nav.normalizePost(fresh[0], writeIdx))
                start = 1
                writeIdx = writeIdx + 1
            }
            for (var j = start; j < fresh.length; j++) {
                model.append(nav.normalizePost(fresh[j], writeIdx))
                writeIdx = writeIdx + 1
            }
            if (hasMore) {
                model.append(nav.makeMoreRow(moreLabel, false))
            }
            return writeIdx
        }
        if (hasMore) {
            if (hasTailMore) model.replace(existingSize - 1, nav.makeMoreRow(moreLabel, false))
            else if (existingPosts > 0) model.append(nav.makeMoreRow(moreLabel, false))
        } else if (hasTailMore) {
            if (typeof model.removeAt === "function") model.removeAt(existingSize - 1)
            else model.replace(existingSize - 1, nav.makeMoreRow("Đã hết bài viết", false))
        }
        return existingPosts
    }

    function patchModelMedia(model, updates) {
        if (!updates || updates.length === 0) return 0
        var byId = {}
        var hasAny = false
        for (var k = 0; k < updates.length; k++) {
            var u = updates[k]
            if (u && u.id) {
                byId["" + u.id] = u
                hasAny = true
            }
        }
        if (!hasAny) return 0
        var patched = 0
        var n = model.size()
        for (var i = 0; i < n; i++) {
            var row = model.value(i)
            if (!row || row.isMore || !row.postId) continue
            var upd = byId["" + row.postId]
            if (!upd) continue
            var changed = false
            if (upd.author_avatar_local && upd.author_avatar_local.length > 0) {
                var newAv = nav.toFileUri("" + upd.author_avatar_local)
                if (!row.hasAvatar || row.avatarUri !== newAv) {
                    row.hasAvatar = true
                    row.avatarUri = newAv
                    changed = true
                }
            }
            var imgs = []
            try { imgs = row.imagesJson ? JSON.parse(row.imagesJson) : [] } catch (e1) { imgs = [] }
            var locs = []
            try { locs = row.imagesLocalJson ? JSON.parse(row.imagesLocalJson) : [] } catch (e2) { locs = [] }
            if (upd.images_local && upd.images_local.length > 0) {
                var maxL = upd.images_local.length > locs.length ? upd.images_local.length : locs.length
                var mergedLocs = []
                for (var m = 0; m < maxL; m++) {
                    var nv = (m < upd.images_local.length && upd.images_local[m]) ? ("" + upd.images_local[m]) : ""
                    var ov = (m < locs.length && locs[m]) ? ("" + locs[m]) : ""
                    mergedLocs.push(nv.length > 0 ? nv : ov)
                }
                locs = mergedLocs
            }
            var imgLocal = (upd.image_local && upd.image_local.length > 0) ? ("" + upd.image_local) : ""
            if (imgLocal.length > 0) {
                if (locs.length === 0) locs = [imgLocal]
                else if (!locs[0]) locs[0] = imgLocal
            }
            var shown = []
            if (imgLocal.length > 0) {
                shown.push(nav.toFileUri(imgLocal))
            } else if (locs.length > 0 && locs[0]) {
                shown.push(nav.toFileUri("" + locs[0]))
            }
            for (var sIdx = 0; sIdx < locs.length; sIdx++) {
                if (locs[sIdx]) {
                    var fu = nav.toFileUri("" + locs[sIdx])
                    if (shown.indexOf(fu) === -1) shown.push(fu)
                }
            }
            if (shown.length === 0 && row.imageUri && row.imageUri.length > 0) {
                shown.push(row.imageUri)
            }
            var newHasImg = shown.length > 0
            var newImgUri = newHasImg ? shown[0] : ""
            var newHasImg2 = shown.length > 1
            var newImg2Uri = newHasImg2 ? shown[1] : ""
            var totalPhotos = imgs.length > shown.length ? imgs.length : shown.length
            var newHasExtra = false
            var newExtraTxt = ""
            if (newHasImg2 && totalPhotos > 2) {
                newHasExtra = true
                newExtraTxt = "+" + (totalPhotos - 2)
            } else if (newHasImg && !newHasImg2 && totalPhotos > 1) {
                newHasExtra = true
                newExtraTxt = "+" + (totalPhotos - 1) + ((row.hasVideo || row.hasPlayable) ? "" : " ảnh")
            }
            var newLocsJson = JSON.stringify(locs)
            if (row.hasImage !== newHasImg || row.imageUri !== newImgUri || row.hasImage2 !== newHasImg2 || row.image2Uri !== newImg2Uri || row.hasExtraPhotos !== newHasExtra || row.extraPhotosText !== newExtraTxt || row.imagesLocalJson !== newLocsJson) {
                row.hasImage = newHasImg
                row.imageUri = newImgUri
                row.hasImage2 = newHasImg2
                row.image2Uri = newImg2Uri
                row.hasExtraPhotos = newHasExtra
                row.extraPhotosText = newExtraTxt
                row.imagesLocalJson = newLocsJson
                changed = true
            }
            if (changed) {
                model.replace(i, row)
                patched = patched + 1
            }
        }
        return patched
    }

    function patchGroupListMedia(updates) {
        if (!updates || updates.length === 0) return 0
        var byUrl = {}
        for (var k = 0; k < updates.length; k++) {
            var u = updates[k]
            if (u && u.url && u.image_local) byUrl["" + u.url] = "" + u.image_local
        }
        var patched = 0
        var n = groupListModel.size()
        for (var i = 0; i < n; i++) {
            var row = groupListModel.value(i)
            if (!row || !row.url) continue
            var lp = byUrl["" + row.url]
            if (!lp) continue
            var uri = nav.toFileUri(lp)
            if (!row.hasAvatar || row.avatarUri !== uri) {
                row.hasAvatar = true
                row.avatarUri = uri
                groupListModel.replace(i, row)
                patched = patched + 1
            }
        }
        return patched
    }

    function pollActiveMedia() {
        var stream = nav.tab
        var since = 0
        var myGen = 0
        if (stream === "feed") {
            if (nav.feedMediaPending > 0 && !nav.feedMediaPolling) {
                nav.feedMediaPolling = true
                since = nav.feedMediaSeq
                myGen = nav.feedReqGen
            } else if (nav.videosMediaPending > 0 && !nav.videosMediaPolling) {
                stream = "videos"
                nav.videosMediaPolling = true
                since = nav.videosMediaSeq
                myGen = nav.videosReqGen
            } else {
                return
            }
        } else if (stream === "videos") {
            if (nav.videosMediaPending <= 0 || nav.videosMediaPolling) return
            nav.videosMediaPolling = true
            since = nav.videosMediaSeq
            myGen = nav.videosReqGen
        } else if (stream === "groups") {
            if (nav.groupsMediaPending <= 0 || nav.groupsMediaPolling) return
            nav.groupsMediaPolling = true
            since = nav.groupsMediaSeq
            myGen = nav.groupsReqGen
        } else {
            return
        }
        nav.api("GET", "/api/media/status?stream=" + stream + "&since=" + since, null, function(r, st) {
            if (stream === "feed") {
                nav.feedMediaPolling = false
                if (myGen !== nav.feedReqGen) return
                if (!r || !r.ok) {
                    nav.feedMediaErrs = nav.feedMediaErrs + 1
                    if (nav.feedMediaErrs >= 3) nav.feedMediaPending = 0
                    return
                }
                nav.feedMediaErrs = 0
                if (typeof r.seq === "number" && r.seq > nav.feedMediaSeq) nav.feedMediaSeq = r.seq
                nav.feedMediaPending = (typeof r.pending === "number" && r.pending > 0) ? r.pending : 0
                if (r.self_avatar_local && r.self_avatar_local.length > 0) {
                    nav.selfAvatarUri = nav.toFileUri(r.self_avatar_local)
                }
                if (r.updates && r.updates.length > 0) nav.patchModelMedia(feedModel, r.updates)
            } else if (stream === "videos") {
                nav.videosMediaPolling = false
                if (myGen !== nav.videosReqGen) return
                if (!r || !r.ok) {
                    nav.videosMediaErrs = nav.videosMediaErrs + 1
                    if (nav.videosMediaErrs >= 3) nav.videosMediaPending = 0
                    return
                }
                nav.videosMediaErrs = 0
                if (typeof r.seq === "number" && r.seq > nav.videosMediaSeq) nav.videosMediaSeq = r.seq
                nav.videosMediaPending = (typeof r.pending === "number" && r.pending > 0) ? r.pending : 0
                if (r.updates && r.updates.length > 0) nav.patchModelMedia(videoModel, r.updates)
            } else if (stream === "groups") {
                nav.groupsMediaPolling = false
                if (myGen !== nav.groupsReqGen) return
                if (!r || !r.ok) {
                    nav.groupsMediaErrs = nav.groupsMediaErrs + 1
                    if (nav.groupsMediaErrs >= 3) nav.groupsMediaPending = 0
                    return
                }
                nav.groupsMediaErrs = 0
                if (typeof r.seq === "number" && r.seq > nav.groupsMediaSeq) nav.groupsMediaSeq = r.seq
                nav.groupsMediaPending = (typeof r.pending === "number" && r.pending > 0) ? r.pending : 0
                if (r.updates && r.updates.length > 0) nav.patchModelMedia(groupPostModel, r.updates)
                if (r.group_updates && r.group_updates.length > 0) nav.patchGroupListMedia(r.group_updates)
            }
        })
    }

    function finishStreamTopup(stream, hasMore, addedCnt, prevCount, newCount, respBatchStart, now) {
        if (addedCnt <= 0) {
            return nav.armBatchPrefetch(stream, true, prevCount, newCount, hasMore, 0, respBatchStart, now)
        }
        var nextTrig = (hasMore && newCount > 0) ? 0 : -1
        var alreadyScrolled = false
        if (stream === "feed") {
            nav.feedNextTriggerIdx = nextTrig
            nav.feedBatchLoadedAt = now
            nav.feedMoreAfter = now + 350
            alreadyScrolled = nav.feedUserScrolled && nav.tab === "feed"
        } else if (stream === "videos") {
            nav.videosNextTriggerIdx = nextTrig
            nav.videosBatchLoadedAt = now
            nav.videosMoreAfter = now + 350
            alreadyScrolled = nav.videosUserScrolled && nav.tab === "videos"
        } else if (stream === "groups") {
            nav.groupsNextTriggerIdx = nextTrig
            nav.groupsBatchLoadedAt = now
            nav.groupsMoreAfter = now + 350
            alreadyScrolled = nav.groupsUserScrolled && nav.tab === "groups" && nav.groupSubTab === "posts"
        }
        if (alreadyScrolled && hasMore && nextTrig === 0) {
            if (stream === "feed") {
                nav.feedMoreAfter = 0
                nav.loadFeed(false, true, true, false)
            } else if (stream === "videos") {
                nav.videosMoreAfter = 0
                nav.loadVideos(false, true, true, false)
            } else if (stream === "groups") {
                nav.groupsMoreAfter = 0
                nav.loadGroups(false, true, true, false)
            }
        }
        return nextTrig
    }

    function syncModelReaction(model, postId, fbId, rxKey, reacts, comms, shares, cmJson) {
        var hasFb = !!(fbId && fbId.length > 0)
        var hasPid = !!(postId && postId.length > 0)
        if (!hasFb && !hasPid) return
        var n = model.size()
        for (var i = 0; i < n; i++) {
            var it = model.value(i)
            if (!it || it.isMore) continue
            var matchFb = hasFb && it.feedbackId === fbId
            var matchPid = hasPid && it.postId === postId
            if (matchFb || matchPid) {
                if (hasFb) it.feedbackId = fbId
                it.viewerReaction = rxKey
                it.viewerLiked = rxKey > 0
                it.rxIcon = nav.rxMetaIcon(rxKey)
                it.rxLabel = nav.rxMetaLabel(rxKey)
                it.rxColor = nav.rxMetaColor(rxKey)
                it.reactions = reacts
                it.comments = comms
                if (shares !== null && shares !== undefined && shares >= 0) it.shares = shares
                it.statsLine = nav.buildStatsLine(reacts, comms, it.shares ? it.shares : 0, rxKey)
                it.hasStats = it.statsLine.length > 0
                it.hasStatsRx = reacts > 0 || rxKey > 0
                it.statsRxIcon = rxKey > 0 ? nav.rxMetaIcon(rxKey) : "asset:///icons/rx_1.png"
                if (cmJson !== null && cmJson !== undefined && cmJson.length > 0) {
                    it.previewCommentsJson = cmJson
                }
                model.replace(i, it)
            }
        }
    }

    function syncAllModels(postId, fbId, rxKey, reacts, comms, shares, cmJson) {
        nav.syncModelReaction(feedModel, postId, fbId, rxKey, reacts, comms, shares, cmJson)
        nav.syncModelReaction(videoModel, postId, fbId, rxKey, reacts, comms, shares, cmJson)
        if (nav.reelOverlayOpen && nav.reelKeepHud) nav.syncReelHudMeta()
        nav.syncModelReaction(groupPostModel, postId, fbId, rxKey, reacts, comms, shares, cmJson)
        nav.syncModelReaction(searchPostModel, postId, fbId, rxKey, reacts, comms, shares, cmJson)
        if (nav.activeEntityReady) {
            try { nav.activeEntityPage.syncLocalPost(postId, fbId, rxKey, reacts, comms, shares, cmJson) } catch (ee) {}
        }
        if (nav.activeProfileReady) {
            try { nav.activeProfilePage.syncLocalPost(postId, fbId, rxKey, reacts, comms, shares, cmJson) } catch (ep) {}
        }
    }

    function openReactionPicker(item) {
        if (!item || item.isMore) return
        nav.lastCardActMs = (new Date()).getTime()
        nav.rxTargetPostId = item.postId ? item.postId : ""
        nav.rxTargetFbId = item.feedbackId ? item.feedbackId : ""
        nav.rxTargetPermalink = item.permalink ? item.permalink : ""
        nav.rxTargetAuthor = item.authorName ? item.authorName : "bài viết"
        nav.rxTargetCur = item.viewerReaction ? item.viewerReaction : (item.viewerLiked ? 1 : 0)
        nav.rxTargetReacts = item.reactions ? item.reactions : 0
        nav.rxTargetComms = item.comments ? item.comments : 0
        nav.rxTargetShares = item.shares ? item.shares : 0
        nav.rxPickerOpen = true
    }

    function closeReactionPicker() {
        nav.rxPickerOpen = false
    }

    function pickReactionFromTray(k) {
        nav.rxPickerOpen = false
        var nextK = (nav.rxTargetCur === k) ? 0 : k
        nav.sendPostReaction(
            nav.rxTargetPostId,
            nav.rxTargetFbId,
            nav.rxTargetPermalink,
            nav.rxTargetCur,
            nextK,
            nav.rxTargetReacts,
            nav.rxTargetComms,
            nav.rxTargetShares
        )
    }

    function quickToggleLike(item) {
        if (!item || item.isMore) return
        nav.lastCardActMs = (new Date()).getTime()
        var curK = item.viewerReaction ? item.viewerReaction : (item.viewerLiked ? 1 : 0)
        var nextK = curK > 0 ? 0 : 1
        nav.sendPostReaction(
            item.postId ? item.postId : "",
            item.feedbackId ? item.feedbackId : "",
            item.permalink ? item.permalink : "",
            curK,
            nextK,
            item.reactions ? item.reactions : 0,
            item.comments ? item.comments : 0,
            item.shares ? item.shares : 0
        )
    }

    function sendPostReaction(postId, fbId, permalink, curK, nextK, curReacts, curComms, curShares) {
        var delta = 0
        if (curK === 0 && nextK > 0) delta = 1
        else if (curK > 0 && nextK === 0) delta = -1
        var optReacts = curReacts + delta
        if (optReacts < 0) optReacts = 0
        nav.syncAllModels(postId, fbId, nextK, optReacts, curComms, curShares, "")
        nav.api("POST", "/api/react", {
            "post_id": postId,
            "permalink": permalink,
            "feedback_id": fbId,
            "like": nextK > 0,
            "reaction_type": nextK
        }, function(r, st) {
            if (r && r.caps) nav.applyCaps(r.caps)
            if (!r || !r.ok) {
                nav.syncAllModels(postId, fbId, curK, curReacts, curComms, curShares, "")
                nav.showToast((r && r.error) ? r.error : ("Chưa gửi được cảm xúc (HTTP " + st + ")."))
                return
            }
            var finalFb = (r.feedback_id && r.feedback_id.length > 0) ? r.feedback_id : fbId
            var finalK = (typeof r.reaction_type === "number") ? r.reaction_type : (r.liked ? 1 : 0)
            var finalReacts = (typeof r.reactions === "number" && r.reactions >= 0) ? r.reactions : optReacts
            nav.syncAllModels(postId, finalFb, finalK, finalReacts, curComms, curShares, "")
            if (finalK > 1) nav.showToast("Đã thả " + nav.rxMetaLabel(finalK) + ".")
        })
    }

    function openPhotoViewer(imagesJson, localsJson, startIdx) {
        nav.openPhotoViewerEx(imagesJson, localsJson, startIdx, false, -1)
    }

    function openPhotoViewerEx(imagesJson, localsJson, startIdx, hasPostVideo, videoSlot) {
        var p = nav.createSubPage("PhotoViewerPage.qml", "trình xem ảnh")
        if (!p) return
        p.base = nav.base
        p.photosJson = (imagesJson && imagesJson.length > 0) ? imagesJson : "[]"
        p.localsJson = (localsJson && localsJson.length > 0) ? localsJson : "[]"
        p.hasPostVideo = !!hasPostVideo
        p.videoSlot = (typeof videoSlot === "number") ? videoSlot : -1
        p.navPane = nav
        p.hostReady = true
        nav.pageDepth = nav.pageDepth + 1
        nav.push(p)
        p.openAt(startIdx ? startIdx : 0)
    }

    function openPostDetail(item) {
        if (!item || item.isMore) return
        if ((new Date()).getTime() - nav.lastCardActMs < 500) return
        var p = nav.createSubPage("PostDetailPage.qml", "chi tiết bài viết")
        if (!p) return
        p.base = nav.base
        p.postId = item.postId ? item.postId : ""
        p.permalink = item.permalink ? item.permalink : ""
        p.initial = item.initial ? item.initial : nav.pickInitial(item.authorLine)
        p.avatarFallback = item.avatarFallback ? item.avatarFallback : nav.pickAvatarFallback(item.authorLine)
        p.hasAvatar = !!item.hasAvatar
        p.avatarUri = item.avatarUri ? item.avatarUri : ""
        p.authorId = item.authorId ? ("" + item.authorId) : ""
        p.authorUrl = item.authorUrl ? ("" + item.authorUrl) : ""
        p.authorAvatarUrl = item.authorAvatarUrl ? ("" + item.authorAvatarUrl) : ""
        p.authorName = item.authorName ? item.authorName : "Facebook"
        p.authorLine = item.authorLine ? item.authorLine : "Facebook"
        p.groupName = item.groupName ? item.groupName : ""
        p.groupUrl = (item.groupUrl && item.groupUrl.length > 0) ? item.groupUrl : nav.extractGroupUrlFromPerm(item.permalink)
        p.hasGroupHeader = !!item.hasGroupHeader
        p.headerTitle = (item.headerTitle && item.headerTitle.length > 0) ? item.headerTitle : p.authorLine
        p.headerSub = (item.headerSub && item.headerSub.length > 0) ? item.headerSub : (item.metaLine ? item.metaLine : "")
        p.metaLine = item.metaLine ? item.metaLine : ""
        p.fullText = item.fullText ? item.fullText : (item.text ? item.text : "")
        p.videoTitle = item.videoTitle ? item.videoTitle : ""
        p.hasVideo = !!item.hasVideo
        p.hasPlayable = !!item.hasPlayable
        p.hasHD = !!item.hasHD
        p.videoKey = item.videoKey ? item.videoKey : ""
        p.videoSlot = (typeof item.videoSlot === "number") ? item.videoSlot : ((item.hasVideo || item.hasPlayable) && item.hasImage && !item.hasImage2 ? 0 : -1)
        p.videoPermalink = item.videoPermalink ? ("" + item.videoPermalink) : ""
        p.hasImage = !!item.hasImage
        p.imageUri = item.imageUri ? item.imageUri : ""
        p.hasImage2 = !!item.hasImage2
        p.image2Uri = item.image2Uri ? item.image2Uri : ""
        p.hasExtraPhotos = !!item.hasExtraPhotos
        p.extraPhotosText = item.extraPhotosText ? item.extraPhotosText : ""
        p.imagesJson = item.imagesJson ? item.imagesJson : "[]"
        p.imagesLocalJson = item.imagesLocalJson ? item.imagesLocalJson : "[]"
        p.feedbackId = item.feedbackId ? item.feedbackId : ""
        var rk = item.viewerReaction ? item.viewerReaction : (item.viewerLiked ? 1 : 0)
        p.viewerReaction = rk
        p.liked = rk > 0
        p.reactions = item.reactions ? item.reactions : 0
        p.comments = item.comments ? item.comments : 0
        p.shares = item.shares ? item.shares : 0
        p.commentsArrJson = (item.previewCommentsJson && item.previewCommentsJson.length > 0) ? item.previewCommentsJson : "[]"
        p.navPane = nav
        p.hostReady = true
        p.rebuildList()
        nav.pageDepth = nav.pageDepth + 1
        nav.push(p)
        p.hydrateAndLoadComments(false)
    }

    function formatShortCount(n) {
        var v = (typeof n === "number" && n > 0) ? n : 0
        if (v <= 0) return ""
        if (v >= 1000000) return (Math.round(v / 100000) / 10).toString().replace(".", ",") + "M"
        if (v >= 10000) return Math.floor(v / 1000) + "K"
        if (v >= 1000) return (Math.round(v / 100) / 10).toString().replace(".", ",") + "K"
        return "" + v
    }

    function scheduleReelsBoot() {
        if (!nav.loggedIn || nav.reelsBootScheduled || nav.videosLoaded || nav.videosLoading) return
        nav.reelsBootScheduled = true
        reelsBootTimer.start()
    }

    function formatReelsHint(isMore, hasMore, addedCount, nextTrig, fallbackMeta, fromCache) {
        var rb = nav.reelsBatchSize
        if (!hasMore) return fallbackMeta && !isMore ? fallbackMeta : "đã hết Reels mới"
        if (!isMore && fromCache) return "đã lưu · vuốt reel 1 tải +" + rb
        if (!isMore || nextTrig === 0) return "vuốt dọc để tải sẵn +" + rb
        if (isMore && addedCount <= 0) return "tạm chưa có thêm Reels"
        return "tải tiếp từ reel " + (nextTrig + 1)
    }

    function playOrHydrateReel(item, quality) {
        if (!item || item.isMore) return
        if (typeof item.rowIdx === "number" && item.rowIdx >= 0) {
            nav.videosCurIdx = item.rowIdx
        }
        var q = (quality === "hd") ? "hd" : "sd"
        if (item.hasPlayable && item.videoKey && item.videoKey.length > 0) {
            nav.playReelInline(item.videoKey, q, false)
            return
        }
        if (nav.reelsHydrating) {
            nav.showToast("Đang lấy link phát Reel, anh chờ giây lát...")
            return
        }
        if ((!item.postId || item.postId.length === 0) && (!item.permalink || item.permalink.length === 0) && (!item.videoPermalink || item.videoPermalink.length === 0)) {
            nav.openPostDetail(item)
            return
        }
        nav.reelsHydrating = true
        nav.showToast("Đang tìm link phát Reel...")
        var payload = {
            "post_id": item.postId ? item.postId : "",
            "permalink": item.permalink ? item.permalink : "",
            "video_permalink": item.videoPermalink ? item.videoPermalink : "",
            "video_only": true
        }
        nav.api("POST", "/api/post/hydrate", payload, function(r) {
            nav.reelsHydrating = false
            if (r && r.ok && r.has_playable && r.video_key && r.video_key.length > 0) {
                var n = videoModel.size()
                for (var i = 0; i < n; i++) {
                    var row = videoModel.value(i)
                    if (row && !row.isMore && ((item.postId && row.postId === item.postId) || (item.permalink && row.permalink === item.permalink))) {
                        row.hasPlayable = true
                        row.hasHD = !!r.has_hd
                        row.videoKey = "" + r.video_key
                        if (r.feedback_id && r.feedback_id.length > 0 && (!row.feedbackId || row.feedbackId.length === 0)) {
                            row.feedbackId = "" + r.feedback_id
                        }
                        videoModel.replace(i, row)
                        break
                    }
                }
                nav.playReelInline("" + r.video_key, q, false)
                return
            }
            nav.showToast("Chưa thấy link phát trực tiếp, đang mở chi tiết bài...")
            nav.openPostDetail(item)
        })
    }

    function playVideo(videoKey, quality) {
        if (!videoKey || videoKey.length === 0) {
            nav.showToast("Video này chưa có link phát trực tiếp.")
            return
        }
        if (nav.videoPreparing) {
            nav.showToast("Đang tải đệm video, anh chờ giây lát...")
            return
        }
        var q = (quality === "hd") ? "hd" : "sd"
        nav.videoPreparing = true
        nav.showToast(q === "hd" ? "Đang tải đệm video HD..." : "Đang tải đệm video...")
        nav.api("POST", "/api/video/prepare", { "id": videoKey, "quality": q }, function(r) {
            nav.videoPreparing = false
            if (!r || !r.ok) {
                nav.showToast((r && r.error) ? r.error : "Chưa mở được video này.")
                return
            }
            var fileTarget = (r.file_uri && r.file_uri.length > 0) ? ("" + r.file_uri) : ""
            var httpTarget = (r.stream_url && r.stream_url.length > 0) ? ("" + r.stream_url) : ""
            var target = (fileTarget.length > 0) ? fileTarget : httpTarget
            var pUrl = (r.player_url && r.player_url.length > 0) ? ("" + r.player_url) : ""
            if (target.length === 0 && pUrl.length === 0) {
                nav.showToast("Không có đường dẫn phát video.")
                return
            }
            var mime = r.mime ? ("" + r.mime) : "video/mp4"
            var normQ = (r.quality === "hd") ? "hd" : q
            var szBytes = r.size_bytes ? r.size_bytes : 0
            var noteStr = r.note ? ("" + r.note) : ""
            var vMode = nav.currentVideoMode()
            if (vMode === "external") {
                if (szBytes > 0) {
                    nav.showToast("Đang mở video (" + nav.fmtSize(szBytes) + ")...")
                } else if (noteStr.length > 0) {
                    nav.showToast(noteStr)
                }
                nav.openMediaExternal(target, mime)
            } else if (vMode === "card_http") {
                var uHttp = (httpTarget.length > 0) ? httpTarget : fileTarget
                nav.openMediaCard(uHttp, mime, szBytes, noteStr, "card_http")
            } else if (vMode === "card_view") {
                nav.openMediaCard(target, mime, szBytes, noteStr, "card_view")
            } else {
                nav.openVideoPlayer(pUrl, target, mime, normQ, szBytes, noteStr)
            }
        })
    }

    function openComposer(pickPhoto) {
        var p = nav.createSubPage("ComposerPage.qml", "khung đăng bài")
        if (!p) return
        var nm = nav.headerUserLabel()
        p.base = nav.base
        p.authorName = nm.length > 0 ? nm : "Facebook"
        p.initial = nav.pickInitial(nm)
        p.selfAvatarUri = nav.selfAvatarUri
        p.capCanPost = nav.capCanPost
        p.navPane = nav
        p.hostReady = true
        nav.pageDepth = nav.pageDepth + 1
        nav.push(p)
        if (pickPhoto) p.triggerAutoPick()
    }

    function handlePostPublished() {
        nav.pop()
        nav.showToast("Đã đăng bài lên Facebook!")
        nav.loadFeed(true, false)
    }

    function openEntityPageWithAnchor(title, subtitle, rawUrl, anchorItem) {
        if (!rawUrl || rawUrl.length === 0) {
            nav.showToast("Mục này chưa có đường dẫn để mở.")
            return
        }
        var p = nav.createSubPage("EntityFeedPage.qml", "trang hoặc nhóm")
        if (!p) return
        var isGrp = (("" + rawUrl).toLowerCase().indexOf("/groups/") !== -1)
        p.base = nav.base
        p.entityTitle = (title && title.length > 0) ? title : (isGrp ? "Nhóm" : "Trang / Nhóm")
        p.entitySubtitle = subtitle ? subtitle : ""
        p.entityUrl = rawUrl
        p.isGroupPage = isGrp
        p.navPane = nav
        p.hostReady = true
        if (anchorItem) {
            p.setAnchorPost(anchorItem)
        }
        nav.activeEntityPage = p
        nav.activeEntityReady = true
        nav.pageDepth = nav.pageDepth + 1
        nav.push(p)
        p.reload(false)
    }

    function openEntityPage(title, subtitle, rawUrl) {
        nav.openEntityPageWithAnchor(title, subtitle, rawUrl, null)
    }

    function openGroupFromPost(item) {
        if (!item || item.isMore) return
        var gUrl = (item.groupUrl && item.groupUrl.length > 0) ? ("" + item.groupUrl) : nav.extractGroupUrlFromPerm(item.permalink)
        if (!gUrl || gUrl.length === 0) {
            nav.openPostDetail(item)
            return
        }
        if (nav.pageDepth >= 2 && nav.activeEntityReady && nav.activeEntityPage && nav.activeEntityPage.entityUrl === gUrl) {
            nav.pop()
            return
        }
        var gTitle = (item.groupName && item.groupName.length > 0) ? ("" + item.groupName) : "Nhóm"
        nav.openEntityPageWithAnchor(gTitle, "Nhóm", gUrl, item)
    }

    function openAuthorProfile(item) {
        if (!item || item.isMore) return
        var aId = item.authorId ? ("" + item.authorId) : ""
        var aUrl = item.authorUrl ? ("" + item.authorUrl) : ""
        var aName = (item.authorName && item.authorName.length > 0) ? ("" + item.authorName) : ((item.author && item.author.length > 0) ? ("" + item.author) : "Facebook")
        if (aId.length === 0 && aUrl.length === 0 && (aName.length === 0 || aName === "Facebook")) {
            nav.showToast("Chưa xác định được tài khoản của bài viết này.")
            return
        }
        var p = nav.createSubPage("ProfilePage.qml", "trang cá nhân")
        if (!p) return
        p.base = nav.base
        p.navPane = nav
        p.hostReady = true
        p.profileId = aId
        p.profileUrl = aUrl
        p.profileName = aName
        p.profileAvatarUrl = item.authorAvatarUrl ? ("" + item.authorAvatarUrl) : (item.avatarUrl ? ("" + item.avatarUrl) : "")
        p.profileHasAvatar = !!item.hasAvatar
        p.profileAvatarUri = item.avatarUri ? ("" + item.avatarUri) : ""
        p.profileAvatarFallback = item.avatarFallback ? ("" + item.avatarFallback) : nav.pickAvatarFallback(aName)
        p.profileInitial = item.initial ? ("" + item.initial) : nav.pickInitial(aName)
        p.profileCanMessage = (aId.length > 0 || aUrl.length > 0 || (aName.length > 0 && aName !== "Facebook"))
        nav.activeProfilePage = p
        nav.activeProfileReady = true
        nav.pageDepth = nav.pageDepth + 1
        nav.push(p)
        p.reload(false)
    }

    function openSelfProfile() {
        var p = nav.createSubPage("ProfilePage.qml", "trang cá nhân")
        if (!p) return
        var uName = nav.headerUserLabel()
        if (!uName || uName.length === 0) uName = "Trang cá nhân"
        p.base = nav.base
        p.navPane = nav
        p.hostReady = true
        p.isSelfProfile = true
        p.profileId = "me"
        p.profileUrl = "https://web.facebook.com/me"
        p.profileName = uName
        p.profileAvatarUrl = ""
        p.profileHasAvatar = nav.selfAvatarUri.length > 0
        p.profileAvatarUri = nav.selfAvatarUri
        p.profileAvatarFallback = nav.pickAvatarFallback(uName)
        p.profileInitial = nav.pickInitial(uName)
        p.profileCanMessage = false
        nav.activeProfilePage = p
        nav.activeProfileReady = true
        nav.pageDepth = nav.pageDepth + 1
        nav.push(p)
        p.reload(false)
    }

    function switchTab(nextTab) {
        nav.rxPickerOpen = false
        nav.stopReelInline(false)
        var wasTab = nav.tab
        nav.tab = nextTab
        if (nextTab === "feed") {
            if (wasTab === "feed" && nav.feedLoaded && !nav.feedLoading) {
                nav.showToast("Đang cập nhật Bảng tin...")
                nav.loadFeed(true, false)
            } else if (!nav.feedLoaded && !nav.feedLoading) {
                nav.loadFeed(false, false)
            }
        } else if (nextTab === "videos") {
            if (wasTab !== "videos") {
                nav.reelHudVisible = true
            }
            reelsBootTimer.stop()
            if (wasTab === "videos" && nav.videosLoaded && !nav.videosLoading) {
                nav.showToast("Đang cập nhật Reels...")
                nav.loadVideos(true, false, false, false)
            } else if (!nav.videosLoaded && !nav.videosLoading) {
                nav.loadVideos(false, false, false, false)
            } else if (nav.videosCount > 0) {
                nav.reelAutoSuppressKey = ""
                nav.scheduleReelAutoPlay()
            }
        } else if (nextTab === "groups" && !nav.groupsLoaded && !nav.groupsLoading) {
            nav.loadGroups(false, false)
        } else if (nextTab === "notifs") {
            if (wasTab === "notifs" && nav.notifsLoaded && !nav.notifsLoading) {
                nav.loadNotifs(true, false, false)
            } else if (nav.notifsNeedsSilentRefresh && !nav.notifsLoading) {
                nav.notifsNeedsSilentRefresh = false
                nav.loadNotifs(true, false, true)
            } else if (!nav.notifsLoaded && !nav.notifsLoading) {
                nav.loadNotifs(false, false, false)
            }
        } else if (nextTab === "settings") {
            nav.refreshStatus()
        }
    }

    function setFeedFilter(f) {
        if (nav.feedFilter === f && nav.feedLoaded && !nav.feedError) return
        nav.feedFilter = f
        nav.feedMoreAfter = 0
        nav.loadFeed(true, false)
    }

    function jumpToProbe() {
        nav.rxPickerOpen = false
        var d = nav.pageDepth
        for (var i = 0; i < d; i++) {
            if (nav.shellReady) nav.shell.pop()
        }
        nav.pageDepth = 0
        nav.activeEntityReady = false
        nav.activeProfileReady = false
        if (nav.shellReady) nav.shell.peekEnabled = false
        nav.tab = "settings"
        nav.runProbe()
    }

    function pingCore() {
        nav.api("GET", "/api/ping", null, function(r) {
            if (r && r.ok) {
                nav.engineUp = true
                nav.bootFailed = false
                if (r.version) nav.coreVersion = r.version
                bootTimer.stop()
                nav.refreshStatus()
            } else {
                nav.bootTries = nav.bootTries + 1
                if (nav.bootTries >= 55) {
                    nav.bootFailed = true
                    bootTimer.stop()
                }
            }
        })
    }

    function retryBoot() {
        nav.bootTries = 0
        nav.bootFailed = false
        bootTimer.start()
        nav.pingCore()
    }

    function clearStep() {
        nav.hasLoginStep = false
        nav.stepType = ""
        nav.stepInstr = ""
        nav.stepFieldId = ""
        nav.stepFieldLabel = "Mã xác thực"
        nav.stepFieldSecret = false
        nav.stepWaitData = ""
        nav.stepCanCancel = false
        nav.opt0 = ""
        nav.opt1 = ""
        nav.opt2 = ""
        nav.opt3 = ""
        stepInput.text = ""
    }

    function applyProbeSummary(s) {
        if (!s) return
        nav.probeHeadline = s.headline_note ? s.headline_note : ""
        nav.reportExists = true
        nav.reportBytes = s.report_bytes ? s.report_bytes : 0
        if (s.display_name) nav.displayName = s.display_name
        nav.probeCountsLine = "Bảng tin: " + (s.feed_found ? s.feed_found : 0) +
            " · Video: " + (s.videos_found ? s.videos_found : 0) +
            " · Bài nhóm: " + (s.group_posts ? s.group_posts : 0) +
            " · Nhóm: " + (s.groups_found ? s.groups_found : 0) +
            " · T.báo: " + (s.notifs_found ? s.notifs_found : 0) +
            " · Tìm: " + ((s.search_entities ? s.search_entities : 0) + (s.search_posts ? s.search_posts : 0))
        var lines = []
        var eps = s.endpoints ? s.endpoints : []
        for (var i = 0; i < eps.length; i++) {
            var e = eps[i]
            if (e.error) {
                lines.push("• " + e.name + ": LỖI — " + e.error)
            } else {
                var st = e.checkpoint ? "Checkpoint" : (e.logged_in ? "Đã vào" : "Khác")
                lines.push("• " + e.name + ": HTTP " + e.status_code + " | " + nav.fmtSize(e.bytes) +
                    " | " + st + " | doc_id: " + e.doc_ids + " | đọc: " + e.parsed_count)
            }
        }
        nav.probeDetails = lines.join("\n")
    }

    function refreshStatus() {
        nav.api("GET", "/api/status", null, function(r) {
            if (!r || !r.ok) return
            if (!nav.uiPrefsApplied && nav.shellReady) {
                nav.uiPrefsApplied = true
                if (typeof r.dark !== "undefined") nav.shell.applyDark(!!r.dark)
                if (typeof r.font === "number" && r.font > 0) nav.shell.applyFont(r.font)
                if (r.video_mode && r.video_mode.length > 0) nav.shell.applyVideoMode("" + r.video_mode)
                if (r.reels_play_mode && r.reels_play_mode.length > 0) {
                    nav.shell.applyReelsPlayMode("" + r.reels_play_mode)
                } else if (typeof r.reels_autoplay !== "undefined") {
                    nav.shell.applyReelsAutoPlay(!!r.reels_autoplay)
                }
            }
            nav.loggedIn = !!r.logged_in
            nav.cookieFileExists = !!r.cookie_txt_exists
            nav.reportExists = !!r.report_exists
            nav.reportBytes = r.report_bytes ? r.report_bytes : 0
            if (r.report_path) nav.reportPath = r.report_path
            nav.userMasked = r.user_masked ? r.user_masked : ""
            nav.displayName = r.display_name ? r.display_name : ""
            if (r.self_avatar_local && r.self_avatar_local.length > 0) {
                nav.selfAvatarUri = nav.toFileUri(r.self_avatar_local)
            }
            nav.authMethod = r.method ? r.method : ""
            nav.cookieKeysText = r.cookie_keys ? r.cookie_keys.join(", ") : ""
            if (r.caps) nav.applyCaps(r.caps)
            if (r.last_probe) nav.applyProbeSummary(r.last_probe)
            if (nav.loggedIn && !nav.feedLoaded && !nav.feedLoading) {
                nav.loadFeed(false, false)
            }
            if (nav.loggedIn && !nav.notifsLoaded && !nav.notifsLoading) {
                nav.preloadNotifsSnapshot()
            }
        })
    }

    function runDiscover() {
        if (nav.discovering || nav.probing) return
        nav.discovering = true
        nav.api("POST", "/api/discover", {}, function(r) {
            nav.discovering = false
            if (r && r.ok) {
                if (r.caps) nav.applyCaps(r.caps)
                var f = (r.stats && r.stats.bundles_fetched) ? r.stats.bundles_fetched : 0
                nav.showToast("Đã quét " + f + " gói script · Tổng " + nav.capTotalDocs + " mã.")
            } else {
                nav.showToast((r && r.error) ? r.error : "Chưa dò được mã thao tác.")
            }
        })
    }

    function runSelfTest() {
        if (nav.netBusy || nav.probing) return
        nav.netBusy = true
        nav.netSummary = ""
        nav.api("GET", "/api/selftest", null, function(r) {
            nav.netBusy = false
            if (!r || !r.checks) {
                nav.netSummary = "Không nhận được phản hồi từ lõi FacebookX."
                return
            }
            var lines = []
            for (var i = 0; i < r.checks.length; i++) {
                var c = r.checks[i]
                if (c.ok) {
                    lines.push("✓ " + c.host + " — HTTP " + c.http_status + " (" + c.tls_version + ", " + c.proto + ", " + c.latency_ms + " ms)")
                } else {
                    lines.push("✗ " + c.host + " — " + c.error)
                }
            }
            nav.netSummary = lines.join("\n")
        })
    }

    // ---- Login flows ----
    function applyStepResponse(r, autoUser, autoPass) {
        if (!r) {
            nav.busy = false; nav.busyText = ""
            nav.errorMsg = "Mất liên lạc với lõi FacebookX."
            return
        }
        if (!r.ok) {
            nav.busy = false; nav.busyText = ""
            nav.errorMsg = r.error ? r.error : "Đăng nhập không thành công."
            return
        }
        if (r.done) {
            nav.busy = false; nav.busyText = ""; nav.errorMsg = ""
            fbPass.text = ""
            nav.clearStep()
            nav.showToast("Đăng nhập thành công!")
            nav.tab = "feed"
            nav.refreshStatus()
            return
        }
        var fields = r.fields ? r.fields : []
        if (autoUser && autoPass && r.type === "user_input" && fields.length >= 2) {
            var vals = {}
            var matchedU = false
            var matchedP = false
            for (var i = 0; i < fields.length; i++) {
                var f = fields[i]
                var keyLow = ((f.id || "") + " " + (f.type || "")).toLowerCase()
                if (!matchedP && keyLow.indexOf("pass") !== -1) {
                    vals[f.id] = autoPass; matchedP = true
                } else if (!matchedU && (keyLow.indexOf("user") !== -1 || keyLow.indexOf("email") !== -1 || keyLow.indexOf("phone") !== -1)) {
                    vals[f.id] = autoUser; matchedU = true
                }
            }
            if (matchedU && matchedP) {
                nav.busyText = "Đang xác thực tài khoản với Facebook..."
                nav.api("POST", "/api/login/step", { "values": vals }, function(r2) {
                    nav.applyStepResponse(r2, "", "")
                })
                return
            }
        }
        nav.busy = false; nav.busyText = ""
        nav.clearStep()
        nav.hasLoginStep = true
        nav.stepType = r.type ? r.type : ""
        nav.stepInstr = r.instructions ? r.instructions : "Vui lòng hoàn tất bước xác thực bên dưới."
        nav.stepWaitData = r.wait_data ? r.wait_data : ""
        nav.stepCanCancel = !!r.can_cancel
        if (fields.length > 0) {
            var f0 = fields[0]
            nav.stepFieldId = f0.id ? f0.id : "code"
            nav.stepFieldLabel = f0.name ? f0.name : "Mã xác thực"
            nav.stepFieldSecret = (f0.type === "password")
            if (f0.options) {
                if (f0.options.length > 0) nav.opt0 = f0.options[0]
                if (f0.options.length > 1) nav.opt1 = f0.options[1]
                if (f0.options.length > 2) nav.opt2 = f0.options[2]
                if (f0.options.length > 3) nav.opt3 = f0.options[3]
            }
        }
    }

    function startPasswordLogin() {
        var u = fbUser.text ? fbUser.text.replace(/^\s+|\s+$/g, "") : ""
        var p = fbPass.text ? fbPass.text : ""
        if (u.length === 0 || p.length === 0) {
            nav.errorMsg = "Vui lòng nhập đầy đủ email/số điện thoại và mật khẩu."
            return
        }
        nav.errorMsg = ""; nav.busy = true; nav.busyText = "Đang khởi tạo phiên đăng nhập an toàn..."
        nav.api("POST", "/api/login/start", { "flow": nav.loginFlow }, function(r) {
            nav.applyStepResponse(r, u, p)
        })
    }

    function submitStepValue(val) {
        var v = val ? val.replace(/^\s+|\s+$/g, "") : ""
        if (v.length === 0) { nav.errorMsg = "Vui lòng nhập thông tin xác thực."; return }
        nav.errorMsg = ""; nav.busy = true; nav.busyText = "Đang gửi mã xác thực..."
        var payload = {}
        payload[nav.stepFieldId] = v
        nav.api("POST", "/api/login/step", { "values": payload }, function(r) { nav.applyStepResponse(r, "", "") })
    }

    function checkWaitStep() {
        nav.errorMsg = ""; nav.busy = true; nav.busyText = "Đang kiểm tra trạng thái phê duyệt..."
        nav.api("POST", "/api/login/wait", {}, function(r) { nav.applyStepResponse(r, "", "") })
    }

    function cancelCurrentStep() {
        nav.errorMsg = ""; nav.busy = true; nav.busyText = "Đang quay lại bước trước..."
        nav.api("POST", "/api/login/cancel", {}, function(r) { nav.applyStepResponse(r, "", "") })
    }

    function resetLoginFlow() {
        nav.clearStep(); nav.errorMsg = ""
        nav.api("POST", "/api/login/reset", {}, null)
    }

    function submitCookiePaste() {
        var raw = cookieField.text ? cookieField.text.replace(/^\s+|\s+$/g, "") : ""
        if (raw.length === 0) { nav.errorMsg = "Vui lòng dán chuỗi cookie (có c_user và xs)."; return }
        nav.errorMsg = ""; nav.busy = true; nav.busyText = "Đang kiểm tra và lưu cookie..."
        nav.api("POST", "/api/login/cookie", { "raw": raw }, function(r) {
            nav.busy = false; nav.busyText = ""
            if (r && r.ok) {
                cookieField.text = ""
                nav.showToast("Đã lưu cookie thành công!")
                nav.tab = "feed"; nav.refreshStatus()
            } else {
                nav.errorMsg = (r && r.error) ? r.error : "Không lưu được cookie."
            }
        })
    }

    function importCookieFile() {
        nav.errorMsg = ""; nav.busy = true; nav.busyText = "Đang đọc Documents/facebookx1/cookie.txt..."
        nav.api("POST", "/api/login/cookie_file", { "delete_after": true }, function(r) {
            nav.busy = false; nav.busyText = ""
            if (r && r.ok) {
                nav.showToast(r.file_removed ? "Đã nhập cookie và tự xoá file cookie.txt!" : "Đã nhập cookie thành công!")
                nav.tab = "feed"; nav.refreshStatus()
            } else {
                nav.errorMsg = (r && r.error) ? r.error : "Không đọc được file cookie.txt."
                nav.refreshStatus()
            }
        })
    }

    // ---- Batch-boundary lookahead prefetch (10 posts/batch) + manual retry helpers ----
    function readFirstVisibleRow(handler) {
        if (!handler) return -1
        try {
            var fvi = handler.firstVisibleItem
            if (fvi && typeof fvi.length === "number" && fvi.length > 0) {
                var idx = fvi[0]
                if (typeof idx === "number" && idx >= 0) {
                    nav.hasNativeFirstVisible = true
                    return idx
                }
            }
        } catch (efvi) {}
        return -1
    }

    function resetStreamPrefetch(stream) {
        if (stream === "feed") {
            nav.feedNextTriggerIdx = -1
            nav.feedUserScrolled = false
            nav.feedScrolling = false
            nav.feedMaxSeenIdx = -1
            nav.feedMoreAfter = 0
        } else if (stream === "videos") {
            nav.videosNextTriggerIdx = -1
            nav.videosUserScrolled = false
            nav.videosScrolling = false
            nav.videosMaxSeenIdx = -1
            nav.videosMoreAfter = 0
        } else if (stream === "groups") {
            nav.groupsNextTriggerIdx = -1
            nav.groupsUserScrolled = false
            nav.groupsScrolling = false
            nav.groupsMaxSeenIdx = -1
            nav.groupsMoreAfter = 0
        } else if (stream === "search") {
            nav.searchNextTriggerIdx = -1
            nav.searchUserScrolled = false
            nav.searchScrolling = false
            nav.searchMaxSeenIdx = -1
            nav.searchMoreAfter = 0
        }
    }

    function armBatchPrefetch(stream, isMore, prevCount, newCount, hasMore, addedCount, respBatchStart, now) {
        var nextTrig = -1
        var cooldown = 0
        if (hasMore && newCount > 0) {
            if (!isMore) {
                // Arm at post #1 (index 0): triggers the moment user begins scrolling the initial batch
                nextTrig = 0
                cooldown = 0
            } else if (addedCount > 0) {
                // Arm at the first post of the newly loaded batch (e.g., index 10 = post #11, index 20 = post #21)
                if (typeof respBatchStart === "number" && respBatchStart > 0 && respBatchStart < newCount) {
                    nextTrig = respBatchStart
                } else {
                    nextTrig = prevCount
                }
                cooldown = 400
            } else {
                // Backend yielded 0 new items while cursor remained: wait until end of current batch + cooldown
                nextTrig = (newCount > 1) ? (newCount - 1) : 0
                cooldown = 8000
            }
        }
        if (stream === "feed") {
            if (isMore && addedCount > 0 && newCount > 3 && nextTrig > newCount - 3) {
                nextTrig = newCount - 3
            }
            nav.feedNextTriggerIdx = nextTrig
            nav.feedBatchLoadedAt = now
            nav.feedMoreAfter = cooldown > 0 ? (now + (addedCount > 0 ? 300 : cooldown)) : 0
            if (!isMore) {
                nav.feedUserScrolled = false
                nav.feedScrolling = false
                nav.feedMaxSeenIdx = -1
                nav.feedInitAt = now
            }
        } else if (stream === "videos") {
            nav.videosNextTriggerIdx = nextTrig
            nav.videosBatchLoadedAt = now
            nav.videosMoreAfter = cooldown > 0 ? (now + cooldown) : 0
            if (!isMore) {
                nav.videosUserScrolled = false
                nav.videosScrolling = false
                nav.videosMaxSeenIdx = -1
                nav.videosInitAt = now
            }
        } else if (stream === "groups") {
            nav.groupsNextTriggerIdx = nextTrig
            nav.groupsBatchLoadedAt = now
            nav.groupsMoreAfter = cooldown > 0 ? (now + cooldown) : 0
            if (!isMore) {
                nav.groupsUserScrolled = false
                nav.groupsScrolling = false
                nav.groupsMaxSeenIdx = -1
                nav.groupsInitAt = now
            }
        } else if (stream === "search") {
            nav.searchNextTriggerIdx = nextTrig
            nav.searchBatchLoadedAt = now
            nav.searchMoreAfter = cooldown > 0 ? (now + cooldown) : 0
            if (!isMore) {
                nav.searchUserScrolled = false
                nav.searchScrolling = false
                nav.searchMaxSeenIdx = -1
                nav.searchInitAt = now
            }
        }
        return nextTrig
    }

    function checkBatchPrefetch(stream, curIdx) {
        var now = (new Date()).getTime()
        if (stream === "feed") {
            if (nav.tab !== "feed" || !nav.feedUserScrolled || nav.feedLoading || !nav.feedHasMore || nav.feedCount <= 0) return
            if (nav.feedNextTriggerIdx < 0 || now < nav.feedMoreAfter) return
            if (curIdx >= nav.feedNextTriggerIdx) nav.loadFeed(false, true, true)
        } else if (stream === "videos") {
            if (nav.tab !== "videos" || !nav.videosUserScrolled || nav.videosLoading || !nav.videosHasMore || nav.videosCount <= 0) return
            if (nav.videosNextTriggerIdx < 0 || now < nav.videosMoreAfter) return
            if (curIdx >= nav.videosNextTriggerIdx) nav.loadVideos(false, true, true)
        } else if (stream === "groups") {
            if (nav.tab !== "groups" || nav.groupSubTab !== "posts" || !nav.groupsUserScrolled || nav.groupsLoading || !nav.groupsHasMore || nav.groupPostCount <= 0) return
            if (nav.groupsNextTriggerIdx < 0 || now < nav.groupsMoreAfter) return
            if (curIdx >= nav.groupsNextTriggerIdx) nav.loadGroups(false, true, true)
        } else if (stream === "search") {
            if (nav.tab !== "search" || nav.searchSubTab !== "posts" || !nav.searchUserScrolled || nav.searchLoading || !nav.searchHasMore || nav.searchPostCount <= 0) return
            if (nav.searchNextTriggerIdx < 0 || now < nav.searchMoreAfter) return
            if (curIdx >= nav.searchNextTriggerIdx) nav.runSearch(true, true)
        }
    }

    function onListScrolling(stream, isScrolling, handler) {
        var now = (new Date()).getTime()
        var active = !!isScrolling
        var initAt = 0
        if (stream === "feed") {
            nav.feedScrolling = active
            initAt = nav.feedInitAt
            if (active && now - initAt >= 150) nav.feedUserScrolled = true
        } else if (stream === "videos") {
            nav.videosScrolling = active
            initAt = nav.videosInitAt
            if (active && now - initAt >= 150) nav.videosUserScrolled = true
            if (active) {
                nav.cancelReelAutoTimer()
                if (nav.reelOverlayOpen && now - nav.reelLastSwipeMs >= 350) {
                    nav.reelAutoSuppressKey = ""
                    nav.stopReelInline(false)
                }
            }
        } else if (stream === "groups") {
            nav.groupsScrolling = active
            initAt = nav.groupsInitAt
            if (active && now - initAt >= 150) nav.groupsUserScrolled = true
        } else if (stream === "search") {
            nav.searchScrolling = active
            initAt = nav.searchInitAt
            if (active && now - initAt >= 150) nav.searchUserScrolled = true
        }
        nav.onListScrollTick(stream, handler)
        if (stream === "videos" && !active) {
            nav.scheduleReelAutoPlay()
        }
    }

    function onListLeftTop(stream, handler) {
        var now = (new Date()).getTime()
        if (stream === "feed" && now - nav.feedInitAt >= 150) nav.feedUserScrolled = true
        else if (stream === "videos" && now - nav.videosInitAt >= 150) nav.videosUserScrolled = true
        else if (stream === "groups" && now - nav.groupsInitAt >= 150) nav.groupsUserScrolled = true
        else if (stream === "search" && now - nav.searchInitAt >= 150) nav.searchUserScrolled = true
        nav.onListScrollTick(stream, handler)
    }

    function sendFeedPrefetchHint(idx) {
        if (idx < 0 || !nav.loggedIn) return
        var now = (new Date()).getTime()
        if (idx === nav.feedHintLastIdx && now - nav.feedHintLastAt < 3000) return
        if (now - nav.feedHintLastAt < 550) return
        nav.feedHintLastIdx = idx
        nav.feedHintLastAt = now
        var x = new XMLHttpRequest()
        x.open("POST", nav.base + "/api/prefetch/hint", true)
        var tok = nav.getToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.setRequestHeader("Content-Type", "application/json")
        x.send(JSON.stringify({"stream": "feed", "index": idx}))
    }

    function onListScrollTick(stream, handler) {
        var now = (new Date()).getTime()
        var fvi = nav.readFirstVisibleRow(handler)
        var probeIdx = -1
        if (stream === "feed") {
            if (nav.feedScrolling && now - nav.feedInitAt >= 150) nav.feedUserScrolled = true
            if (!nav.feedUserScrolled) return
            if (fvi >= 0) {
                if (fvi > nav.feedMaxSeenIdx) nav.feedMaxSeenIdx = fvi
                probeIdx = fvi
            } else {
                probeIdx = (nav.feedMaxSeenIdx >= 0) ? nav.feedMaxSeenIdx : 0
            }
        } else if (stream === "videos") {
            var reelIdxChanged = false
            if (fvi >= 0) {
                var clampedIdx = (nav.videosCount > 0 && fvi >= nav.videosCount) ? (nav.videosCount - 1) : fvi
                if (clampedIdx >= 0 && clampedIdx !== nav.videosCurIdx) {
                    nav.videosCurIdx = clampedIdx
                    nav.reelAutoSuppressKey = ""
                    reelIdxChanged = true
                }
            }
            if (reelIdxChanged) {
                nav.videosUserScrolled = true
                if (nav.reelOverlayOpen && now - nav.reelLastSwipeMs >= 350) {
                    nav.stopReelInline(false)
                }
                nav.syncReelHudMeta()
                if (!nav.videosScrolling) {
                    nav.scheduleReelAutoPlay()
                }
            }
            if (nav.videosScrolling && now - nav.videosInitAt >= 150) nav.videosUserScrolled = true
            if (!nav.videosUserScrolled) return
            if (fvi >= 0) {
                if (fvi > nav.videosMaxSeenIdx) nav.videosMaxSeenIdx = fvi
                probeIdx = fvi
            } else {
                probeIdx = (nav.videosMaxSeenIdx >= 0) ? nav.videosMaxSeenIdx : 0
            }
        } else if (stream === "groups") {
            if (nav.groupsScrolling && now - nav.groupsInitAt >= 150) nav.groupsUserScrolled = true
            if (!nav.groupsUserScrolled) return
            if (fvi >= 0) {
                if (fvi > nav.groupsMaxSeenIdx) nav.groupsMaxSeenIdx = fvi
                probeIdx = fvi
            } else {
                probeIdx = (nav.groupsMaxSeenIdx >= 0) ? nav.groupsMaxSeenIdx : 0
            }
        } else if (stream === "search") {
            if (nav.searchScrolling && now - nav.searchInitAt >= 150) nav.searchUserScrolled = true
            if (!nav.searchUserScrolled) return
            if (fvi >= 0) {
                if (fvi > nav.searchMaxSeenIdx) nav.searchMaxSeenIdx = fvi
                probeIdx = fvi
            } else {
                probeIdx = (nav.searchMaxSeenIdx >= 0) ? nav.searchMaxSeenIdx : 0
            }
        }
        if (probeIdx >= 0) nav.checkBatchPrefetch(stream, probeIdx)
        if (stream === "feed" && probeIdx >= 0) nav.sendFeedPrefetchHint(probeIdx)
    }

    function pollActiveScroll() {
        if (nav.tab === "feed" && nav.feedScrolling) nav.onListScrollTick("feed", feedScroll)
        else if (nav.tab === "videos" && nav.videosScrolling) nav.onListScrollTick("videos", videoScroll)
        else if (nav.tab === "groups" && nav.groupSubTab === "posts" && nav.groupsScrolling) nav.onListScrollTick("groups", groupPostScroll)
        else if (nav.tab === "search" && nav.searchSubTab === "posts" && nav.searchScrolling) nav.onListScrollTick("search", searchPostScroll)
    }

    function onStreamRowBound(stream, idx) {
        if (idx < 0 || nav.hasNativeFirstVisible) return
        var now = (new Date()).getTime()
        if (stream === "feed") {
            if (!nav.feedUserScrolled || now - nav.feedBatchLoadedAt < 350) return
            if (idx > nav.feedMaxSeenIdx) nav.feedMaxSeenIdx = idx
            nav.checkBatchPrefetch("feed", idx)
            nav.sendFeedPrefetchHint(idx)
        } else if (stream === "videos") {
            if (!nav.videosUserScrolled || now - nav.videosBatchLoadedAt < 350) return
            if (idx > nav.videosMaxSeenIdx) nav.videosMaxSeenIdx = idx
            nav.checkBatchPrefetch("videos", idx)
        } else if (stream === "groups") {
            if (!nav.groupsUserScrolled || now - nav.groupsBatchLoadedAt < 350) return
            if (idx > nav.groupsMaxSeenIdx) nav.groupsMaxSeenIdx = idx
            nav.checkBatchPrefetch("groups", idx)
        } else if (stream === "search") {
            if (!nav.searchUserScrolled || now - nav.searchBatchLoadedAt < 350) return
            if (idx > nav.searchMaxSeenIdx) nav.searchMaxSeenIdx = idx
            nav.checkBatchPrefetch("search", idx)
        }
    }

    function maybeAutoLoad(stream) {
        var now = (new Date()).getTime()
        if (stream === "feed") {
            if (nav.tab !== "feed" || nav.feedLoading || !nav.feedHasMore || nav.feedCount <= 0 || now - nav.feedInitAt < 500 || now < nav.feedMoreAfter) return
            nav.loadFeed(false, true, false)
        } else if (stream === "videos") {
            if (nav.tab !== "videos" || nav.videosLoading || !nav.videosHasMore || nav.videosCount <= 0 || now - nav.videosInitAt < 500 || now < nav.videosMoreAfter) return
            nav.loadVideos(false, true, false)
        } else if (stream === "groups") {
            if (nav.tab !== "groups" || nav.groupSubTab !== "posts" || nav.groupsLoading || !nav.groupsHasMore || nav.groupPostCount <= 0 || now - nav.groupsInitAt < 500 || now < nav.groupsMoreAfter) return
            nav.loadGroups(false, true, false)
        } else if (stream === "notifs") {
            if (nav.tab !== "notifs" || nav.notifsLoading || !nav.notifsHasMore || nav.notifCount <= 0 || now < nav.notifsMoreAfter) return
            nav.loadNotifs(false, true)
        } else if (stream === "search") {
            if (nav.tab !== "search" || nav.searchLoading || !nav.searchHasMore || now < nav.searchMoreAfter) return
            nav.runSearch(true, false)
        }
    }

    function triggerManualMore(stream) {
        if (stream === "feed") {
            nav.feedMoreAfter = 0
            nav.loadFeed(false, true, false)
        } else if (stream === "videos") {
            nav.videosMoreAfter = 0
            nav.loadVideos(false, true, false)
        } else if (stream === "groups") {
            nav.groupsMoreAfter = 0
            nav.loadGroups(false, true, false)
        } else if (stream === "notifs") {
            nav.notifsMoreAfter = 0
            nav.loadNotifs(false, true)
        } else if (stream === "search") {
            nav.searchMoreAfter = 0
            nav.runSearch(true, false)
        }
    }

    function markMoreLoading(model, label) {
        var n = model.size()
        if (n > 0) {
            var last = model.value(n - 1)
            if (last && last.isMore) {
                model.replace(n - 1, nav.makeMoreRow(label, true))
            }
        }
    }

    function resetMoreRow(model, label) {
        var n = model.size()
        if (n > 0) {
            var last = model.value(n - 1)
            if (last && last.isMore) {
                model.replace(n - 1, nav.makeMoreRow(label, false))
            }
        }
    }

    function formatBatchHint(isMore, hasMore, addedCount, nextTrig, fallbackMeta, fromCache) {
        if (!hasMore) return fallbackMeta && !isMore ? fallbackMeta : "đã hết bài mới"
        if (!isMore && fromCache) return "đã lưu · vuốt bài 1 để tải +" + nav.batchSize
        if (!isMore || nextTrig === 0) return "vuốt để tải sẵn +" + nav.batchSize
        if (isMore && addedCount <= 0) return "tạm chưa có thêm bài"
        return "tải tiếp từ bài " + (nextTrig + 1)
    }

    function loadFeed(refresh, more, silent, topup) {
        var isTopup = !!topup
        var isMore = !!more || isTopup
        var isSilent = !!silent || isTopup
        var reqBatch = nav.batchSize
        if (isTopup) {
            reqBatch = nav.batchSize - nav.feedCount
            if (reqBatch <= 0 || nav.feedLoading) return
        } else if (isMore) {
            if (nav.feedLoading) return
        } else {
            // Allow manual refresh or filter change to supersede an in-flight background prefetch or topup
            if (nav.feedLoading && !nav.feedLoadingMore) return
            nav.feedReqGen = nav.feedReqGen + 1
            nav.feedMediaSeq = 0
            nav.feedMediaPending = 0
            nav.feedMediaPolling = false
            nav.feedMediaErrs = 0
            nav.feedToppingUp = false
            nav.feedTopupTries = 0
            nav.resetStreamPrefetch("feed")
        }
        var myGen = nav.feedReqGen
        var prevCount = nav.feedCount
        nav.feedLoading = true
        nav.feedLoadingMore = isMore
        nav.feedToppingUp = isTopup
        nav.feedError = ""
        var fq = "filter=" + encodeURIComponent(nav.feedFilter) + "&batch=" + reqBatch
        var path = "/api/feed?fast=1&" + fq + ((!nav.feedLoaded && !refresh) ? "&init=1" : "")
        if (isTopup) {
            path = "/api/feed?more=1&topup=1&delta_only=1&" + fq
            nav.markMoreLoading(feedModel, "Đang tải thêm bài mới...")
        } else if (isMore) {
            path = "/api/feed?more=1&delta_only=1&" + fq
            nav.markMoreLoading(feedModel, "Đang tải thêm bài...")
        } else if (refresh) {
            path = "/api/feed?refresh=1&fast=1&" + fq
        }
        nav.api("GET", path, null, function(r, st) {
            if (myGen !== nav.feedReqGen) return
            nav.feedLoading = false
            nav.feedLoadingMore = false
            nav.feedToppingUp = false
            nav.feedLoaded = true
            var now = (new Date()).getTime()
            if (r && r.caps) nav.applyCaps(r.caps)
            if (!r) {
                nav.feedMoreAfter = now + 10000
                nav.feedError = "Không nhận được phản hồi từ lõi FacebookX" + (st ? (" (HTTP " + st + ")") : "") + "."
                if (isMore) {
                    nav.feedMeta = isTopup ? "vuốt để thử bù thêm" : "lỗi tải thêm"
                    nav.resetMoreRow(feedModel, "Chạm để thử tải thêm")
                    if (!isSilent) nav.showToast(nav.feedError)
                }
                return
            }
            if (!r.ok) {
                nav.feedMoreAfter = now + 10000
                nav.feedError = r.error ? r.error : "Không tải được Bảng tin."
                if (isMore) {
                    nav.feedMeta = isTopup ? "vuốt để thử bù thêm" : "lỗi tải thêm"
                    nav.resetMoreRow(feedModel, "Chạm để thử tải thêm")
                    if (!isSilent) nav.showToast(nav.feedError)
                }
                return
            }
            if (r.display_name) nav.displayName = r.display_name
            if (r.self_avatar_local && r.self_avatar_local.length > 0) {
                nav.selfAvatarUri = nav.toFileUri(r.self_avatar_local)
            }
            nav.feedHasMore = !!r.has_more
            if (isMore && r.delta_mode) {
                nav.feedCount = nav.appendPostDelta(feedModel, r.delta, nav.feedHasMore, "Chạm để tải thêm bài")
            } else {
                nav.feedCount = nav.fillPostModel(feedModel, r.items, nav.feedHasMore, "Chạm để tải thêm bài", isMore)
            }
            if (!isMore) {
                nav.feedMediaSeq = 0
                if (nav.feedCount > 0) nav.sendFeedPrefetchHint(0)
            }
            nav.feedMediaPending = (typeof r.media_pending === "number" && r.media_pending > 0) ? r.media_pending : 0
            nav.feedMediaErrs = 0
            var addedCnt = (typeof r.added === "number") ? r.added : (nav.feedCount - prevCount)
            nav.feedFilter = "all"
            if (!isMore && r.needs_topup && nav.feedHasMore && nav.feedCount > 0 && nav.feedCount < nav.batchSize) {
                nav.armBatchPrefetch("feed", false, prevCount, nav.feedCount, nav.feedHasMore, addedCnt, 0, now)
                nav.feedMeta = "đang tải thêm bài..."
                nav.loadFeed(false, true, true, true)
            } else if (isTopup && addedCnt > 0 && nav.feedHasMore && nav.feedCount < 7 && nav.feedTopupTries < 1) {
                nav.feedTopupTries = nav.feedTopupTries + 1
                nav.finishStreamTopup("feed", nav.feedHasMore, addedCnt, prevCount, nav.feedCount, r.batch_start, now)
                nav.feedMeta = "đang tải thêm bài..."
                nav.loadFeed(false, true, true, true)
            } else if (isTopup) {
                var topTrig = nav.finishStreamTopup("feed", nav.feedHasMore, addedCnt, prevCount, nav.feedCount, r.batch_start, now)
                nav.feedMeta = nav.formatBatchHint(addedCnt <= 0, nav.feedHasMore, addedCnt, topTrig, r.meta ? r.meta : "", false)
            } else {
                var nextTrig = nav.armBatchPrefetch("feed", isMore, prevCount, nav.feedCount, nav.feedHasMore, addedCnt, r.batch_start, now)
                nav.feedMeta = nav.formatBatchHint(isMore, nav.feedHasMore, addedCnt, nextTrig, r.meta ? r.meta : "", !!r.from_cache)
            }
            if (isMore && r.note && !isSilent) nav.showToast(r.note)
            if (!isMore) nav.scheduleReelsBoot()
        })
    }

    function loadVideos(refresh, more, silent, topup) {
        var isTopup = !!topup
        var isMore = !!more || isTopup
        var isSilent = !!silent || isTopup
        var rBatch = nav.reelsBatchSize
        var reqBatch = rBatch
        if (isTopup) {
            reqBatch = rBatch - nav.videosCount
            if (reqBatch <= 0 || nav.videosLoading) return
        } else if (isMore) {
            if (nav.videosLoading) return
        } else {
            if (nav.videosLoading && !nav.videosLoadingMore) return
            nav.videosReqGen = nav.videosReqGen + 1
            nav.videosMediaSeq = 0
            nav.videosMediaPending = 0
            nav.videosMediaPolling = false
            nav.videosMediaErrs = 0
            nav.videosToppingUp = false
            nav.videosTopupTries = 0
            nav.videosCurIdx = 0
            nav.resetStreamPrefetch("videos")
        }
        var myGen = nav.videosReqGen
        var prevCount = nav.videosCount
        nav.videosLoading = true
        nav.videosLoadingMore = isMore
        nav.videosToppingUp = isTopup
        nav.videosError = ""
        var path = "/api/videos?fast=1&batch=" + reqBatch
        var moreIdleLabel = "Chạm để tải thêm " + rBatch + " Reels"
        if (isTopup) {
            path = "/api/videos?more=1&topup=1&delta_only=1&batch=" + reqBatch
            nav.markMoreLoading(videoModel, "Đang nạp bù đủ " + rBatch + " Reels...")
        } else if (isMore) {
            path = "/api/videos?more=1&delta_only=1&batch=" + reqBatch
            nav.markMoreLoading(videoModel, "Đang tải sẵn thêm " + rBatch + " Reels...")
        } else if (refresh) {
            path = "/api/videos?refresh=1&fast=1&batch=" + reqBatch
        }
        nav.api("GET", path, null, function(r, st) {
            if (myGen !== nav.videosReqGen) return
            nav.videosLoading = false
            nav.videosLoadingMore = false
            nav.videosToppingUp = false
            nav.videosLoaded = true
            var now = (new Date()).getTime()
            if (!r) {
                nav.videosMoreAfter = now + 10000
                nav.videosError = "Không nhận được phản hồi từ lõi FacebookX" + (st ? (" (HTTP " + st + ")") : "") + "."
                if (isMore) {
                    nav.resetMoreRow(videoModel, "Chạm để thử tải thêm Reels")
                    if (!isSilent) nav.showToast(nav.videosError)
                }
                return
            }
            if (!r.ok) {
                nav.videosMoreAfter = now + 10000
                nav.videosError = r.error ? r.error : "Không tải được mục Reels."
                if (isMore) {
                    nav.resetMoreRow(videoModel, "Chạm để thử tải thêm Reels")
                    if (!isSilent) nav.showToast(nav.videosError)
                }
                return
            }
            nav.videosHasMore = !!r.has_more
            if (isMore && r.delta_mode) {
                nav.videosCount = nav.appendPostDelta(videoModel, r.delta, nav.videosHasMore, moreIdleLabel)
            } else {
                nav.stopReelInline(false)
                nav.reelAutoSuppressKey = ""
                nav.videosCount = nav.fillPostModel(videoModel, r.items, nav.videosHasMore, moreIdleLabel, isMore)
                nav.videosCurIdx = 0
            }
            if (!isMore) nav.videosMediaSeq = 0
            nav.videosMediaPending = (typeof r.media_pending === "number" && r.media_pending > 0) ? r.media_pending : 0
            nav.videosMediaErrs = 0
            var addedCnt = (typeof r.added === "number") ? r.added : (nav.videosCount - prevCount)
            if (!isMore && r.needs_topup && nav.videosHasMore && nav.videosCount > 0 && nav.videosCount < rBatch && nav.videosTopupTries < 1) {
                nav.videosTopupTries = nav.videosTopupTries + 1
                nav.armBatchPrefetch("videos", false, prevCount, nav.videosCount, nav.videosHasMore, addedCnt, 0, now)
                nav.videosMeta = "đang bù đủ " + rBatch + " Reels..."
                nav.loadVideos(false, true, true, true)
            } else if (isTopup) {
                var topTrig = nav.finishStreamTopup("videos", nav.videosHasMore, addedCnt, prevCount, nav.videosCount, r.batch_start, now)
                nav.videosMeta = nav.formatReelsHint(addedCnt <= 0, nav.videosHasMore, addedCnt, topTrig, r.meta ? r.meta : "", false)
            } else {
                var nextTrig = nav.armBatchPrefetch("videos", isMore, prevCount, nav.videosCount, nav.videosHasMore, addedCnt, r.batch_start, now)
                nav.videosMeta = nav.formatReelsHint(isMore, nav.videosHasMore, addedCnt, nextTrig, r.meta ? r.meta : "", !!r.from_cache)
            }
            if (r.note && !isSilent) nav.showToast(r.note)
            if (nav.reelOverlayOpen && nav.reelKeepHud) nav.syncReelHudMeta()
            if (!isMore && nav.tab === "videos" && nav.videosCount > 0) {
                nav.scheduleReelAutoPlay()
            }
        })
    }

    function loadGroups(refresh, more, silent, topup) {
        var isTopup = !!topup
        var isMore = !!more || isTopup
        var isSilent = !!silent || isTopup
        var reqBatch = nav.batchSize
        if (isTopup) {
            reqBatch = nav.batchSize - nav.groupPostCount
            if (reqBatch <= 0 || nav.groupsLoading) return
        } else if (isMore) {
            if (nav.groupsLoading) return
        } else {
            if (nav.groupsLoading && !nav.groupsLoadingMore) return
            nav.groupsReqGen = nav.groupsReqGen + 1
            nav.groupsMediaSeq = 0
            nav.groupsMediaPending = 0
            nav.groupsMediaPolling = false
            nav.groupsMediaErrs = 0
            nav.groupsToppingUp = false
            nav.resetStreamPrefetch("groups")
        }
        var myGen = nav.groupsReqGen
        var prevCount = nav.groupPostCount
        nav.groupsLoading = true
        nav.groupsLoadingMore = isMore
        nav.groupsToppingUp = isTopup
        nav.groupsError = ""
        var path = "/api/groups?fast=1&batch=" + reqBatch
        if (isTopup) {
            path = "/api/groups?more=1&topup=1&delta_only=1&batch=" + reqBatch
            nav.markMoreLoading(groupPostModel, "Đang nạp bù đủ " + nav.batchSize + " bài nhóm...")
        } else if (isMore) {
            path = "/api/groups?more=1&delta_only=1&batch=" + reqBatch
            nav.markMoreLoading(groupPostModel, "Đang tải sẵn thêm " + nav.batchSize + " bài nhóm...")
        } else if (refresh) {
            path = "/api/groups?refresh=1&fast=1&batch=" + reqBatch
        }
        nav.api("GET", path, null, function(r, st) {
            if (myGen !== nav.groupsReqGen) return
            nav.groupsLoading = false
            nav.groupsLoadingMore = false
            nav.groupsToppingUp = false
            nav.groupsLoaded = true
            var now = (new Date()).getTime()
            if (!r) {
                nav.groupsMoreAfter = now + 10000
                nav.groupsError = "Không nhận được phản hồi từ lõi FacebookX" + (st ? (" (HTTP " + st + ")") : "") + "."
                if (isMore) {
                    nav.resetMoreRow(groupPostModel, "Chạm để thử tải thêm")
                    if (!isSilent) nav.showToast(nav.groupsError)
                }
                return
            }
            if (!r.ok) {
                nav.groupsMoreAfter = now + 10000
                nav.groupsError = r.error ? r.error : "Không tải được mục Nhóm."
                if (isMore) {
                    nav.resetMoreRow(groupPostModel, "Chạm để thử tải thêm")
                    if (!isSilent) nav.showToast(nav.groupsError)
                }
                return
            }
            nav.groupsHasMore = !!r.has_more
            if (isMore && r.delta_mode) {
                nav.groupPostCount = nav.appendPostDelta(groupPostModel, r.delta, nav.groupsHasMore, "Chạm để tải thêm bài nhóm")
            } else {
                nav.groupPostCount = nav.fillPostModel(groupPostModel, r.posts, nav.groupsHasMore, "Chạm để tải thêm bài nhóm", isMore)
            }
            if (!isMore) nav.groupsMediaSeq = 0
            nav.groupsMediaPending = (typeof r.media_pending === "number" && r.media_pending > 0) ? r.media_pending : 0
            nav.groupsMediaErrs = 0
            var addedCnt = (typeof r.added === "number") ? r.added : (nav.groupPostCount - prevCount)
            var nextTrig = -1
            var didStartTopup = false
            if (!isMore && r.needs_topup && nav.groupsHasMore && nav.groupPostCount > 0 && nav.groupPostCount < nav.batchSize) {
                nextTrig = nav.armBatchPrefetch("groups", false, prevCount, nav.groupPostCount, nav.groupsHasMore, addedCnt, 0, now)
                didStartTopup = true
            } else if (isTopup) {
                nextTrig = nav.finishStreamTopup("groups", nav.groupsHasMore, addedCnt, prevCount, nav.groupPostCount, r.batch_start, now)
            } else {
                nextTrig = nav.armBatchPrefetch("groups", isMore, prevCount, nav.groupPostCount, nav.groupsHasMore, addedCnt, r.batch_start, now)
            }
            if (!isMore) {
                groupListModel.clear()
                var gs = r.groups ? r.groups : []
                for (var i = 0; i < gs.length; i++) {
                    var g = gs[i]
                    var nm = g.name ? g.name : "Nhóm Facebook"
                    var sub = g.subtitle ? g.subtitle : ""
                    var imgL = g.image_local ? ("" + g.image_local) : ""
                    groupListModel.append({
                        "name": nm,
                        "initial": nav.pickInitial(nm),
                        "avatarFallback": nav.pickAvatarFallback(nm),
                        "hasAvatar": imgL.length > 0,
                        "avatarUri": imgL.length > 0 ? nav.toFileUri(imgL) : "",
                        "subtitle": sub,
                        "hasSub": sub.length > 0,
                        "url": g.url ? g.url : ""
                    })
                }
                nav.groupCount = gs.length
                if (nav.groupPostCount === 0 && nav.groupCount > 0) {
                    nav.groupSubTab = "list"
                }
            }
            if (didStartTopup) {
                nav.groupsMeta = "đang bù đủ " + nav.batchSize + " bài nhóm..."
                nav.loadGroups(false, true, true, true)
            } else if (isTopup) {
                nav.groupsMeta = nav.formatBatchHint(addedCnt <= 0, nav.groupsHasMore, addedCnt, nextTrig, r.meta ? r.meta : "", false)
            } else {
                nav.groupsMeta = nav.formatBatchHint(isMore, nav.groupsHasMore, addedCnt, nextTrig, r.meta ? r.meta : "", !!r.from_cache)
            }
            if (isMore && r.note && !isSilent) nav.showToast(r.note)
        })
    }

    function makeNotifRow(it) {
        var isUnread = !!it.unread
        var tStr = (it.time_label && it.time_label.length > 0) ? it.time_label : nav.fmtUnix(it.time_unix)
        var u = it.url ? it.url : ""
        var tx = it.text ? it.text : "(Thông báo Facebook)"
        var imgL = it.image_local ? ("" + it.image_local) : ""
        return {
            "rowIdx": -1,
            "isMore": false,
            "moreLoading": false,
            "moreLabel": "",
            "initial": nav.pickInitial(tx),
            "avatarFallback": nav.pickAvatarFallback(tx),
            "hasAvatar": imgL.length > 0,
            "avatarUrl": it.image_url ? ("" + it.image_url) : "",
            "avatarUri": imgL.length > 0 ? nav.toFileUri(imgL) : "",
            "text": tx,
            "timeUnix": it.time_unix ? it.time_unix : 0,
            "timeStr": tStr,
            "hasTime": tStr.length > 0,
            "unread": isUnread,
            "url": u,
            "rawUrl": it.raw_url ? ("" + it.raw_url) : u,
            "postId": it.post_id ? ("" + it.post_id) : "",
            "groupUrl": it.group_url ? ("" + it.group_url) : "",
            "kind": it.kind ? ("" + it.kind) : "",
            "canOpen": u.length > 0
        }
    }

    function preloadNotifsSnapshot() {
        if (nav.notifsLoaded || nav.notifsLoading) return
        nav.api("GET", "/api/notifs?cache_only=1", null, function(r) {
            if (!r || !r.ok || nav.notifsLoaded || nav.notifsLoading) return
            var items = r.items ? r.items : []
            if (items.length === 0) return
            var unread = 0
            notifModel.clear()
            for (var i = 0; i < items.length; i++) {
                if (items[i] && items[i].unread) unread = unread + 1
                notifModel.append(nav.makeNotifRow(items[i]))
            }
            nav.notifsHasMore = !!r.has_more
            if (nav.notifsHasMore) {
                notifModel.append(nav.makeMoreRow("Chạm để tải thêm thông báo", false))
            }
            nav.notifCount = items.length
            nav.notifUnread = unread
            nav.notifsLoaded = true
            nav.notifsNeedsSilentRefresh = true
            nav.notifsMeta = items.length + " mục đã lưu"
            nav.startNotifAvatarPoll(r.media_seq, r.media_pending)
        })
    }

    function isPostLikeUrl(rawUrl) {
        if (!rawUrl || rawUrl.length === 0) return false
        var lo = ("" + rawUrl).toLowerCase()
        if (lo.indexOf("/posts/") >= 0) return true
        if (lo.indexOf("/permalink/") >= 0) return true
        if (lo.indexOf("multi_permalinks=") >= 0) return true
        if (lo.indexOf("permalink.php") >= 0) return true
        if (lo.indexOf("story_fbid=") >= 0) return true
        if (lo.indexOf("/videos/") >= 0) return true
        if (lo.indexOf("/reel/") >= 0) return true
        if (lo.indexOf("/watch/") >= 0 || lo.indexOf("/watch?") >= 0) return true
        if (lo.indexOf("/photo/") >= 0 || lo.indexOf("/photo?") >= 0 || lo.indexOf("photo.php") >= 0) return true
        if (lo.indexOf("comment_id=") >= 0) return true
        return false
    }

    function openNotificationItem(it) {
        if (!it || !it.canOpen || !it.url) return
        var u = "" + it.url
        var rawU = (it.rawUrl && it.rawUrl.length > 0) ? ("" + it.rawUrl) : u
        var pid = it.postId ? ("" + it.postId) : ""
        var gUrl = it.groupUrl ? ("" + it.groupUrl) : ""
        var kind = it.kind ? ("" + it.kind) : ""
        var tx = it.text ? ("" + it.text) : "(Thông báo Facebook)"
        var tStr = it.timeStr ? ("" + it.timeStr) : ""
        if (kind === "post" || pid.length > 0 || nav.isPostLikeUrl(u) || nav.isPostLikeUrl(rawU)) {
            var p = nav.createSubPage("PostDetailPage.qml", "bài viết từ thông báo")
            if (!p) return
            if (gUrl.length === 0) gUrl = nav.extractGroupUrlFromPerm(u)
            p.base = nav.base
            p.postId = pid
            p.permalink = u
            p.initial = it.initial ? ("" + it.initial) : nav.pickInitial(tx)
            p.avatarFallback = it.avatarFallback ? ("" + it.avatarFallback) : nav.pickAvatarFallback(tx)
            p.hasAvatar = !!it.hasAvatar
            p.avatarUri = it.avatarUri ? ("" + it.avatarUri) : ""
            p.authorName = "Thông báo"
            p.authorLine = "Thông báo"
            p.groupUrl = gUrl
            p.groupName = gUrl.length > 0 ? "Nhóm Facebook" : ""
            p.hasGroupHeader = gUrl.length > 0
            p.headerTitle = "Đang mở đúng bài viết..."
            p.headerSub = tStr
            p.metaLine = tStr
            p.fullText = tx
            p.commentsArrJson = "[]"
            p.notifTimeUnix = it.timeUnix ? it.timeUnix : 0
            p.notifActorAvatarUrl = it.avatarUrl ? ("" + it.avatarUrl) : ""
            p.navPane = nav
            p.hostReady = true
            p.rebuildList()
            nav.pageDepth = nav.pageDepth + 1
            nav.push(p)
            p.loadFromNotification(u, pid, rawU, tx, false)
            return
        }
        if (kind === "profile") {
            nav.openAuthorProfile({
                "authorUrl": u,
                "authorName": "Trang cá nhân",
                "avatarUrl": it.avatarUrl ? ("" + it.avatarUrl) : "",
                "hasAvatar": !!it.hasAvatar,
                "avatarUri": it.avatarUri ? ("" + it.avatarUri) : "",
                "avatarFallback": it.avatarFallback ? ("" + it.avatarFallback) : nav.pickAvatarFallback(tx),
                "initial": it.initial ? ("" + it.initial) : nav.pickInitial(tx)
            })
            return
        }
        nav.openEntityPage("Thông báo", tStr, u)
    }

    function startNotifAvatarPoll(seq, pending) {
        var s = (typeof seq === "number") ? seq : 0
        var p = (typeof pending === "number" && pending > 0) ? pending : 0
        if (s < nav.notifAvatarSeq) nav.notifAvatarSeq = 0
        if (s > nav.notifAvatarSeq && p === 0) p = 1
        nav.notifAvatarPending = p
        nav.notifAvatarErrors = 0
        if (nav.notifAvatarPending > 0 && !nav.notifAvatarPolling) {
            notifAvatarTimer.start()
        }
    }

    function pollNotifAvatars() {
        if (nav.notifAvatarPolling || !nav.loggedIn) return
        nav.notifAvatarPolling = true
        nav.api("GET", "/api/notifs/avatars?since=" + nav.notifAvatarSeq, null, function(r, st) {
            nav.notifAvatarPolling = false
            if (!r || !r.ok) {
                nav.notifAvatarErrors = nav.notifAvatarErrors + 1
                if (nav.notifAvatarErrors < 4 && nav.notifAvatarPending > 0) {
                    notifAvatarTimer.start()
                }
                return
            }
            nav.notifAvatarErrors = 0
            if (r.updates && r.updates.length > 0) {
                var byUrl = {}
                for (var k = 0; k < r.updates.length; k++) {
                    var u = r.updates[k]
                    if (u && u.image_url && u.image_local) {
                        byUrl["" + u.image_url] = "" + u.image_local
                    }
                }
                var sz = notifModel.size()
                for (var i = 0; i < sz; i++) {
                    var row = notifModel.value(i)
                    if (!row || row.isMore || !row.avatarUrl) continue
                    var lp = byUrl["" + row.avatarUrl]
                    if (lp && lp.length > 0) {
                        var uri = nav.toFileUri(lp)
                        if (!row.hasAvatar || row.avatarUri !== uri) {
                            row.hasAvatar = true
                            row.avatarUri = uri
                            notifModel.replace(i, row)
                        }
                    }
                }
            }
            if (typeof r.seq === "number") {
                if (r.seq < nav.notifAvatarSeq) nav.notifAvatarSeq = 0
                else if (r.seq > nav.notifAvatarSeq) nav.notifAvatarSeq = r.seq
            }
            nav.notifAvatarPending = (typeof r.pending === "number" && r.pending > 0) ? r.pending : 0
            if (nav.notifAvatarPending > 0) {
                notifAvatarTimer.start()
            }
        })
    }

    function loadNotifs(refresh, more, silent) {
        var isRefresh = !!refresh
        var isMore = !!more
        var isSilent = !!silent
        if (nav.notifsLoading) return
        nav.notifsLoading = true
        if (!isSilent) nav.notifsError = ""
        var path = "/api/notifs"
        if (isMore) {
            path = "/api/notifs?more=1"
            nav.markMoreLoading(notifModel, "Đang tải thêm thông báo...")
        } else if (isRefresh) {
            path = "/api/notifs?refresh=1"
            nav.notifAvatarSeq = 0
            nav.notifsAutoTopped = false
            nav.notifsNeedsSilentRefresh = false
            if (isSilent) nav.notifsMeta = "đang cập nhật thông báo mới..."
        }
        nav.api("GET", path, null, function(r, st) {
            nav.notifsLoading = false
            nav.notifsLoaded = true
            var now = (new Date()).getTime()
            if (!r) {
                nav.notifsMoreAfter = now + 6000
                if (!isSilent) {
                    nav.notifsError = "Không nhận được phản hồi từ lõi FacebookX" + (st ? (" (HTTP " + st + ")") : "") + "."
                    if (isMore) {
                        nav.resetMoreRow(notifModel, "Chạm để thử tải thêm")
                        nav.showToast(nav.notifsError)
                    }
                } else {
                    if (isMore) nav.resetMoreRow(notifModel, "Chạm để tải thêm thông báo")
                    nav.notifsMeta = nav.notifCount > 0 ? (nav.notifCount + " mục") : ""
                }
                return
            }
            if (!r.ok) {
                nav.notifsMoreAfter = now + 6000
                if (!isSilent) {
                    nav.notifsError = r.error ? r.error : "Không tải được Thông báo."
                    if (isMore) {
                        nav.resetMoreRow(notifModel, "Chạm để thử tải thêm")
                        nav.showToast(nav.notifsError)
                    }
                } else {
                    if (isMore) nav.resetMoreRow(notifModel, "Chạm để tải thêm thông báo")
                    nav.notifsMeta = nav.notifCount > 0 ? (nav.notifCount + " mục") : ""
                }
                return
            }
            var items = r.items ? r.items : []
            var unread = 0
            for (var uIdx = 0; uIdx < items.length; uIdx++) {
                if (items[uIdx] && items[uIdx].unread) unread = unread + 1
            }
            nav.notifsHasMore = !!r.has_more
            var appended = false
            if (more && notifModel.size() > 0 && items.length > 0) {
                var eSz = notifModel.size()
                var tl = notifModel.value(eSz - 1)
                var hasTl = !!(tl && tl.isMore)
                var eCnt = hasTl ? (eSz - 1) : eSz
                if (eCnt > 0 && items.length >= eCnt) {
                    if (items.length > eCnt) {
                        var stIdx = eCnt
                        if (hasTl) {
                            notifModel.replace(eSz - 1, nav.makeNotifRow(items[stIdx]))
                            stIdx = stIdx + 1
                        }
                        for (var j = stIdx; j < items.length; j++) {
                            notifModel.append(nav.makeNotifRow(items[j]))
                        }
                        if (nav.notifsHasMore) notifModel.append(nav.makeMoreRow("Chạm để tải thêm thông báo", false))
                    } else if (nav.notifsHasMore) {
                        if (hasTl) notifModel.replace(eSz - 1, nav.makeMoreRow("Chạm để tải thêm thông báo", false))
                    } else if (hasTl && typeof notifModel.removeAt === "function") {
                        notifModel.removeAt(eSz - 1)
                    }
                    appended = true
                }
            }
            if (!appended) {
                notifModel.clear()
                for (var i = 0; i < items.length; i++) {
                    notifModel.append(nav.makeNotifRow(items[i]))
                }
                if (nav.notifsHasMore && items.length > 0) {
                    notifModel.append(nav.makeMoreRow("Chạm để tải thêm thông báo", false))
                }
            }
            nav.notifsMoreAfter = now + ((more && (!r.added || r.added <= 0)) ? 7500 : 1500)
            nav.notifCount = items.length
            nav.notifUnread = unread
            if (r.meta) {
                nav.notifsMeta = r.meta
            } else if (isMore && items.length > 0) {
                nav.notifsMeta = items.length + " mục"
            } else if (isSilent) {
                nav.notifsMeta = items.length > 0 ? (items.length + " mục") : ""
            }
            nav.startNotifAvatarPoll(r.media_seq, r.media_pending)
            if (isMore && !isSilent && r.note) nav.showToast(r.note)
            if (!isRefresh && !isMore && !isSilent && r.from_snapshot) {
                nav.loadNotifs(true, false, true)
            }
        })
    }

    function makeSearchEntRow(e) {
        var nm = e.name ? e.name : "(Không tên)"
        var sub = e.subtitle ? e.subtitle : ""
        var kind = (e.kind && e.kind.length > 0) ? e.kind : "Khác"
        var u = e.url ? e.url : ""
        var imgL = e.image_local ? ("" + e.image_local) : ""
        return {
            "rowIdx": -1,
            "isMore": false,
            "moreLoading": false,
            "moreLabel": "",
            "kind": kind,
            "name": nm,
            "initial": nav.pickInitial(nm),
            "avatarFallback": nav.pickAvatarFallback(nm),
            "hasAvatar": imgL.length > 0,
            "avatarUri": imgL.length > 0 ? nav.toFileUri(imgL) : "",
            "subtitle": sub,
            "hasSub": sub.length > 0,
            "url": u,
            "canOpen": !!(e.can_open && u.length > 0)
        }
    }

    function runSearch(more, silent) {
        var isMore = !!more
        var isSilent = !!silent
        var path = ""
        if (isMore) {
            if (nav.searchLoading || !nav.searchHasMore) return
            path = "/api/search?more=1"
            nav.markMoreLoading(searchEntModel, "Đang tải thêm kết quả...")
            nav.markMoreLoading(searchPostModel, "Đang tải sẵn thêm kết quả...")
        } else {
            var q = searchInput.text ? searchInput.text.replace(/^\s+|\s+$/g, "") : ""
            if (q.length === 0) {
                nav.showToast("Anh nhập từ khoá cần tìm trước nhé.")
                return
            }
            if (nav.searchLoading && !nav.searchLoadingMore) return
            nav.searchReqGen = nav.searchReqGen + 1
            nav.resetStreamPrefetch("search")
            nav.searchRan = true
            nav.searchQuery = q
            path = "/api/search?q=" + encodeURIComponent(q)
        }
        var myGen = nav.searchReqGen
        var prevPosts = nav.searchPostCount
        nav.searchLoading = true
        nav.searchLoadingMore = isMore
        nav.searchError = ""
        nav.api("GET", path, null, function(r, st) {
            if (myGen !== nav.searchReqGen) return
            nav.searchLoading = false
            nav.searchLoadingMore = false
            var now = (new Date()).getTime()
            if (!r) {
                nav.searchMoreAfter = now + 8000
                nav.searchError = "Không nhận được phản hồi từ lõi FacebookX" + (st ? (" (HTTP " + st + ")") : "") + "."
                if (isMore) {
                    nav.resetMoreRow(searchEntModel, "Chạm để thử tải thêm")
                    nav.resetMoreRow(searchPostModel, "Chạm để thử tải thêm")
                    if (!isSilent) nav.showToast(nav.searchError)
                }
                return
            }
            if (!r.ok) {
                nav.searchMoreAfter = now + 8000
                nav.searchError = r.error ? r.error : "Tìm kiếm không thành công."
                if (isMore) {
                    nav.resetMoreRow(searchEntModel, "Chạm để thử tải thêm")
                    nav.resetMoreRow(searchPostModel, "Chạm để thử tải thêm")
                    if (!isSilent) nav.showToast(nav.searchError)
                }
                return
            }
            nav.searchHasMore = !!r.has_more
            var ents = r.entities ? r.entities : []
            var entAppended = false
            if (isMore && searchEntModel.size() > 0 && ents.length > 0) {
                var sSz = searchEntModel.size()
                var sTl = searchEntModel.value(sSz - 1)
                var hasSTl = !!(sTl && sTl.isMore)
                var sCnt = hasSTl ? (sSz - 1) : sSz
                if (sCnt > 0 && ents.length >= sCnt) {
                    if (ents.length > sCnt) {
                        var stE = sCnt
                        if (hasSTl) {
                            searchEntModel.replace(sSz - 1, nav.makeSearchEntRow(ents[stE]))
                            stE = stE + 1
                        }
                        for (var je = stE; je < ents.length; je++) {
                            searchEntModel.append(nav.makeSearchEntRow(ents[je]))
                        }
                        if (nav.searchHasMore) searchEntModel.append(nav.makeMoreRow("Chạm để tải thêm kết quả", false))
                    } else if (nav.searchHasMore) {
                        if (hasSTl) searchEntModel.replace(sSz - 1, nav.makeMoreRow("Chạm để tải thêm kết quả", false))
                    } else if (hasSTl && typeof searchEntModel.removeAt === "function") {
                        searchEntModel.removeAt(sSz - 1)
                    }
                    entAppended = true
                }
            }
            if (!entAppended) {
                searchEntModel.clear()
                for (var i = 0; i < ents.length; i++) {
                    searchEntModel.append(nav.makeSearchEntRow(ents[i]))
                }
                if (nav.searchHasMore && ents.length > 0) {
                    searchEntModel.append(nav.makeMoreRow("Chạm để tải thêm kết quả", false))
                }
            }
            nav.searchEntCount = ents.length
            nav.searchPostCount = nav.fillPostModel(searchPostModel, r.posts, nav.searchHasMore, "Chạm để tải thêm kết quả", isMore)
            var addedPosts = nav.searchPostCount - prevPosts
            nav.armBatchPrefetch("search", isMore, prevPosts, nav.searchPostCount, nav.searchHasMore, addedPosts, prevPosts, now)
            if (!isMore) {
                if (nav.searchEntCount === 0 && nav.searchPostCount > 0) nav.searchSubTab = "posts"
                else if (nav.searchEntCount > 0 && nav.searchPostCount === 0) nav.searchSubTab = "entities"
            } else if (r.note && !isSilent) {
                nav.showToast(r.note)
            }
        })
    }

    function runProbe() {
        if (nav.probing) return
        nav.probing = true
        nav.probeError = ""
        nav.showPreview = false
        nav.previewText = ""
        nav.api("POST", "/api/probe", {}, function(r) {
            nav.probing = false
            if (r && r.caps) nav.applyCaps(r.caps)
            if (r && r.ok && r.summary) {
                nav.applyProbeSummary(r.summary)
                nav.showToast("Đã lưu fbx_khao_sat.txt (" + nav.fmtSize(nav.reportBytes) + ")")
                if (r.summary.feed_found > 0) nav.loadFeed(false, false)
                if (r.summary.videos_found > 0) nav.loadVideos(false, false)
                if (r.summary.groups_found > 0 || r.summary.group_posts > 0) nav.loadGroups(false, false)
                if (r.summary.notifs_found > 0) nav.loadNotifs(false, false)
            } else {
                nav.probeError = (r && r.error) ? r.error : "Khảo sát không thành công."
            }
        })
    }

    function togglePreview() {
        if (nav.showPreview) {
            nav.showPreview = false
            return
        }
        nav.api("GET", "/api/probe/preview", null, function(r) {
            if (r && r.ok) {
                nav.previewText = r.text ? r.text : ""
                nav.showPreview = true
            } else {
                nav.showToast((r && r.error) ? r.error : "Chưa có báo cáo.")
            }
        })
    }

    function clearCache() {
        nav.api("POST", "/api/cache/clear", {}, function(r) {
            if (r && r.ok) nav.showToast("Đã xoá bộ nhớ đệm ảnh và video tạm.")
        })
    }

    function doLogout() {
        nav.api("POST", "/api/logout", {}, function(r) {
            nav.loggedIn = false
            nav.rxPickerOpen = false
            nav.userMasked = ""
            nav.displayName = ""
            nav.selfAvatarUri = ""
            nav.authMethod = ""
            nav.cookieKeysText = ""
            nav.feedFilter = "all"
            nav.feedLoaded = false
            nav.feedHasMore = false
            nav.feedMeta = ""
            nav.feedError = ""
            nav.feedCount = 0
            nav.videosLoaded = false
            nav.videosHasMore = false
            nav.videosMeta = ""
            nav.videosError = ""
            nav.videosCount = 0
            nav.videosCurIdx = 0
            nav.videosTopupTries = 0
            nav.reelsBootScheduled = false
            nav.reelsHydrating = false
            reelsBootTimer.stop()
            nav.groupsLoaded = false
            nav.groupsHasMore = false
            nav.groupsMeta = ""
            nav.groupsError = ""
            nav.groupPostCount = 0
            nav.groupCount = 0
            nav.notifsLoaded = false
            nav.notifsHasMore = false
            nav.notifsMeta = ""
            nav.notifsError = ""
            nav.notifCount = 0
            nav.notifUnread = 0
            notifAvatarTimer.stop()
            nav.notifAvatarSeq = 0
            nav.notifAvatarPending = 0
            nav.notifAvatarPolling = false
            nav.searchRan = false
            nav.searchHasMore = false
            nav.searchQuery = ""
            nav.searchError = ""
            nav.searchEntCount = 0
            nav.searchPostCount = 0
            nav.resetStreamPrefetch("feed")
            nav.resetStreamPrefetch("videos")
            nav.resetStreamPrefetch("groups")
            nav.resetStreamPrefetch("search")
            nav.probeHeadline = ""
            nav.probeCountsLine = ""
            nav.probeDetails = ""
            nav.probeError = ""
            nav.showPreview = false
            nav.previewText = ""
            feedModel.clear()
            videoModel.clear()
            nav.feedMediaSeq = 0
            nav.feedMediaPending = 0
            nav.videosMediaSeq = 0
            nav.videosMediaPending = 0
            nav.groupsMediaSeq = 0
            nav.groupsMediaPending = 0
            groupPostModel.clear()
            groupListModel.clear()
            notifModel.clear()
            searchEntModel.clear()
            searchPostModel.clear()
            searchInput.text = ""
            nav.clearStep()
            nav.showToast("Đã đăng xuất khỏi FacebookX.")
            nav.refreshStatus()
        })
    }

    attachedObjects: [
        QQ.Timer {
            id: bootTimer
            interval: 400
            repeat: true
            onTriggered: nav.pingCore()
        },
        QQ.Timer {
            id: scrollPrefetchTimer
            interval: 250
            repeat: true
            running: nav.loggedIn && ((nav.tab === "feed" && nav.feedScrolling) || (nav.tab === "videos" && nav.videosScrolling) || (nav.tab === "groups" && nav.groupSubTab === "posts" && nav.groupsScrolling) || (nav.tab === "search" && nav.searchSubTab === "posts" && nav.searchScrolling))
            onTriggered: nav.pollActiveScroll()
        },
        QQ.Timer {
            id: mediaPollTimer
            interval: 450
            repeat: true
            running: nav.loggedIn && ((nav.tab === "feed" && (nav.feedMediaPending > 0 || nav.videosMediaPending > 0)) || (nav.tab === "videos" && nav.videosMediaPending > 0) || (nav.tab === "groups" && nav.groupsMediaPending > 0))
            onTriggered: nav.pollActiveMedia()
        },
        QQ.Timer {
            id: reelsBootTimer
            interval: 1200
            repeat: false
            onTriggered: {
                if (nav.loggedIn && !nav.videosLoaded && !nav.videosLoading) {
                    nav.loadVideos(false, false, true, false)
                }
            }
        },
        ArrayDataModel {
            id: feedModel
        },
        ArrayDataModel {
            id: videoModel
        },
        ArrayDataModel {
            id: groupPostModel
        },
        ArrayDataModel {
            id: groupListModel
        },
        ArrayDataModel {
            id: notifModel
        },
        QQ.Timer {
            id: notifAvatarTimer
            interval: 500
            repeat: false
            onTriggered: nav.pollNotifAvatars()
        },
        ArrayDataModel {
            id: searchEntModel
        },
        ArrayDataModel {
            id: searchPostModel
        },
        Invocation {
            id: videoCardUnbound
            property bool want: false
            property bool isArmed: false
            property string lastUri: ""
            property string lastMime: ""
            query: InvokeQuery {
                id: videoCardUnboundQuery
                invokeActionId: "bb.action.VIEW"
            }
            onArmed: {
                videoCardUnbound.isArmed = true
                if (videoCardUnbound.want) {
                    videoCardUnbound.want = false
                    nav.handleVideoCardArmed()
                }
            }
            onFinished: nav.logVideoCard(nav.cardModeTag, "finished", nav.cardPendingUri, nav.cardPendingMime, "")
        },
        QQ.Timer {
            id: videoCardTimer
            interval: 1500
            repeat: false
            onTriggered: nav.fallbackExternalFromCard("timeout")
        },
        QQ.Timer {
            id: reelAutoTimer
            interval: 450
            repeat: false
            onTriggered: nav.runReelAutoPlay()
        },
        QQ.Timer {
            id: reelChromeTimer
            interval: 3500
            repeat: false
            onTriggered: nav.reelPeekChrome = false
        },
        SystemToast {
            id: toast
        },
        SystemDialog {
            id: logoutDialog
            title: "Đăng xuất FacebookX"
            body: "Xoá phiên đăng nhập và bộ nhớ đệm trên máy này? (Không ảnh hưởng đến MessengerX.)"
            confirmButton.label: "Đăng xuất"
            cancelButton.label: "Để sau"
            onFinished: {
                if (value === SystemUiResult.ConfirmButtonSelection) nav.doLogout()
            }
        },
        SystemDialog {
            id: errDialog
            title: "Thông báo lỗi"
            body: ""
            confirmButton.label: "Đóng"
            cancelButton.label: "Ẩn"
        }
    ]

    // Root DockLayout holds app stack + floating 7-reaction overlay
    Container {
        background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        layout: DockLayout {}
        attachedObjects: [
            LayoutUpdateHandler {
                id: appRootLayout
                onLayoutFrameChanged: {
                    if (layoutFrame.width >= 300) {
                        var rw = Math.round(layoutFrame.width)
                        if (rw !== nav.appRootW) {
                            nav.appRootW = rw
                            nav.reelStageW = rw
                        }
                    }
                    if (layoutFrame.height >= 360) {
                        var rh = Math.round(layoutFrame.height)
                        if (rh !== nav.appRootH) {
                            nav.appRootH = rh
                            nav.reelStageH = Math.max(360, rh - nav.bottomBarH)
                        }
                    }
                }
            }
        ]

        // MAIN VERTICAL STACK
        Container {
            background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            layout: StackLayout {
                orientation: LayoutOrientation.TopToBottom
            }

            // iPhone-style white Facebook top bar
            Container {
                visible: !nav.loggedIn || (nav.tab !== "search" && nav.tab !== "videos")
                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                horizontalAlignment: HorizontalAlignment.Fill
                preferredHeight: ui.du(9.2)
                leftPadding: ui.du(2.5)
                rightPadding: ui.du(2.0)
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
                        textStyle.fontSizeValue: 14.4 * Math.min(115, m10.fs ? m10.fs : 100) / 100
                    }
                    Label {
                        visible: !nav.loggedIn
                        leftMargin: ui.du(1.1)
                        text: "v0.4.36"
                        verticalAlignment: VerticalAlignment.Center
                        textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    gestureHandlers: TapHandler {
                        onTapped: {
                            if (nav.loggedIn) nav.switchTab("feed")
                        }
                    }
                }

                // 2 circular action buttons: + (Dang bai), Tim kiem
                Container {
                    visible: nav.engineUp && nav.loggedIn
                    verticalAlignment: VerticalAlignment.Center
                    horizontalAlignment: HorizontalAlignment.Right
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    ImageView {
                        imageSource: "asset:///icons/btn_plus.png"
                        preferredWidth: ui.du(7.0)
                        preferredHeight: ui.du(7.0)
                        rightMargin: ui.du(1.2)
                        scalingMethod: ScalingMethod.AspectFit
                        verticalAlignment: VerticalAlignment.Center
                        gestureHandlers: TapHandler {
                            onTapped: nav.openComposer(false)
                        }
                    }
                    ImageView {
                        imageSource: "asset:///icons/btn_search.png"
                        preferredWidth: ui.du(7.0)
                        preferredHeight: ui.du(7.0)
                        scalingMethod: ScalingMethod.AspectFit
                        verticalAlignment: VerticalAlignment.Center
                        gestureHandlers: TapHandler {
                            onTapped: nav.switchTab("search")
                        }
                    }
                }
            }
            Container {
                visible: !nav.loggedIn || (nav.tab !== "search" && nav.tab !== "videos")
                background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                preferredHeight: 1
                horizontalAlignment: HorizontalAlignment.Fill
            }

            // 1. SPLASH SCREEN
            Container {
                visible: !nav.engineUp
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                layout: DockLayout {}
                leftPadding: ui.du(5)
                rightPadding: ui.du(5)
                Container {
                    horizontalAlignment: HorizontalAlignment.Center
                    verticalAlignment: VerticalAlignment.Center
                    Container {
                        horizontalAlignment: HorizontalAlignment.Center
                        preferredWidth: ui.du(16)
                        preferredHeight: ui.du(16)
                        background: Color.create("#0866FF")
                        layout: DockLayout {}
                        Label {
                            text: "fX"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            textStyle.color: Color.White
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.fontSize: FontSize.PointValue
                            textStyle.fontSizeValue: 20 * (m10.fs ? m10.fs : 100) / 100
                        }
                    }
                    ActivityIndicator {
                        visible: !nav.bootFailed
                        running: !nav.engineUp && !nav.bootFailed
                        horizontalAlignment: HorizontalAlignment.Center
                        topMargin: ui.du(3)
                        preferredWidth: ui.du(8)
                        preferredHeight: ui.du(8)
                    }
                    Label {
                        visible: !nav.bootFailed
                        topMargin: ui.du(2)
                        horizontalAlignment: HorizontalAlignment.Center
                        text: "Đang khởi động lõi FacebookX..."
                        textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                        textStyle.base: SystemDefaults.TextStyles.BodyText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    Label {
                        visible: nav.bootFailed
                        topMargin: ui.du(2.5)
                        multiline: true
                        horizontalAlignment: HorizontalAlignment.Fill
                        textStyle.textAlign: TextAlign.Center
                        text: "Lõi Go chưa phản hồi trên cổng 47835.\nAnh thử lại hoặc kiểm tra file:\nDocuments/facebookx1/nhat_ky.txt"
                        textStyle.color: (m10.dark ? Color.create("#FF6B6B") : Color.create("#C92A2A"))
                        textStyle.base: SystemDefaults.TextStyles.BodyText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    Button {
                        visible: nav.bootFailed
                        topMargin: ui.du(2.5)
                        text: "Thử khởi động lại"
                        horizontalAlignment: HorizontalAlignment.Center
                        onClicked: nav.retryBoot()
                    }
                }
            }

            // 2. LOGIN SCREEN
            ScrollView {
                visible: nav.engineUp && !nav.loggedIn
                scrollRole: (nav.pageDepth === 0 && nav.engineUp && !nav.loggedIn) ? ScrollRole.Main : ScrollRole.None
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                horizontalAlignment: HorizontalAlignment.Fill
                Container {
                    background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                    leftPadding: ui.du(3)
                    rightPadding: ui.du(3)
                    topPadding: ui.du(2.5)
                    bottomPadding: ui.du(4)
                    horizontalAlignment: HorizontalAlignment.Fill
                    Container {
                        background: (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(2.5)
                        rightPadding: ui.du(2.5)
                        topPadding: ui.du(1.5)
                        bottomPadding: ui.du(1.5)
                        Label {
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            text: "FacebookX v0.4.36 (Thống nhất toàn bộ chữ trong ứng dụng về đúng 2 kích thước hài hoà: cỡ lớn bằng tên tài khoản/nhóm và cỡ nhỏ bằng 2/3) chạy độc lập cho BlackBerry Passport (không ảnh hưởng MessengerX hay Zalo)."
                            textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                    }
                    Container {
                        topMargin: ui.du(2)
                        background: (m10.dark ? Color.create("#3E4042") : Color.create("#DADDE1"))
                        leftPadding: 2
                        rightPadding: 2
                        topPadding: 2
                        bottomPadding: 2
                        horizontalAlignment: HorizontalAlignment.Fill
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            background: nav.loginMode === "password" ? Color.create("#0866FF") : (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                            topPadding: ui.du(1.5)
                            bottomPadding: ui.du(1.5)
                            layout: DockLayout {}
                            Label {
                                text: "Mật khẩu"
                                horizontalAlignment: HorizontalAlignment.Center
                                verticalAlignment: VerticalAlignment.Center
                                textStyle.color: nav.loginMode === "password" ? Color.White : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: {
                                    nav.loginMode = "password"
                                    nav.errorMsg = ""
                                }
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            background: nav.loginMode === "cookie" ? Color.create("#0866FF") : (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                            topPadding: ui.du(1.5)
                            bottomPadding: ui.du(1.5)
                            layout: DockLayout {}
                            Label {
                                text: "Dán Cookie"
                                horizontalAlignment: HorizontalAlignment.Center
                                verticalAlignment: VerticalAlignment.Center
                                textStyle.color: nav.loginMode === "cookie" ? Color.White : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: {
                                    nav.loginMode = "cookie"
                                    nav.errorMsg = ""
                                }
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            background: nav.loginMode === "file" ? Color.create("#0866FF") : (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                            topPadding: ui.du(1.5)
                            bottomPadding: ui.du(1.5)
                            layout: DockLayout {}
                            Label {
                                text: "cookie.txt"
                                horizontalAlignment: HorizontalAlignment.Center
                                verticalAlignment: VerticalAlignment.Center
                                textStyle.color: nav.loginMode === "file" ? Color.White : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: {
                                    nav.loginMode = "file"
                                    nav.errorMsg = ""
                                    nav.refreshStatus()
                                }
                            }
                        }
                    }
                    Container {
                        topMargin: ui.du(1.8)
                        background: (m10.dark ? Color.create("#3E4042") : Color.create("#DADDE1"))
                        leftPadding: 2
                        rightPadding: 2
                        topPadding: 2
                        bottomPadding: 2
                        horizontalAlignment: HorizontalAlignment.Fill
                        Container {
                            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(3)
                            rightPadding: ui.du(3)
                            topPadding: ui.du(2.4)
                            bottomPadding: ui.du(2.4)

                            Container {
                                visible: nav.loginMode === "password" && !nav.hasLoginStep
                                horizontalAlignment: HorizontalAlignment.Fill
                                Label {
                                    text: "Đăng nhập trực tiếp"
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                TextField {
                                    id: fbUser
                                    topMargin: ui.du(1.8)
                                    hintText: "Email hoặc số điện thoại"
                                    inputMode: TextFieldInputMode.EmailAddress
                                    input.submitKey: SubmitKey.Next
                                }
                                TextField {
                                    id: fbPass
                                    topMargin: ui.du(1.2)
                                    hintText: "Mật khẩu Facebook"
                                    inputMode: TextFieldInputMode.Password
                                    input.submitKey: SubmitKey.Done
                                    input.onSubmitted: nav.startPasswordLogin()
                                }
                                Label {
                                    topMargin: ui.du(1.3)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: nav.loginFlow === "ios" ? "Luồng: iOS (mặc định) — chạm để đổi Android" : "Luồng: Android (dự phòng) — chạm để đổi iOS"
                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    gestureHandlers: TapHandler {
                                        onTapped: nav.loginFlow = (nav.loginFlow === "android" ? "ios" : "android")
                                    }
                                }
                                Button {
                                    topMargin: ui.du(2)
                                    text: nav.busy ? "Đang xử lý..." : "Đăng nhập"
                                    enabled: !nav.busy
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.startPasswordLogin()
                                }
                            }
                            Container {
                                visible: nav.loginMode === "password" && nav.hasLoginStep
                                horizontalAlignment: HorizontalAlignment.Fill
                                Label {
                                    text: "Xác thực đăng nhập"
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Label {
                                    topMargin: ui.du(1)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: nav.stepInstr
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Label {
                                    visible: nav.stepWaitData.length > 0
                                    topMargin: ui.du(1)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: nav.stepWaitData
                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Button {
                                    visible: nav.opt0.length > 0
                                    topMargin: ui.du(1.3)
                                    text: nav.opt0
                                    enabled: !nav.busy
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.submitStepValue(nav.opt0)
                                }
                                Button {
                                    visible: nav.opt1.length > 0
                                    topMargin: ui.du(1)
                                    text: nav.opt1
                                    enabled: !nav.busy
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.submitStepValue(nav.opt1)
                                }
                                Button {
                                    visible: nav.opt2.length > 0
                                    topMargin: ui.du(1)
                                    text: nav.opt2
                                    enabled: !nav.busy
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.submitStepValue(nav.opt2)
                                }
                                Button {
                                    visible: nav.opt3.length > 0
                                    topMargin: ui.du(1)
                                    text: nav.opt3
                                    enabled: !nav.busy
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.submitStepValue(nav.opt3)
                                }
                                TextField {
                                    id: stepInput
                                    visible: nav.stepType === "user_input" && nav.opt0.length === 0
                                    topMargin: ui.du(1.6)
                                    hintText: nav.stepFieldLabel
                                    inputMode: nav.stepFieldSecret ? TextFieldInputMode.Password : TextFieldInputMode.Text
                                    input.submitKey: SubmitKey.Done
                                    input.onSubmitted: nav.submitStepValue(stepInput.text)
                                }
                                Button {
                                    visible: nav.stepType === "user_input" && nav.opt0.length === 0
                                    topMargin: ui.du(1.3)
                                    text: nav.busy ? "Đang gửi..." : "Tiếp tục"
                                    enabled: !nav.busy
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.submitStepValue(stepInput.text)
                                }
                                Button {
                                    visible: nav.stepType === "display_and_wait"
                                    topMargin: ui.du(1.6)
                                    text: nav.busy ? "Đang kiểm tra..." : "Tôi đã phê duyệt — Kiểm tra lại"
                                    enabled: !nav.busy
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.checkWaitStep()
                                }
                                Button {
                                    visible: nav.stepCanCancel
                                    topMargin: ui.du(1)
                                    text: "Chọn cách xác thực khác"
                                    enabled: !nav.busy
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.cancelCurrentStep()
                                }
                                Button {
                                    topMargin: ui.du(1)
                                    text: "Huỷ, nhập lại từ đầu"
                                    enabled: !nav.busy
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.resetLoginFlow()
                                }
                            }
                            Container {
                                visible: nav.loginMode === "cookie"
                                horizontalAlignment: HorizontalAlignment.Fill
                                Label {
                                    text: "Dán Cookie từ trình duyệt"
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                TextField {
                                    id: cookieField
                                    topMargin: ui.du(1.6)
                                    hintText: "Dán chuỗi cookie (cần c_user và xs)"
                                    inputMode: TextFieldInputMode.Text
                                }
                                Button {
                                    topMargin: ui.du(1.6)
                                    text: nav.busy ? "Đang lưu..." : "Lưu Cookie & tiếp tục"
                                    enabled: !nav.busy
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.submitCookiePaste()
                                }
                            }
                            Container {
                                visible: nav.loginMode === "file"
                                horizontalAlignment: HorizontalAlignment.Fill
                                Label {
                                    text: "Nhập từ file cookie.txt"
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Label {
                                    topMargin: ui.du(0.6)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: "Chép file vào Documents/facebookx1/cookie.txt trên Passport rồi bấm nút bên dưới."
                                    textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Button {
                                    topMargin: ui.du(1.5)
                                    text: nav.busy ? "Đang đọc..." : "Đọc từ cookie.txt"
                                    enabled: !nav.busy
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.importCookieFile()
                                }
                            }
                            Container {
                                visible: nav.busy && nav.busyText.length > 0
                                topMargin: ui.du(1.6)
                                layout: StackLayout {
                                    orientation: LayoutOrientation.LeftToRight
                                }
                                ActivityIndicator {
                                    running: nav.busy
                                    preferredWidth: ui.du(4.5)
                                    preferredHeight: ui.du(4.5)
                                    verticalAlignment: VerticalAlignment.Center
                                }
                                Label {
                                    leftMargin: ui.du(1.4)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    layoutProperties: StackLayoutProperties {
                                        spaceQuota: 1
                                    }
                                    text: nav.busyText
                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                            }
                            Container {
                                visible: nav.errorMsg.length > 0
                                topMargin: ui.du(1.6)
                                background: (m10.dark ? Color.create("#442628") : Color.create("#FCECEC"))
                                horizontalAlignment: HorizontalAlignment.Fill
                                leftPadding: ui.du(2)
                                rightPadding: ui.du(2)
                                topPadding: ui.du(1.2)
                                bottomPadding: ui.du(1.2)
                                Label {
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: nav.errorMsg
                                    textStyle.color: (m10.dark ? Color.create("#FF6B6B") : Color.create("#C92A2A"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                            }
                        }
                    }
                }
            }

            // 3. LOGGED-IN WORKSPACE (content fills middle; 5-tab icon bar sits right at bottom!)
            Container {
                visible: nav.engineUp && nav.loggedIn
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                layout: StackLayout {
                    orientation: LayoutOrientation.TopToBottom
                }

                // Video buffering banner
                Container {
                    visible: nav.videoPreparing
                    background: Color.create("#0866FF")
                    horizontalAlignment: HorizontalAlignment.Fill
                    leftPadding: ui.du(2.4)
                    rightPadding: ui.du(2.4)
                    topPadding: ui.du(0.85)
                    bottomPadding: ui.du(0.85)
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    ActivityIndicator {
                        running: nav.videoPreparing
                        preferredWidth: ui.du(3.8)
                        preferredHeight: ui.du(3.8)
                        verticalAlignment: VerticalAlignment.Center
                    }
                    Label {
                        leftMargin: ui.du(1.2)
                        text: "Đang tải đệm video qua TLS 1.3..."
                        verticalAlignment: VerticalAlignment.Center
                        textStyle.color: Color.White
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                }

                // ===== TAB 1: TRANG CHU =====
                Container {
                    visible: nav.tab === "feed"
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    horizontalAlignment: HorizontalAlignment.Fill
                    layout: StackLayout {
                        orientation: LayoutOrientation.TopToBottom
                    }

                    // Composer strip (circular avatar + pill_composer + green photo icon)
                    Container {
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(2.2)
                        rightPadding: ui.du(2.0)
                        topPadding: ui.du(1.35)
                        bottomPadding: ui.du(1.25)
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        Container {
                            preferredWidth: ui.du(7.2)
                            preferredHeight: ui.du(7.2)
                            verticalAlignment: VerticalAlignment.Center
                            layout: DockLayout {}
                            ImageView {
                                visible: nav.selfAvatarUri.length > 0
                                imageSource: nav.selfAvatarUri
                                preferredWidth: ui.du(7.2)
                                preferredHeight: ui.du(7.2)
                                scalingMethod: ScalingMethod.AspectFit
                            }
                            ImageView {
                                visible: nav.selfAvatarUri.length === 0
                                imageSource: "asset:///icons/av_0.png"
                                preferredWidth: ui.du(7.2)
                                preferredHeight: ui.du(7.2)
                                scalingMethod: ScalingMethod.AspectFit
                            }
                            Label {
                                visible: nav.selfAvatarUri.length === 0
                                text: nav.pickInitial(nav.headerUserLabel())
                                horizontalAlignment: HorizontalAlignment.Center
                                verticalAlignment: VerticalAlignment.Center
                                textStyle.color: Color.White
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.openSelfProfile()
                            }
                        }
                        Container {
                            leftMargin: ui.du(1.4)
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 8.8 : ((m10.fs && m10.fs >= 130) ? 8.0 : 7.4))
                            verticalAlignment: VerticalAlignment.Center
                            background: m10.dark ? Color.create("#3A3B3C") : Color.Transparent
                            layout: DockLayout {}
                            ImageView {
                                visible: !m10.dark
                                imageSource: "asset:///icons/pill_composer.png"
                                horizontalAlignment: HorizontalAlignment.Fill
                                verticalAlignment: VerticalAlignment.Fill
                                scalingMethod: ScalingMethod.Fill
                            }
                            Label {
                                leftMargin: ui.du(2.6)
                                text: "Anh đang nghĩ gì?"
                                verticalAlignment: VerticalAlignment.Center
                                horizontalAlignment: HorizontalAlignment.Left
                                textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.openComposer(false)
                            }
                        }
                        Container {
                            leftMargin: ui.du(1.2)
                            preferredWidth: ui.du(7.0)
                            preferredHeight: ui.du(7.0)
                            verticalAlignment: VerticalAlignment.Center
                            layout: DockLayout {}
                            ImageView {
                                imageSource: "asset:///icons/ic_photo_green.png"
                                preferredWidth: ui.du(5.2)
                                preferredHeight: ui.du(5.2)
                                scalingMethod: ScalingMethod.AspectFit
                                horizontalAlignment: HorizontalAlignment.Center
                                verticalAlignment: VerticalAlignment.Center
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.openComposer(true)
                            }
                        }
                    }

                    Container {
                        background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                        preferredHeight: ui.du(0.9)
                        horizontalAlignment: HorizontalAlignment.Fill
                    }

                    // Loading placeholder
                    Container {
                        visible: nav.feedLoading && nav.feedCount === 0
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        layout: DockLayout {}
                        Container {
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            ActivityIndicator {
                                running: nav.feedLoading
                                preferredWidth: ui.du(7.0)
                                preferredHeight: ui.du(7.0)
                                horizontalAlignment: HorizontalAlignment.Center
                            }
                            Label {
                                topMargin: ui.du(1.5)
                                text: "Đang tải Bảng tin..."
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                    }

                    // Error / empty state
                    Container {
                        visible: !nav.feedLoading && nav.feedCount === 0 && (nav.feedError.length > 0 || nav.feedLoaded)
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(4)
                        rightPadding: ui.du(4)
                        topPadding: ui.du(5)
                        Label {
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.textAlign: TextAlign.Center
                            text: nav.feedError.length > 0 ? nav.feedError : "Chưa có bài viết nào ở mục lọc này."
                            textStyle.color: nav.feedError.length > 0 ? (m10.dark ? Color.create("#FF6B6B") : Color.create("#C92A2A")) : (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        Button {
                            topMargin: ui.du(2.0)
                            text: "Thử tải lại"
                            horizontalAlignment: HorizontalAlignment.Center
                            onClicked: nav.loadFeed(true, false)
                        }
                    }

                    ListView {
                        id: feedList
                        visible: nav.feedCount > 0
                        scrollRole: (nav.loggedIn && nav.pageDepth === 0 && nav.tab === "feed" && nav.feedCount > 0) ? ScrollRole.Main : ScrollRole.None
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        horizontalAlignment: HorizontalAlignment.Fill
                        dataModel: feedModel

                        function doLike(item) {
                            nav.quickToggleLike(item)
                        }
                        function doReact(item) {
                            nav.openReactionPicker(item)
                        }
                        function doComment(item) {
                            nav.openPostDetail(item)
                        }
                        function doOpenGroup(item) {
                            nav.openGroupFromPost(item)
                        }
                        function doOpenAuthor(item) {
                            nav.openAuthorProfile(item)
                        }
                        function doOpenPhoto(item, idx) {
                            if (item) nav.openPhotoViewerEx(item.imagesJson, item.imagesLocalJson, idx, !!(item.hasVideo || item.hasPlayable), (typeof item.videoSlot === "number") ? item.videoSlot : -1)
                        }
                        function doMore() {
                            nav.triggerManualMore("feed")
                        }
                        function noteRowBound(idx) {
                            nav.onStreamRowBound("feed", idx)
                        }

                        attachedObjects: [
                            ListScrollStateHandler {
                                id: feedScroll
                                onScrollingChanged: {
                                    nav.onListScrolling("feed", scrolling, feedScroll)
                                }
                                onAtBeginningChanged: {
                                    if (!atBeginning) nav.onListLeftTop("feed", feedScroll)
                                }
                                onAtEndChanged: {
                                    if (atEnd) nav.maybeAutoLoad("feed")
                                }
                            }
                        ]

                        onTriggered: {
                            var it = dataModel.data(indexPath)
                            if (!it) return
                            if (it.isMore) nav.triggerManualMore("feed")
                        }
                        listItemComponents: [
                            ListItemComponent {
                                type: ""
                                Container {
                                    id: cardRoot
                                    minWidth: 1440
                                    preferredWidth: 1440
                                    maxWidth: 1440
                                    property int boundRowIdx: (ListItemData && !ListItemData.isMore && typeof ListItemData.rowIdx === "number") ? ListItemData.rowIdx : -1
                                    onBoundRowIdxChanged: {
                                        if (boundRowIdx >= 0 && cardRoot.ListItem.view) {
                                            cardRoot.ListItem.view.noteRowBound(boundRowIdx)
                                        }
                                    }
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))

                                    // Regular Facebook post card
                                    Container {
                                        visible: ListItemData ? !ListItemData.isMore : false
                                        minWidth: 1440
                                        preferredWidth: 1440
                                        maxWidth: 1440
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                                        bottomPadding: ui.du(1.1)

                                        Container {
                                            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                            horizontalAlignment: HorizontalAlignment.Fill
                                            topPadding: ui.du(1.9)

                                            // Author header
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                leftPadding: ui.du(2.4)
                                                rightPadding: ui.du(2.4)
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }

                                                // Circular avatar (real pre-masked JPEG or colored circle PNG + initial)
                                                Container {
                                                    preferredWidth: ui.du(7.4)
                                                    preferredHeight: ui.du(7.4)
                                                    minWidth: ui.du(7.4)
                                                    minHeight: ui.du(7.4)
                                                    verticalAlignment: VerticalAlignment.Top
                                                    layout: DockLayout {}

                                                    ImageView {
                                                        visible: ListItemData ? !!ListItemData.hasAvatar : false
                                                        imageSource: (ListItemData && ListItemData.hasAvatar) ? ListItemData.avatarUri : ""
                                                        preferredWidth: ui.du(7.4)
                                                        preferredHeight: ui.du(7.4)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    ImageView {
                                                        visible: ListItemData ? !ListItemData.hasAvatar : true
                                                        imageSource: (ListItemData && ListItemData.avatarFallback) ? ListItemData.avatarFallback : "asset:///icons/av_0.png"
                                                        preferredWidth: ui.du(7.4)
                                                        preferredHeight: ui.du(7.4)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    Label {
                                                        visible: ListItemData ? !ListItemData.hasAvatar : true
                                                        text: (ListItemData && ListItemData.initial) ? ListItemData.initial : "F"
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        textStyle.color: Color.White
                                                        textStyle.fontWeight: FontWeight.Bold
                                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: cardRoot.ListItem.view.doOpenAuthor(ListItemData)
                                                    }
                                                }

                                                Container {
                                                    leftMargin: ui.du(1.6)
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    verticalAlignment: VerticalAlignment.Center

                                                    Label {
                                                        multiline: true
                                                        horizontalAlignment: HorizontalAlignment.Fill
                                                        bottomMargin: 0
                                                        text: ListItemData ? (ListItemData.headerTitle ? ListItemData.headerTitle : ListItemData.authorLine) : ""
                                                        textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                                        textStyle.fontWeight: FontWeight.Bold
                                                        textStyle.base: SystemDefaults.TextStyles.BodyText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        gestureHandlers: TapHandler {
                                                            onTapped: {
                                                                if (ListItemData && ListItemData.hasGroupHeader && ListItemData.groupUrl && ListItemData.groupUrl.length > 0) {
                                                                    cardRoot.ListItem.view.doOpenGroup(ListItemData)
                                                                } else {
                                                                    cardRoot.ListItem.view.doOpenAuthor(ListItemData)
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Container {
                                                        visible: ListItemData ? ((ListItemData.headerSub && ListItemData.headerSub.length > 0) || !!ListItemData.hasMeta) : false
                                                        topMargin: ui.du(0.25)
                                                        horizontalAlignment: HorizontalAlignment.Fill
                                                        layout: StackLayout {
                                                            orientation: LayoutOrientation.LeftToRight
                                                        }
                                                        Label {
                                                            multiline: true
                                                            topMargin: 0
                                                            bottomMargin: 0
                                                            text: ListItemData ? (ListItemData.headerSub ? ListItemData.headerSub : ListItemData.metaLine) : ""
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                        ImageView {
                                                            leftMargin: ui.du(0.7)
                                                            imageSource: "asset:///icons/ic_globe.png"
                                                            preferredWidth: ui.du((m10.fs && m10.fs >= 130) ? 3.5 : ((m10.fs && m10.fs >= 115) ? 3.2 : 2.9))
                                                            preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 3.5 : ((m10.fs && m10.fs >= 115) ? 3.2 : 2.9))
                                                            minWidth: ui.du((m10.fs && m10.fs >= 130) ? 3.5 : ((m10.fs && m10.fs >= 115) ? 3.2 : 2.9))
                                                            minHeight: ui.du((m10.fs && m10.fs >= 130) ? 3.5 : ((m10.fs && m10.fs >= 115) ? 3.2 : 2.9))
                                                            scalingMethod: ScalingMethod.AspectFit
                                                            verticalAlignment: VerticalAlignment.Center
                                                        }
                                                        gestureHandlers: TapHandler {
                                                            onTapped: cardRoot.ListItem.view.doOpenAuthor(ListItemData)
                                                        }
                                                    }
                                                }
                                            }

                                            // Post body text
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                leftPadding: ui.du(2.4)
                                                rightPadding: ui.du(2.4)
                                                topPadding: ui.du(1.3)
                                                Label {
                                                    multiline: true
                                                    horizontalAlignment: HorizontalAlignment.Fill
                                                    text: ListItemData ? ListItemData.text : ""
                                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                            }

                                            // Single photo (or video cover with play icon)
                                            Container {
                                                visible: ListItemData ? (!!ListItemData.hasImage && !ListItemData.hasImage2) : false
                                                topMargin: ui.du(1.4)
                                                background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                layout: DockLayout {}
                                                ImageView {
                                                    imageSource: (ListItemData && ListItemData.hasImage) ? ListItemData.imageUri : ""
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    verticalAlignment: VerticalAlignment.Center
                                                    preferredWidth: 1440
                                                    maxWidth: 1440
                                                    maxHeight: ui.du(58)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                }
                                                ImageView {
                                                    visible: ListItemData ? (!!ListItemData.hasPlayable || !!ListItemData.hasVideo) : false
                                                    imageSource: "asset:///icons/ic_play_circle.png"
                                                    preferredWidth: ui.du(13.0)
                                                    preferredHeight: ui.du(13.0)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    verticalAlignment: VerticalAlignment.Center
                                                }
                                                Container {
                                                    visible: ListItemData ? !!ListItemData.hasExtraPhotos : false
                                                    horizontalAlignment: HorizontalAlignment.Right
                                                    verticalAlignment: VerticalAlignment.Bottom
                                                    rightMargin: ui.du(1.8)
                                                    bottomMargin: ui.du(1.6)
                                                    background: Color.create("#B8000000")
                                                    leftPadding: ui.du(1.6)
                                                    rightPadding: ui.du(1.6)
                                                    topPadding: ui.du(0.6)
                                                    bottomPadding: ui.du(0.6)
                                                    Label {
                                                        text: ListItemData ? ListItemData.extraPhotosText : ""
                                                        textStyle.color: Color.White
                                                        textStyle.fontWeight: FontWeight.Bold
                                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                    }
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: {
                                                        if (ListItemData && (ListItemData.hasPlayable || ListItemData.hasVideo)) {
                                                            cardRoot.ListItem.view.doComment(ListItemData)
                                                        } else {
                                                            cardRoot.ListItem.view.doOpenPhoto(ListItemData, 0)
                                                        }
                                                    }
                                                }
                                            }

                                            // Two-column multi-photo preview grid with +N badge
                                            Container {
                                                visible: ListItemData ? (!!ListItemData.hasImage && !!ListItemData.hasImage2) : false
                                                topMargin: ui.du(1.4)
                                                preferredWidth: 1440
                                                preferredHeight: ui.du(38)
                                                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }
                                                Container {
                                                    preferredWidth: 717
                                                    preferredHeight: ui.du(38)
                                                    rightMargin: 6
                                                    background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
                                                    layout: DockLayout {}
                                                    ImageView {
                                                        imageSource: (ListItemData && ListItemData.hasImage) ? ListItemData.imageUri : ""
                                                        preferredWidth: 717
                                                        preferredHeight: ui.du(38)
                                                        scalingMethod: ScalingMethod.AspectFill
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    ImageView {
                                                        visible: ListItemData ? ((!!ListItemData.hasVideo || !!ListItemData.hasPlayable) && ListItemData.videoSlot === 0) : false
                                                        imageSource: "asset:///icons/ic_play_circle.png"
                                                        preferredWidth: ui.du(10.5)
                                                        preferredHeight: ui.du(10.5)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: {
                                                            if (ListItemData && (ListItemData.hasVideo || ListItemData.hasPlayable) && ListItemData.videoSlot === 0) {
                                                                cardRoot.ListItem.view.doComment(ListItemData)
                                                            } else {
                                                                cardRoot.ListItem.view.doOpenPhoto(ListItemData, 0)
                                                            }
                                                        }
                                                    }
                                                }
                                                Container {
                                                    preferredWidth: 717
                                                    preferredHeight: ui.du(38)
                                                    background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
                                                    layout: DockLayout {}
                                                    ImageView {
                                                        imageSource: (ListItemData && ListItemData.hasImage2) ? ListItemData.image2Uri : ""
                                                        preferredWidth: 717
                                                        preferredHeight: ui.du(38)
                                                        scalingMethod: ScalingMethod.AspectFill
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    ImageView {
                                                        visible: ListItemData ? ((!!ListItemData.hasVideo || !!ListItemData.hasPlayable) && ListItemData.videoSlot === 1 && !ListItemData.hasExtraPhotos) : false
                                                        imageSource: "asset:///icons/ic_play_circle.png"
                                                        preferredWidth: ui.du(10.5)
                                                        preferredHeight: ui.du(10.5)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    Container {
                                                        visible: ListItemData ? !!ListItemData.hasExtraPhotos : false
                                                        horizontalAlignment: HorizontalAlignment.Fill
                                                        verticalAlignment: VerticalAlignment.Fill
                                                        background: Color.create("#88000000")
                                                        layout: DockLayout {}
                                                        Label {
                                                            text: ListItemData ? ListItemData.extraPhotosText : ""
                                                            horizontalAlignment: HorizontalAlignment.Center
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: Color.White
                                                            textStyle.fontWeight: FontWeight.Bold
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: {
                                                            if (ListItemData && (ListItemData.hasVideo || ListItemData.hasPlayable) && ListItemData.videoSlot === 1) {
                                                                cardRoot.ListItem.view.doComment(ListItemData)
                                                            } else {
                                                                cardRoot.ListItem.view.doOpenPhoto(ListItemData, 1)
                                                            }
                                                        }
                                                    }
                                                }
                                            }

                                            // Playable video strip when thumbnail is absent or as clear CTA
                                            Container {
                                                visible: ListItemData ? ((!!ListItemData.hasPlayable || !!ListItemData.hasVideo) && (!ListItemData.hasImage || !!ListItemData.hasImage2 || !!ListItemData.hasExtraPhotos)) : false
                                                topMargin: ui.du(1.2)
                                                leftMargin: ui.du(2.4)
                                                rightMargin: ui.du(2.4)
                                                background: (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF"))
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                topPadding: ui.du(1.1)
                                                bottomPadding: ui.du(1.1)
                                                layout: DockLayout {}
                                                Label {
                                                    text: (ListItemData && ListItemData.hasHD) ? "▶ Bài có video HD — chạm để mở & phát" : ((ListItemData && ListItemData.videoSlot >= 2) ? ("▶ Bài có video (mục " + (ListItemData.videoSlot + 1) + ") — chạm để mở & phát") : "▶ Bài có video — chạm để mở & phát")
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: cardRoot.ListItem.view.doComment(ListItemData)
                                                }
                                            }

                                            // Stats row (reaction icon + counts)
                                            Container {
                                                visible: ListItemData ? !!ListItemData.hasStats : false
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                leftPadding: ui.du(2.4)
                                                rightPadding: ui.du(2.4)
                                                topPadding: ui.du(2.0)
                                                bottomPadding: ui.du(1.9)
                                                minHeight: ui.du(7.2)
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }
                                                ImageView {
                                                    visible: ListItemData ? !!ListItemData.hasStatsRx : false
                                                    imageSource: (ListItemData && ListItemData.statsRxIcon) ? ListItemData.statsRxIcon : "asset:///icons/rx_1.png"
                                                    preferredWidth: ui.du(4.0)
                                                    preferredHeight: ui.du(4.0)
                                                    rightMargin: ui.du(1.0)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                    verticalAlignment: VerticalAlignment.Center
                                                }
                                                Label {
                                                    text: ListItemData ? ListItemData.statsLine : ""
                                                    verticalAlignment: VerticalAlignment.Center
                                                    textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: cardRoot.ListItem.view.doComment(ListItemData)
                                                }
                                            }

                                            Container {
                                                topMargin: ui.du(1.1)
                                                leftMargin: ui.du(2.4)
                                                rightMargin: ui.du(2.4)
                                                background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                                                preferredHeight: 1
                                                horizontalAlignment: HorizontalAlignment.Fill
                                            }

                                            // 3-button interactive action bar (Thich / Binh luan / Cam xuc)
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 10.8 : ((m10.fs && m10.fs >= 125) ? 10.0 : ((m10.fs && m10.fs >= 110) ? 9.3 : 8.6)))
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }

                                                // Thich (tap toggles like; long-press opens 7-reaction tray)
                                                Container {
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    verticalAlignment: VerticalAlignment.Fill
                                                    layout: DockLayout {}
                                                    Container {
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        layout: StackLayout {
                                                            orientation: LayoutOrientation.LeftToRight
                                                        }
                                                        ImageView {
                                                            imageSource: (ListItemData && ListItemData.rxIcon) ? ListItemData.rxIcon : "asset:///icons/ic_like.png"
                                                            preferredWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            scalingMethod: ScalingMethod.AspectFit
                                                            verticalAlignment: VerticalAlignment.Center
                                                        }
                                                        Label {
                                                            leftMargin: ui.du(1.0)
                                                            text: (ListItemData && ListItemData.rxLabel) ? ListItemData.rxLabel : "Thích"
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: Color.create((ListItemData && ListItemData.rxColor && ListItemData.rxColor.length === 7 && ListItemData.rxColor.toUpperCase() !== "#65676B") ? ((m10.dark && ListItemData.rxColor.toUpperCase() === "#0866FF") ? "#4599FF" : ListItemData.rxColor) : (m10.dark ? "#B0B3B8" : "#65676B"))
                                                            textStyle.fontWeight: FontWeight.Bold
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                    }
                                                    gestureHandlers: [
                                                        TapHandler {
                                                            onTapped: cardRoot.ListItem.view.doLike(ListItemData)
                                                        },
                                                        LongPressHandler {
                                                            onLongPressed: cardRoot.ListItem.view.doReact(ListItemData)
                                                        }
                                                    ]
                                                }

                                                // Binh luan (opens PostDetailPage)
                                                Container {
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    verticalAlignment: VerticalAlignment.Fill
                                                    layout: DockLayout {}
                                                    Container {
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        layout: StackLayout {
                                                            orientation: LayoutOrientation.LeftToRight
                                                        }
                                                        ImageView {
                                                            imageSource: "asset:///icons/ic_comment.png"
                                                            preferredWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            scalingMethod: ScalingMethod.AspectFit
                                                            verticalAlignment: VerticalAlignment.Center
                                                        }
                                                        Label {
                                                            leftMargin: ui.du(1.0)
                                                            text: "Bình luận"
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                            textStyle.fontWeight: FontWeight.Bold
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: cardRoot.ListItem.view.doComment(ListItemData)
                                                    }
                                                }

                                                // Cam xuc (opens floating 7-reaction tray)
                                                Container {
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    verticalAlignment: VerticalAlignment.Fill
                                                    layout: DockLayout {}
                                                    Container {
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        layout: StackLayout {
                                                            orientation: LayoutOrientation.LeftToRight
                                                        }
                                                        ImageView {
                                                            imageSource: "asset:///icons/ic_react.png"
                                                            preferredWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            scalingMethod: ScalingMethod.AspectFit
                                                            verticalAlignment: VerticalAlignment.Center
                                                        }
                                                        Label {
                                                            leftMargin: ui.du(1.0)
                                                            text: "Cảm xúc"
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                            textStyle.fontWeight: FontWeight.Bold
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: cardRoot.ListItem.view.doReact(ListItemData)
                                                    }
                                                }
                                            }
                                        }
                                    }

                                    // Infinite scroll footer (auto-triggered on scroll end, tap to retry)
                                    Container {
                                        visible: ListItemData ? !!ListItemData.isMore : false
                                        minWidth: 1440
                                        preferredWidth: 1440
                                        maxWidth: 1440
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        leftPadding: ui.du(3.0)
                                        rightPadding: ui.du(3.0)
                                        topPadding: ui.du(1.8)
                                        bottomPadding: ui.du(2.6)
                                        background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                                        layout: DockLayout {}

                                        Container {
                                            minWidth: 1320
                                            preferredWidth: 1360
                                            horizontalAlignment: HorizontalAlignment.Center
                                            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                            topPadding: ui.du(1.9)
                                            bottomPadding: ui.du(1.9)
                                            layout: DockLayout {}
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Center
                                                verticalAlignment: VerticalAlignment.Center
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }
                                                ActivityIndicator {
                                                    visible: ListItemData ? !!ListItemData.moreLoading : false
                                                    running: ListItemData ? !!ListItemData.moreLoading : false
                                                    preferredWidth: ui.du(4.2)
                                                    preferredHeight: ui.du(4.2)
                                                    rightMargin: ui.du(1.2)
                                                    verticalAlignment: VerticalAlignment.Center
                                                }
                                                Label {
                                                    text: (ListItemData && ListItemData.moreLabel) ? ListItemData.moreLabel : "Đang tải thêm..."
                                                    verticalAlignment: VerticalAlignment.Center
                                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                            }
                                            gestureHandlers: TapHandler {
                                                onTapped: cardRoot.ListItem.view.doMore()
                                            }
                                        }
                                    }
                                }
                            }
                        ]
                    }
                }

                // ===== TAB 2: REELS (Full-screen vertical swipe like iPhone Facebook) =====
                Container {
                    visible: nav.tab === "videos"
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    horizontalAlignment: HorizontalAlignment.Fill
                    verticalAlignment: VerticalAlignment.Fill
                    background: Color.Black
                    layout: DockLayout {}
                    attachedObjects: [
                        LayoutUpdateHandler {
                            id: reelsViewportLayout
                            onLayoutFrameChanged: {
                                if (layoutFrame.height > 200) {
                                    var h = Math.round(layoutFrame.height)
                                    if (h !== nav.reelsCardH) nav.reelsCardH = h
                                }
                            }
                        }
                    ]

                    // Loading state
                    Container {
                        visible: nav.videosLoading && nav.videosCount === 0
                        horizontalAlignment: HorizontalAlignment.Fill
                        verticalAlignment: VerticalAlignment.Fill
                        background: Color.Black
                        layout: DockLayout {}
                        Container {
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            ActivityIndicator {
                                running: nav.videosLoading && nav.videosCount === 0
                                preferredWidth: ui.du(7.2)
                                preferredHeight: ui.du(7.2)
                                horizontalAlignment: HorizontalAlignment.Center
                            }
                            Label {
                                topMargin: ui.du(1.6)
                                text: "Đang đồng bộ " + nav.reelsBatchSize + " Reels..."
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.color: Color.create("#E4E6EB")
                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                    }

                    // Empty / error state
                    Container {
                        visible: !nav.videosLoading && nav.videosCount === 0 && (nav.videosError.length > 0 || nav.videosLoaded)
                        horizontalAlignment: HorizontalAlignment.Fill
                        verticalAlignment: VerticalAlignment.Fill
                        background: Color.Black
                        leftPadding: ui.du(4.2)
                        rightPadding: ui.du(4.2)
                        layout: DockLayout {}
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            verticalAlignment: VerticalAlignment.Center
                            Label {
                                multiline: true
                                horizontalAlignment: HorizontalAlignment.Fill
                                textStyle.textAlign: TextAlign.Center
                                text: nav.videosError.length > 0 ? nav.videosError : "Chưa có Reels sẵn sàng."
                                textStyle.color: nav.videosError.length > 0 ? Color.create("#FF6B6B") : Color.create("#E4E6EB")
                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            Container {
                                topMargin: ui.du(2.4)
                                horizontalAlignment: HorizontalAlignment.Center
                                background: Color.create("#0866FF")
                                leftPadding: ui.du(3.4)
                                rightPadding: ui.du(3.4)
                                topPadding: ui.du(1.4)
                                bottomPadding: ui.du(1.4)
                                Label {
                                    text: "Tải lại Reels"
                                    textStyle.color: Color.White
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: nav.loadVideos(true, false, false, false)
                                }
                            }
                        }
                    }

                    // Vertical single-item snapping Reels pager
                    ListView {
                        id: videoList
                        visible: nav.videosCount > 0
                        scrollRole: (nav.loggedIn && nav.pageDepth === 0 && nav.tab === "videos" && nav.videosCount > 0) ? ScrollRole.Main : ScrollRole.None
                        horizontalAlignment: HorizontalAlignment.Fill
                        verticalAlignment: VerticalAlignment.Fill
                        snapMode: SnapMode.LeadingEdge
                        flickMode: FlickMode.SingleItem
                        layout: StackListLayout {
                            orientation: LayoutOrientation.TopToBottom
                        }
                        dataModel: videoModel

                        property int cardHeight: nav.reelsCardH
                        property int totalReels: nav.videosCount
                        property int batchTarget: nav.reelsBatchSize

                        function doPlay(item, q) {
                            nav.playOrHydrateReel(item, q)
                        }
                        function doLike(item) {
                            nav.quickToggleLike(item)
                        }
                        function doReact(item) {
                            nav.openReactionPicker(item)
                        }
                        function doComment(item) {
                            nav.openPostDetail(item)
                        }
                        function doOpenAuthor(item) {
                            nav.openAuthorProfile(item)
                        }
                        function doMore() {
                            nav.triggerManualMore("videos")
                        }
                        function doBackToTop() {
                            nav.stopReelInline(false)
                            nav.reelAutoSuppressKey = ""
                            nav.videosCurIdx = 0
                            try { videoList.scrollToPosition(ScrollPosition.Beginning, ScrollAnimation.Smooth) } catch (es) {}
                        }
                        function fmtCnt(n) {
                            return nav.formatShortCount(n)
                        }
                        function noteRowBound(idx) {
                            nav.onStreamRowBound("videos", idx)
                        }

                        attachedObjects: [
                            ListScrollStateHandler {
                                id: videoScroll
                                onScrollingChanged: {
                                    nav.onListScrolling("videos", scrolling, videoScroll)
                                }
                                onAtBeginningChanged: {
                                    if (!atBeginning) {
                                        nav.onListLeftTop("videos", videoScroll)
                                    } else {
                                        var prevReelIdx = nav.videosCurIdx
                                        nav.videosCurIdx = 0
                                        if (prevReelIdx !== 0) {
                                            nav.reelAutoSuppressKey = ""
                                            if (nav.reelOverlayOpen && (new Date()).getTime() - nav.reelLastSwipeMs >= 350) {
                                                nav.stopReelInline(false)
                                            }
                                            nav.syncReelHudMeta()
                                            if (!nav.videosScrolling) nav.scheduleReelAutoPlay()
                                        }
                                    }
                                }
                                onAtEndChanged: {
                                    if (atEnd) nav.maybeAutoLoad("videos")
                                }
                            }
                        ]

                        listItemComponents: [
                            ListItemComponent {
                                type: ""
                                Container {
                                    id: reelRoot
                                    minWidth: 1440
                                    preferredWidth: 1440
                                    maxWidth: 1440
                                    minHeight: cardH
                                    preferredHeight: cardH
                                    maxHeight: cardH
                                    property int cardH: (reelRoot.ListItem.view && reelRoot.ListItem.view.cardHeight > 200) ? reelRoot.ListItem.view.cardHeight : 1280
                                    property int boundRowIdx: (ListItemData && !ListItemData.isMore && typeof ListItemData.rowIdx === "number") ? ListItemData.rowIdx : -1
                                    onBoundRowIdxChanged: {
                                        if (boundRowIdx >= 0 && reelRoot.ListItem.view) {
                                            reelRoot.ListItem.view.noteRowBound(boundRowIdx)
                                        }
                                    }
                                    background: Color.Black
                                    layout: DockLayout {}

                                    // Full-screen Reel slide
                                    Container {
                                        visible: ListItemData ? !ListItemData.isMore : false
                                        minWidth: 1440
                                        preferredWidth: 1440
                                        maxWidth: 1440
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        verticalAlignment: VerticalAlignment.Fill
                                        background: Color.Black
                                        layout: DockLayout {}

                                        // 1. Video poster canvas (tap anywhere to play)
                                        Container {
                                            horizontalAlignment: HorizontalAlignment.Fill
                                            verticalAlignment: VerticalAlignment.Fill
                                            background: Color.Black
                                            layout: DockLayout {}

                                            ImageView {
                                                visible: ListItemData ? (!!ListItemData.hasImage && ListItemData.imageUri.length > 0) : false
                                                imageSource: (ListItemData && ListItemData.hasImage) ? ListItemData.imageUri : ""
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                verticalAlignment: VerticalAlignment.Fill
                                                scalingMethod: ScalingMethod.AspectFit
                                            }

                                            // Fallback backdrop when poster image is still downloading
                                            Container {
                                                visible: ListItemData ? (!ListItemData.hasImage || ListItemData.imageUri.length === 0) : true
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                verticalAlignment: VerticalAlignment.Fill
                                                background: Color.create("#141517")
                                            }

                                            // Subtle top shade so floating Reels bar stays crisp over bright frames
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                verticalAlignment: VerticalAlignment.Top
                                                preferredHeight: ui.du(9.2)
                                                background: Color.create("#55000000")
                                            }

                                            // Center Play button + crisp dark badge
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Center
                                                verticalAlignment: VerticalAlignment.Center
                                                bottomPadding: ui.du(12.0)
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.TopToBottom
                                                }
                                                ImageView {
                                                    imageSource: "asset:///icons/ic_play_circle.png"
                                                    preferredWidth: ui.du(15.0)
                                                    preferredHeight: ui.du(15.0)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                }
                                                Container {
                                                    topMargin: ui.du(1.4)
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    background: Color.create("#99000000")
                                                    leftPadding: ui.du(2.2)
                                                    rightPadding: ui.du(2.2)
                                                    topPadding: ui.du(0.75)
                                                    bottomPadding: ui.du(0.75)
                                                    Label {
                                                        text: (ListItemData && ListItemData.hasHD) ? "Chạm để phát  ·  HD" : ((ListItemData && ListItemData.hasPlayable) ? "Chạm để phát" : "Chạm để tải & phát")
                                                        textStyle.color: Color.White
                                                        textStyle.fontWeight: FontWeight.Bold
                                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                    }
                                                }
                                            }

                                            gestureHandlers: TapHandler {
                                                onTapped: {
                                                    if (ListItemData && reelRoot.ListItem.view) {
                                                        reelRoot.ListItem.view.doPlay(ListItemData, "sd")
                                                    }
                                                }
                                            }
                                        }

                                        // 2. Bottom dark overlay: author, caption, and vertical swipe cue
                                        Container {
                                            horizontalAlignment: HorizontalAlignment.Fill
                                            verticalAlignment: VerticalAlignment.Bottom
                                            background: Color.create("#99000000")
                                            leftPadding: ui.du(2.6)
                                            rightPadding: ui.du(15.0)
                                            topPadding: ui.du(2.0)
                                            bottomPadding: ui.du(2.4)
                                            layout: StackLayout {
                                                orientation: LayoutOrientation.TopToBottom
                                            }

                                            // Author row -> opens ProfilePage
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                bottomPadding: ui.du(0.8)
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }
                                                Container {
                                                    preferredWidth: ui.du(6.8)
                                                    preferredHeight: ui.du(6.8)
                                                    minWidth: ui.du(6.8)
                                                    minHeight: ui.du(6.8)
                                                    verticalAlignment: VerticalAlignment.Center
                                                    layout: DockLayout {}
                                                    ImageView {
                                                        visible: ListItemData ? (!!ListItemData.hasAvatar && ListItemData.avatarUri.length > 0) : false
                                                        imageSource: (ListItemData && ListItemData.hasAvatar) ? ListItemData.avatarUri : ""
                                                        preferredWidth: ui.du(6.8)
                                                        preferredHeight: ui.du(6.8)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                    }
                                                    ImageView {
                                                        visible: ListItemData ? (!ListItemData.hasAvatar || ListItemData.avatarUri.length === 0) : true
                                                        imageSource: (ListItemData && ListItemData.avatarFallback) ? ListItemData.avatarFallback : "asset:///icons/av_0.png"
                                                        preferredWidth: ui.du(6.8)
                                                        preferredHeight: ui.du(6.8)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                    }
                                                    Label {
                                                        visible: ListItemData ? (!ListItemData.hasAvatar || ListItemData.avatarUri.length === 0) : true
                                                        text: (ListItemData && ListItemData.initial) ? ListItemData.initial : "R"
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        textStyle.color: Color.White
                                                        textStyle.fontWeight: FontWeight.Bold
                                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                    }
                                                }
                                                Container {
                                                    leftPadding: ui.du(1.6)
                                                    verticalAlignment: VerticalAlignment.Center
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    Label {
                                                        text: (ListItemData && ListItemData.authorName) ? ListItemData.authorName : "Reels Facebook"
                                                        bottomMargin: 0
                                                        textStyle.color: Color.White
                                                        textStyle.fontWeight: FontWeight.Bold
                                                        textStyle.base: SystemDefaults.TextStyles.BodyText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                    }
                                                    Label {
                                                        visible: ListItemData ? (!!ListItemData.hasMeta || (!!ListItemData.groupName && ListItemData.groupName.length > 0)) : false
                                                        topMargin: ui.du(0.2)
                                                        text: ListItemData ? ((ListItemData.groupName && ListItemData.groupName.length > 0) ? (ListItemData.groupName + (ListItemData.metaLine ? ("  ·  " + ListItemData.metaLine) : "")) : ListItemData.metaLine) : ""
                                                        textStyle.color: Color.create("#D0D2D6")
                                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                    }
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: {
                                                        if (ListItemData && reelRoot.ListItem.view) {
                                                            reelRoot.ListItem.view.doOpenAuthor(ListItemData)
                                                        }
                                                    }
                                                }
                                            }

                                            // Caption preview (tap opens PostDetailPage for full text & comments)
                                            Label {
                                                visible: ListItemData ? (!!ListItemData.text && ListItemData.text.length > 0) : false
                                                topMargin: ui.du(0.4)
                                                multiline: true
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                text: (ListItemData && ListItemData.text) ? (ListItemData.text.length > 140 ? (ListItemData.text.substring(0, 140) + "...") : ListItemData.text) : ""
                                                textStyle.color: Color.create("#F2F3F5")
                                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                gestureHandlers: TapHandler {
                                                    onTapped: {
                                                        if (ListItemData && reelRoot.ListItem.view) {
                                                            reelRoot.ListItem.view.doComment(ListItemData)
                                                        }
                                                    }
                                                }
                                            }

                                            // Enlarged tap strip showing stats + vertical swipe hint
                                            Container {
                                                topPadding: ui.du(1.1)
                                                bottomPadding: ui.du(0.4)
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                Label {
                                                    text: (ListItemData && ListItemData.hasStats) ? (ListItemData.statsLine + "  ·  ↑ Vuốt dọc") : "↑ Vuốt dọc để chuyển Reel"
                                                    textStyle.color: Color.create("#C7CACF")
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: {
                                                        if (ListItemData && reelRoot.ListItem.view) {
                                                            reelRoot.ListItem.view.doComment(ListItemData)
                                                        }
                                                    }
                                                }
                                            }
                                        }

                                        // 3. Right-side iPhone Reels floating vertical action rail
                                        Container {
                                            horizontalAlignment: HorizontalAlignment.Right
                                            verticalAlignment: VerticalAlignment.Bottom
                                            rightMargin: ui.du(1.8)
                                            bottomMargin: ui.du(3.0)
                                            leftPadding: ui.du(0.8)
                                            rightPadding: ui.du(0.8)
                                            topPadding: ui.du(1.0)
                                            bottomPadding: ui.du(1.0)
                                            background: Color.create("#59000000")
                                            layout: StackLayout {
                                                orientation: LayoutOrientation.TopToBottom
                                            }

                                            // Thich
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Center
                                                minWidth: ui.du(11.0)
                                                topPadding: ui.du(0.8)
                                                bottomPadding: ui.du(1.0)
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.TopToBottom
                                                }
                                                Container {
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    preferredWidth: ui.du(7.4)
                                                    preferredHeight: ui.du(7.4)
                                                    background: (ListItemData && ListItemData.viewerLiked) ? Color.create("#E6E7F3FF") : Color.create("#E6F0F2F5")
                                                    layout: DockLayout {}
                                                    ImageView {
                                                        imageSource: (ListItemData && ListItemData.rxIcon) ? ListItemData.rxIcon : "asset:///icons/ic_like.png"
                                                        preferredWidth: ui.du(4.6)
                                                        preferredHeight: ui.du(4.6)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                }
                                                Label {
                                                    topMargin: ui.du(0.5)
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    text: (ListItemData && ListItemData.reactions > 0 && reelRoot.ListItem.view) ? reelRoot.ListItem.view.fmtCnt(ListItemData.reactions) : "Thích"
                                                    textStyle.color: (ListItemData && ListItemData.viewerLiked) ? Color.create("#4599FF") : Color.White
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: {
                                                        if (ListItemData && reelRoot.ListItem.view) {
                                                            reelRoot.ListItem.view.doLike(ListItemData)
                                                        }
                                                    }
                                                }
                                            }

                                            // Binh luan (generous tap target)
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Center
                                                minWidth: ui.du(11.0)
                                                topPadding: ui.du(1.0)
                                                bottomPadding: ui.du(1.0)
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.TopToBottom
                                                }
                                                Container {
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    preferredWidth: ui.du(7.4)
                                                    preferredHeight: ui.du(7.4)
                                                    background: Color.create("#E6F0F2F5")
                                                    layout: DockLayout {}
                                                    ImageView {
                                                        imageSource: "asset:///icons/ic_comment.png"
                                                        preferredWidth: ui.du(4.6)
                                                        preferredHeight: ui.du(4.6)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                }
                                                Label {
                                                    topMargin: ui.du(0.5)
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    text: (ListItemData && ListItemData.comments > 0 && reelRoot.ListItem.view) ? reelRoot.ListItem.view.fmtCnt(ListItemData.comments) : "B.luận"
                                                    textStyle.color: Color.White
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: {
                                                        if (ListItemData && reelRoot.ListItem.view) {
                                                            reelRoot.ListItem.view.doComment(ListItemData)
                                                        }
                                                    }
                                                }
                                            }

                                            // Cam xuc
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Center
                                                minWidth: ui.du(11.0)
                                                topPadding: ui.du(1.0)
                                                bottomPadding: ui.du(1.0)
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.TopToBottom
                                                }
                                                Container {
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    preferredWidth: ui.du(7.4)
                                                    preferredHeight: ui.du(7.4)
                                                    background: Color.create("#E6F0F2F5")
                                                    layout: DockLayout {}
                                                    ImageView {
                                                        imageSource: "asset:///icons/ic_react.png"
                                                        preferredWidth: ui.du(4.5)
                                                        preferredHeight: ui.du(4.5)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                }
                                                Label {
                                                    topMargin: ui.du(0.5)
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    text: "Cảm xúc"
                                                    textStyle.color: Color.White
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: {
                                                        if (ListItemData && reelRoot.ListItem.view) {
                                                            reelRoot.ListItem.view.doReact(ListItemData)
                                                        }
                                                    }
                                                }
                                            }

                                            // HD quick play badge when HD stream is available
                                            Container {
                                                visible: ListItemData ? !!ListItemData.hasHD : false
                                                horizontalAlignment: HorizontalAlignment.Center
                                                topMargin: ui.du(0.8)
                                                minWidth: ui.du(8.8)
                                                minHeight: ui.du(5.2)
                                                leftPadding: ui.du(1.1)
                                                rightPadding: ui.du(1.1)
                                                topPadding: ui.du(0.65)
                                                bottomPadding: ui.du(0.65)
                                                background: Color.create("#D90866FF")
                                                layout: DockLayout {}
                                                Label {
                                                    text: "HD"
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    verticalAlignment: VerticalAlignment.Center
                                                    textStyle.color: Color.White
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: {
                                                        if (ListItemData && reelRoot.ListItem.view) {
                                                            reelRoot.ListItem.view.doPlay(ListItemData, "hd")
                                                        }
                                                    }
                                                }
                                            }

                                            // Slide index counter pinned cleanly below the rail
                                            Label {
                                                topMargin: ui.du(1.0)
                                                horizontalAlignment: HorizontalAlignment.Center
                                                text: ((ListItemData && typeof ListItemData.rowIdx === "number" && ListItemData.rowIdx >= 0) ? (ListItemData.rowIdx + 1) : 1) + "/" + (reelRoot.ListItem.view ? reelRoot.ListItem.view.totalReels : 0)
                                                textStyle.color: Color.create("#D0D2D6")
                                                textStyle.fontWeight: FontWeight.Bold
                                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                            }
                                        }

                                        // Hairline divider separating consecutive full-screen Reels during swipe
                                        Container {
                                            horizontalAlignment: HorizontalAlignment.Fill
                                            verticalAlignment: VerticalAlignment.Bottom
                                            preferredHeight: 2
                                            background: Color.create("#2C2D2E")
                                        }
                                    }

                                    // Full-screen load-more / return-to-top tail slide
                                    Container {
                                        visible: ListItemData ? !!ListItemData.isMore : false
                                        minWidth: 1440
                                        preferredWidth: 1440
                                        maxWidth: 1440
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        verticalAlignment: VerticalAlignment.Fill
                                        background: Color.Black
                                        leftPadding: ui.du(4.5)
                                        rightPadding: ui.du(4.5)
                                        layout: DockLayout {}
                                        Container {
                                            horizontalAlignment: HorizontalAlignment.Fill
                                            verticalAlignment: VerticalAlignment.Center
                                            layout: StackLayout {
                                                orientation: LayoutOrientation.TopToBottom
                                            }
                                            ActivityIndicator {
                                                visible: ListItemData ? !!ListItemData.moreLoading : false
                                                running: ListItemData ? !!ListItemData.moreLoading : false
                                                preferredWidth: ui.du(7.2)
                                                preferredHeight: ui.du(7.2)
                                                bottomMargin: ui.du(1.8)
                                                horizontalAlignment: HorizontalAlignment.Center
                                            }
                                            Label {
                                                multiline: true
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                textStyle.textAlign: TextAlign.Center
                                                text: (ListItemData && ListItemData.moreLabel) ? ListItemData.moreLabel : "Chạm để tải thêm Reels"
                                                textStyle.color: Color.White
                                                textStyle.fontWeight: FontWeight.Bold
                                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                            }
                                            Container {
                                                visible: ListItemData ? !ListItemData.moreLoading : true
                                                topMargin: ui.du(2.6)
                                                horizontalAlignment: HorizontalAlignment.Center
                                                background: Color.create("#0866FF")
                                                leftPadding: ui.du(3.8)
                                                rightPadding: ui.du(3.8)
                                                topPadding: ui.du(1.6)
                                                bottomPadding: ui.du(1.6)
                                                Label {
                                                    text: "Tải thêm " + (reelRoot.ListItem.view ? reelRoot.ListItem.view.batchTarget : 10) + " Reels"
                                                    textStyle.color: Color.White
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: {
                                                        if (reelRoot.ListItem.view) reelRoot.ListItem.view.doMore()
                                                    }
                                                }
                                            }
                                            Container {
                                                topMargin: ui.du(1.8)
                                                horizontalAlignment: HorizontalAlignment.Center
                                                background: Color.create("#3A3B3C")
                                                leftPadding: ui.du(3.2)
                                                rightPadding: ui.du(3.2)
                                                topPadding: ui.du(1.3)
                                                bottomPadding: ui.du(1.3)
                                                Label {
                                                    text: "↑ Quay về Reel đầu"
                                                    textStyle.color: Color.create("#E4E6EB")
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: {
                                                        if (reelRoot.ListItem.view) reelRoot.ListItem.view.doBackToTop()
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        ]
                    }

                    // Floating translucent top header overlay
                    Container {
                        horizontalAlignment: HorizontalAlignment.Fill
                        verticalAlignment: VerticalAlignment.Top
                        background: Color.create("#66000000")
                        leftPadding: ui.du(2.6)
                        rightPadding: ui.du(2.2)
                        topPadding: ui.du(1.4)
                        bottomPadding: ui.du(1.2)
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        Container {
                            verticalAlignment: VerticalAlignment.Center
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            Label {
                                text: "Reels" + (nav.videosCount > 0 ? ("  ·  " + ((nav.videosCurIdx < nav.videosCount ? nav.videosCurIdx : (nav.videosCount - 1)) + 1) + "/" + nav.videosCount + (nav.videosLoading ? ("  (+" + nav.reelsBatchSize + "...)") : "")) : "")
                                bottomMargin: 0
                                textStyle.color: Color.White
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            Label {
                                visible: nav.videosMeta.length > 0
                                topMargin: 0
                                text: nav.videosMeta
                                textStyle.color: Color.create("#D0D2D6")
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                        Container {
                            verticalAlignment: VerticalAlignment.Center
                            background: Color.create("#99242526")
                            leftPadding: ui.du(2.0)
                            rightPadding: ui.du(2.0)
                            topPadding: ui.du(0.95)
                            bottomPadding: ui.du(0.95)
                            Label {
                                text: nav.videosLoading ? "..." : "Làm mới"
                                textStyle.color: Color.White
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.loadVideos(true, false, false, false)
                            }
                        }
                    }
                }

                // ===== TAB 3: NHOM =====
                Container {
                    visible: nav.tab === "groups"
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    horizontalAlignment: HorizontalAlignment.Fill
                    layout: StackLayout {
                        orientation: LayoutOrientation.TopToBottom
                    }

                    Container {
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(2.4)
                        rightPadding: ui.du(2.2)
                        topPadding: ui.du(1.3)
                        bottomPadding: ui.du(1.0)
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        Label {
                            text: "Nhóm" + (nav.groupPostCount > 0 ? (" (" + nav.groupPostCount + (nav.groupsLoading ? (" +" + nav.batchSize + "...") : "") + ")") : "")
                            verticalAlignment: VerticalAlignment.Center
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        Container {
                            verticalAlignment: VerticalAlignment.Center
                            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                            leftPadding: ui.du(1.9)
                            rightPadding: ui.du(1.9)
                            topPadding: ui.du(0.85)
                            bottomPadding: ui.du(0.85)
                            Label {
                                text: nav.groupsLoading ? "..." : "Làm mới"
                                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.loadGroups(true, false)
                            }
                        }
                    }
                    Container {
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(2.2)
                        rightPadding: ui.du(2.2)
                        bottomPadding: ui.du(1.2)
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            rightMargin: ui.du(1.1)
                            background: nav.groupSubTab === "posts" ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                            topPadding: ui.du(1.05)
                            bottomPadding: ui.du(1.05)
                            layout: DockLayout {}
                            Label {
                                text: "Bài trong nhóm (" + nav.groupPostCount + ")"
                                horizontalAlignment: HorizontalAlignment.Center
                                verticalAlignment: VerticalAlignment.Center
                                textStyle.color: nav.groupSubTab === "posts" ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.groupSubTab = "posts"
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            background: nav.groupSubTab === "list" ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                            topPadding: ui.du(1.05)
                            bottomPadding: ui.du(1.05)
                            layout: DockLayout {}
                            Label {
                                text: "Nhóm của anh (" + nav.groupCount + ")"
                                horizontalAlignment: HorizontalAlignment.Center
                                verticalAlignment: VerticalAlignment.Center
                                textStyle.color: nav.groupSubTab === "list" ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.groupSubTab = "list"
                            }
                        }
                    }
                    Container {
                        background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                        preferredHeight: ui.du(0.7)
                        horizontalAlignment: HorizontalAlignment.Fill
                    }

                    Container {
                        visible: nav.groupsLoading && nav.groupPostCount === 0 && nav.groupCount === 0
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        layout: DockLayout {}
                        Container {
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            ActivityIndicator {
                                running: nav.groupsLoading
                                preferredWidth: ui.du(7.0)
                                preferredHeight: ui.du(7.0)
                                horizontalAlignment: HorizontalAlignment.Center
                            }
                            Label {
                                topMargin: ui.du(1.5)
                                text: "Đang tải Nhóm..."
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                    }
                    Container {
                        visible: !nav.groupsLoading && ((nav.groupSubTab === "posts" && nav.groupPostCount === 0) || (nav.groupSubTab === "list" && nav.groupCount === 0))
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(4)
                        rightPadding: ui.du(4)
                        topPadding: ui.du(5)
                        Label {
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.textAlign: TextAlign.Center
                            text: nav.groupsError.length > 0 ? nav.groupsError : "Chưa có dữ liệu nhóm ở mục này."
                            textStyle.color: nav.groupsError.length > 0 ? (m10.dark ? Color.create("#FF6B6B") : Color.create("#C92A2A")) : (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        Button {
                            topMargin: ui.du(2.0)
                            text: "Thử tải lại"
                            horizontalAlignment: HorizontalAlignment.Center
                            onClicked: nav.loadGroups(true, false)
                        }
                    }

                    ListView {
                        id: groupPostList
                        visible: nav.groupSubTab === "posts" && nav.groupPostCount > 0
                        scrollRole: (nav.loggedIn && nav.pageDepth === 0 && nav.tab === "groups" && nav.groupSubTab === "posts" && nav.groupPostCount > 0) ? ScrollRole.Main : ScrollRole.None
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        horizontalAlignment: HorizontalAlignment.Fill
                        dataModel: groupPostModel

                        function doLike(item) {
                            nav.quickToggleLike(item)
                        }
                        function doReact(item) {
                            nav.openReactionPicker(item)
                        }
                        function doComment(item) {
                            nav.openPostDetail(item)
                        }
                        function doOpenGroup(item) {
                            nav.openGroupFromPost(item)
                        }
                        function doOpenAuthor(item) {
                            nav.openAuthorProfile(item)
                        }
                        function doOpenPhoto(item, idx) {
                            if (item) nav.openPhotoViewerEx(item.imagesJson, item.imagesLocalJson, idx, !!(item.hasVideo || item.hasPlayable), (typeof item.videoSlot === "number") ? item.videoSlot : -1)
                        }
                        function doMore() {
                            nav.triggerManualMore("groups")
                        }
                        function noteRowBound(idx) {
                            nav.onStreamRowBound("groups", idx)
                        }

                        attachedObjects: [
                            ListScrollStateHandler {
                                id: groupPostScroll
                                onScrollingChanged: {
                                    nav.onListScrolling("groups", scrolling, groupPostScroll)
                                }
                                onAtBeginningChanged: {
                                    if (!atBeginning) nav.onListLeftTop("groups", groupPostScroll)
                                }
                                onAtEndChanged: {
                                    if (atEnd) nav.maybeAutoLoad("groups")
                                }
                            }
                        ]

                        onTriggered: {
                            var it = dataModel.data(indexPath)
                            if (!it) return
                            if (it.isMore) nav.triggerManualMore("groups")
                        }
                        listItemComponents: [
                            ListItemComponent {
                                type: ""
                                Container {
                                    id: cardRoot
                                    minWidth: 1440
                                    preferredWidth: 1440
                                    maxWidth: 1440
                                    property int boundRowIdx: (ListItemData && !ListItemData.isMore && typeof ListItemData.rowIdx === "number") ? ListItemData.rowIdx : -1
                                    onBoundRowIdxChanged: {
                                        if (boundRowIdx >= 0 && cardRoot.ListItem.view) {
                                            cardRoot.ListItem.view.noteRowBound(boundRowIdx)
                                        }
                                    }
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))

                                    // Regular Facebook post card
                                    Container {
                                        visible: ListItemData ? !ListItemData.isMore : false
                                        minWidth: 1440
                                        preferredWidth: 1440
                                        maxWidth: 1440
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                                        bottomPadding: ui.du(1.1)

                                        Container {
                                            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                            horizontalAlignment: HorizontalAlignment.Fill
                                            topPadding: ui.du(1.9)

                                            // Author header
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                leftPadding: ui.du(2.4)
                                                rightPadding: ui.du(2.4)
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }

                                                // Circular avatar (real pre-masked JPEG or colored circle PNG + initial)
                                                Container {
                                                    preferredWidth: ui.du(7.4)
                                                    preferredHeight: ui.du(7.4)
                                                    minWidth: ui.du(7.4)
                                                    minHeight: ui.du(7.4)
                                                    verticalAlignment: VerticalAlignment.Top
                                                    layout: DockLayout {}

                                                    ImageView {
                                                        visible: ListItemData ? !!ListItemData.hasAvatar : false
                                                        imageSource: (ListItemData && ListItemData.hasAvatar) ? ListItemData.avatarUri : ""
                                                        preferredWidth: ui.du(7.4)
                                                        preferredHeight: ui.du(7.4)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    ImageView {
                                                        visible: ListItemData ? !ListItemData.hasAvatar : true
                                                        imageSource: (ListItemData && ListItemData.avatarFallback) ? ListItemData.avatarFallback : "asset:///icons/av_0.png"
                                                        preferredWidth: ui.du(7.4)
                                                        preferredHeight: ui.du(7.4)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    Label {
                                                        visible: ListItemData ? !ListItemData.hasAvatar : true
                                                        text: (ListItemData && ListItemData.initial) ? ListItemData.initial : "F"
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        textStyle.color: Color.White
                                                        textStyle.fontWeight: FontWeight.Bold
                                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: cardRoot.ListItem.view.doOpenAuthor(ListItemData)
                                                    }
                                                }

                                                Container {
                                                    leftMargin: ui.du(1.6)
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    verticalAlignment: VerticalAlignment.Center

                                                    Label {
                                                        multiline: true
                                                        horizontalAlignment: HorizontalAlignment.Fill
                                                        bottomMargin: 0
                                                        text: ListItemData ? (ListItemData.headerTitle ? ListItemData.headerTitle : ListItemData.authorLine) : ""
                                                        textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                                        textStyle.fontWeight: FontWeight.Bold
                                                        textStyle.base: SystemDefaults.TextStyles.BodyText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        gestureHandlers: TapHandler {
                                                            onTapped: {
                                                                if (ListItemData && ListItemData.hasGroupHeader && ListItemData.groupUrl && ListItemData.groupUrl.length > 0) {
                                                                    cardRoot.ListItem.view.doOpenGroup(ListItemData)
                                                                } else {
                                                                    cardRoot.ListItem.view.doOpenAuthor(ListItemData)
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Container {
                                                        visible: ListItemData ? ((ListItemData.headerSub && ListItemData.headerSub.length > 0) || !!ListItemData.hasMeta) : false
                                                        topMargin: ui.du(0.25)
                                                        horizontalAlignment: HorizontalAlignment.Fill
                                                        layout: StackLayout {
                                                            orientation: LayoutOrientation.LeftToRight
                                                        }
                                                        Label {
                                                            multiline: true
                                                            topMargin: 0
                                                            bottomMargin: 0
                                                            text: ListItemData ? (ListItemData.headerSub ? ListItemData.headerSub : ListItemData.metaLine) : ""
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                        ImageView {
                                                            leftMargin: ui.du(0.7)
                                                            imageSource: "asset:///icons/ic_globe.png"
                                                            preferredWidth: ui.du((m10.fs && m10.fs >= 130) ? 3.5 : ((m10.fs && m10.fs >= 115) ? 3.2 : 2.9))
                                                            preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 3.5 : ((m10.fs && m10.fs >= 115) ? 3.2 : 2.9))
                                                            minWidth: ui.du((m10.fs && m10.fs >= 130) ? 3.5 : ((m10.fs && m10.fs >= 115) ? 3.2 : 2.9))
                                                            minHeight: ui.du((m10.fs && m10.fs >= 130) ? 3.5 : ((m10.fs && m10.fs >= 115) ? 3.2 : 2.9))
                                                            scalingMethod: ScalingMethod.AspectFit
                                                            verticalAlignment: VerticalAlignment.Center
                                                        }
                                                        gestureHandlers: TapHandler {
                                                            onTapped: cardRoot.ListItem.view.doOpenAuthor(ListItemData)
                                                        }
                                                    }
                                                }
                                            }

                                            // Post body text
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                leftPadding: ui.du(2.4)
                                                rightPadding: ui.du(2.4)
                                                topPadding: ui.du(1.3)
                                                Label {
                                                    multiline: true
                                                    horizontalAlignment: HorizontalAlignment.Fill
                                                    text: ListItemData ? ListItemData.text : ""
                                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                            }

                                            // Single photo (or video cover with play icon)
                                            Container {
                                                visible: ListItemData ? (!!ListItemData.hasImage && !ListItemData.hasImage2) : false
                                                topMargin: ui.du(1.4)
                                                background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                layout: DockLayout {}
                                                ImageView {
                                                    imageSource: (ListItemData && ListItemData.hasImage) ? ListItemData.imageUri : ""
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    verticalAlignment: VerticalAlignment.Center
                                                    preferredWidth: 1440
                                                    maxWidth: 1440
                                                    maxHeight: ui.du(58)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                }
                                                ImageView {
                                                    visible: ListItemData ? (!!ListItemData.hasPlayable || !!ListItemData.hasVideo) : false
                                                    imageSource: "asset:///icons/ic_play_circle.png"
                                                    preferredWidth: ui.du(13.0)
                                                    preferredHeight: ui.du(13.0)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    verticalAlignment: VerticalAlignment.Center
                                                }
                                                Container {
                                                    visible: ListItemData ? !!ListItemData.hasExtraPhotos : false
                                                    horizontalAlignment: HorizontalAlignment.Right
                                                    verticalAlignment: VerticalAlignment.Bottom
                                                    rightMargin: ui.du(1.8)
                                                    bottomMargin: ui.du(1.6)
                                                    background: Color.create("#B8000000")
                                                    leftPadding: ui.du(1.6)
                                                    rightPadding: ui.du(1.6)
                                                    topPadding: ui.du(0.6)
                                                    bottomPadding: ui.du(0.6)
                                                    Label {
                                                        text: ListItemData ? ListItemData.extraPhotosText : ""
                                                        textStyle.color: Color.White
                                                        textStyle.fontWeight: FontWeight.Bold
                                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                    }
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: {
                                                        if (ListItemData && (ListItemData.hasPlayable || ListItemData.hasVideo)) {
                                                            cardRoot.ListItem.view.doComment(ListItemData)
                                                        } else {
                                                            cardRoot.ListItem.view.doOpenPhoto(ListItemData, 0)
                                                        }
                                                    }
                                                }
                                            }

                                            // Two-column multi-photo preview grid with +N badge
                                            Container {
                                                visible: ListItemData ? (!!ListItemData.hasImage && !!ListItemData.hasImage2) : false
                                                topMargin: ui.du(1.4)
                                                preferredWidth: 1440
                                                preferredHeight: ui.du(38)
                                                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }
                                                Container {
                                                    preferredWidth: 717
                                                    preferredHeight: ui.du(38)
                                                    rightMargin: 6
                                                    background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
                                                    layout: DockLayout {}
                                                    ImageView {
                                                        imageSource: (ListItemData && ListItemData.hasImage) ? ListItemData.imageUri : ""
                                                        preferredWidth: 717
                                                        preferredHeight: ui.du(38)
                                                        scalingMethod: ScalingMethod.AspectFill
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    ImageView {
                                                        visible: ListItemData ? ((!!ListItemData.hasVideo || !!ListItemData.hasPlayable) && ListItemData.videoSlot === 0) : false
                                                        imageSource: "asset:///icons/ic_play_circle.png"
                                                        preferredWidth: ui.du(10.5)
                                                        preferredHeight: ui.du(10.5)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: {
                                                            if (ListItemData && (ListItemData.hasVideo || ListItemData.hasPlayable) && ListItemData.videoSlot === 0) {
                                                                cardRoot.ListItem.view.doComment(ListItemData)
                                                            } else {
                                                                cardRoot.ListItem.view.doOpenPhoto(ListItemData, 0)
                                                            }
                                                        }
                                                    }
                                                }
                                                Container {
                                                    preferredWidth: 717
                                                    preferredHeight: ui.du(38)
                                                    background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
                                                    layout: DockLayout {}
                                                    ImageView {
                                                        imageSource: (ListItemData && ListItemData.hasImage2) ? ListItemData.image2Uri : ""
                                                        preferredWidth: 717
                                                        preferredHeight: ui.du(38)
                                                        scalingMethod: ScalingMethod.AspectFill
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    ImageView {
                                                        visible: ListItemData ? ((!!ListItemData.hasVideo || !!ListItemData.hasPlayable) && ListItemData.videoSlot === 1 && !ListItemData.hasExtraPhotos) : false
                                                        imageSource: "asset:///icons/ic_play_circle.png"
                                                        preferredWidth: ui.du(10.5)
                                                        preferredHeight: ui.du(10.5)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    Container {
                                                        visible: ListItemData ? !!ListItemData.hasExtraPhotos : false
                                                        horizontalAlignment: HorizontalAlignment.Fill
                                                        verticalAlignment: VerticalAlignment.Fill
                                                        background: Color.create("#88000000")
                                                        layout: DockLayout {}
                                                        Label {
                                                            text: ListItemData ? ListItemData.extraPhotosText : ""
                                                            horizontalAlignment: HorizontalAlignment.Center
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: Color.White
                                                            textStyle.fontWeight: FontWeight.Bold
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: {
                                                            if (ListItemData && (ListItemData.hasVideo || ListItemData.hasPlayable) && ListItemData.videoSlot === 1) {
                                                                cardRoot.ListItem.view.doComment(ListItemData)
                                                            } else {
                                                                cardRoot.ListItem.view.doOpenPhoto(ListItemData, 1)
                                                            }
                                                        }
                                                    }
                                                }
                                            }

                                            // Playable video strip when thumbnail is absent or as clear CTA
                                            Container {
                                                visible: ListItemData ? ((!!ListItemData.hasPlayable || !!ListItemData.hasVideo) && (!ListItemData.hasImage || !!ListItemData.hasImage2 || !!ListItemData.hasExtraPhotos)) : false
                                                topMargin: ui.du(1.2)
                                                leftMargin: ui.du(2.4)
                                                rightMargin: ui.du(2.4)
                                                background: (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF"))
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                topPadding: ui.du(1.1)
                                                bottomPadding: ui.du(1.1)
                                                layout: DockLayout {}
                                                Label {
                                                    text: (ListItemData && ListItemData.hasHD) ? "▶ Bài có video HD — chạm để mở & phát" : ((ListItemData && ListItemData.videoSlot >= 2) ? ("▶ Bài có video (mục " + (ListItemData.videoSlot + 1) + ") — chạm để mở & phát") : "▶ Bài có video — chạm để mở & phát")
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: cardRoot.ListItem.view.doComment(ListItemData)
                                                }
                                            }

                                            // Stats row (reaction icon + counts)
                                            Container {
                                                visible: ListItemData ? !!ListItemData.hasStats : false
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                leftPadding: ui.du(2.4)
                                                rightPadding: ui.du(2.4)
                                                topPadding: ui.du(2.0)
                                                bottomPadding: ui.du(1.9)
                                                minHeight: ui.du(7.2)
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }
                                                ImageView {
                                                    visible: ListItemData ? !!ListItemData.hasStatsRx : false
                                                    imageSource: (ListItemData && ListItemData.statsRxIcon) ? ListItemData.statsRxIcon : "asset:///icons/rx_1.png"
                                                    preferredWidth: ui.du(4.0)
                                                    preferredHeight: ui.du(4.0)
                                                    rightMargin: ui.du(1.0)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                    verticalAlignment: VerticalAlignment.Center
                                                }
                                                Label {
                                                    text: ListItemData ? ListItemData.statsLine : ""
                                                    verticalAlignment: VerticalAlignment.Center
                                                    textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: cardRoot.ListItem.view.doComment(ListItemData)
                                                }
                                            }

                                            Container {
                                                topMargin: ui.du(1.1)
                                                leftMargin: ui.du(2.4)
                                                rightMargin: ui.du(2.4)
                                                background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                                                preferredHeight: 1
                                                horizontalAlignment: HorizontalAlignment.Fill
                                            }

                                            // 3-button interactive action bar (Thich / Binh luan / Cam xuc)
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 10.8 : ((m10.fs && m10.fs >= 125) ? 10.0 : ((m10.fs && m10.fs >= 110) ? 9.3 : 8.6)))
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }

                                                // Thich (tap toggles like; long-press opens 7-reaction tray)
                                                Container {
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    verticalAlignment: VerticalAlignment.Fill
                                                    layout: DockLayout {}
                                                    Container {
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        layout: StackLayout {
                                                            orientation: LayoutOrientation.LeftToRight
                                                        }
                                                        ImageView {
                                                            imageSource: (ListItemData && ListItemData.rxIcon) ? ListItemData.rxIcon : "asset:///icons/ic_like.png"
                                                            preferredWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            scalingMethod: ScalingMethod.AspectFit
                                                            verticalAlignment: VerticalAlignment.Center
                                                        }
                                                        Label {
                                                            leftMargin: ui.du(1.0)
                                                            text: (ListItemData && ListItemData.rxLabel) ? ListItemData.rxLabel : "Thích"
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: Color.create((ListItemData && ListItemData.rxColor && ListItemData.rxColor.length === 7 && ListItemData.rxColor.toUpperCase() !== "#65676B") ? ((m10.dark && ListItemData.rxColor.toUpperCase() === "#0866FF") ? "#4599FF" : ListItemData.rxColor) : (m10.dark ? "#B0B3B8" : "#65676B"))
                                                            textStyle.fontWeight: FontWeight.Bold
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                    }
                                                    gestureHandlers: [
                                                        TapHandler {
                                                            onTapped: cardRoot.ListItem.view.doLike(ListItemData)
                                                        },
                                                        LongPressHandler {
                                                            onLongPressed: cardRoot.ListItem.view.doReact(ListItemData)
                                                        }
                                                    ]
                                                }

                                                // Binh luan (opens PostDetailPage)
                                                Container {
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    verticalAlignment: VerticalAlignment.Fill
                                                    layout: DockLayout {}
                                                    Container {
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        layout: StackLayout {
                                                            orientation: LayoutOrientation.LeftToRight
                                                        }
                                                        ImageView {
                                                            imageSource: "asset:///icons/ic_comment.png"
                                                            preferredWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            scalingMethod: ScalingMethod.AspectFit
                                                            verticalAlignment: VerticalAlignment.Center
                                                        }
                                                        Label {
                                                            leftMargin: ui.du(1.0)
                                                            text: "Bình luận"
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                            textStyle.fontWeight: FontWeight.Bold
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: cardRoot.ListItem.view.doComment(ListItemData)
                                                    }
                                                }

                                                // Cam xuc (opens floating 7-reaction tray)
                                                Container {
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    verticalAlignment: VerticalAlignment.Fill
                                                    layout: DockLayout {}
                                                    Container {
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        layout: StackLayout {
                                                            orientation: LayoutOrientation.LeftToRight
                                                        }
                                                        ImageView {
                                                            imageSource: "asset:///icons/ic_react.png"
                                                            preferredWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            scalingMethod: ScalingMethod.AspectFit
                                                            verticalAlignment: VerticalAlignment.Center
                                                        }
                                                        Label {
                                                            leftMargin: ui.du(1.0)
                                                            text: "Cảm xúc"
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                            textStyle.fontWeight: FontWeight.Bold
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: cardRoot.ListItem.view.doReact(ListItemData)
                                                    }
                                                }
                                            }
                                        }
                                    }

                                    // Infinite scroll footer (auto-triggered on scroll end, tap to retry)
                                    Container {
                                        visible: ListItemData ? !!ListItemData.isMore : false
                                        minWidth: 1440
                                        preferredWidth: 1440
                                        maxWidth: 1440
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        leftPadding: ui.du(3.0)
                                        rightPadding: ui.du(3.0)
                                        topPadding: ui.du(1.8)
                                        bottomPadding: ui.du(2.6)
                                        background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                                        layout: DockLayout {}

                                        Container {
                                            minWidth: 1320
                                            preferredWidth: 1360
                                            horizontalAlignment: HorizontalAlignment.Center
                                            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                            topPadding: ui.du(1.9)
                                            bottomPadding: ui.du(1.9)
                                            layout: DockLayout {}
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Center
                                                verticalAlignment: VerticalAlignment.Center
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }
                                                ActivityIndicator {
                                                    visible: ListItemData ? !!ListItemData.moreLoading : false
                                                    running: ListItemData ? !!ListItemData.moreLoading : false
                                                    preferredWidth: ui.du(4.2)
                                                    preferredHeight: ui.du(4.2)
                                                    rightMargin: ui.du(1.2)
                                                    verticalAlignment: VerticalAlignment.Center
                                                }
                                                Label {
                                                    text: (ListItemData && ListItemData.moreLabel) ? ListItemData.moreLabel : "Đang tải thêm..."
                                                    verticalAlignment: VerticalAlignment.Center
                                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                            }
                                            gestureHandlers: TapHandler {
                                                onTapped: cardRoot.ListItem.view.doMore()
                                            }
                                        }
                                    }
                                }
                            }
                        ]
                    }

                    ListView {
                        id: groupList
                        visible: nav.groupSubTab === "list" && nav.groupCount > 0
                        scrollRole: (nav.loggedIn && nav.pageDepth === 0 && nav.tab === "groups" && nav.groupSubTab === "list" && nav.groupCount > 0) ? ScrollRole.Main : ScrollRole.None
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        horizontalAlignment: HorizontalAlignment.Fill
                        dataModel: groupListModel
                        onTriggered: {
                            var g = dataModel.data(indexPath)
                            if (g && g.url) nav.openEntityPage(g.name, g.subtitle, g.url)
                        }
                        listItemComponents: [
                            ListItemComponent {
                                type: ""
                                Container {
                                    minWidth: 1440
                                    preferredWidth: 1440
                                    maxWidth: 1440
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.TopToBottom
                                    }
                                    Container {
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        leftPadding: ui.du(2.4)
                                        rightPadding: ui.du(2.4)
                                        topPadding: ui.du(1.5)
                                        bottomPadding: ui.du(1.5)
                                        layout: StackLayout {
                                            orientation: LayoutOrientation.LeftToRight
                                        }
                                        Container {
                                            preferredWidth: ui.du(7.4)
                                            preferredHeight: ui.du(7.4)
                                            verticalAlignment: VerticalAlignment.Center
                                            layout: DockLayout {}
                                            ImageView {
                                                visible: ListItemData ? !!ListItemData.hasAvatar : false
                                                imageSource: (ListItemData && ListItemData.hasAvatar) ? ListItemData.avatarUri : ""
                                                preferredWidth: ui.du(7.4)
                                                preferredHeight: ui.du(7.4)
                                                scalingMethod: ScalingMethod.AspectFit
                                            }
                                            ImageView {
                                                visible: ListItemData ? !ListItemData.hasAvatar : true
                                                imageSource: (ListItemData && ListItemData.avatarFallback) ? ListItemData.avatarFallback : "asset:///icons/av_2.png"
                                                preferredWidth: ui.du(7.4)
                                                preferredHeight: ui.du(7.4)
                                                scalingMethod: ScalingMethod.AspectFit
                                            }
                                            Label {
                                                visible: ListItemData ? !ListItemData.hasAvatar : true
                                                text: (ListItemData && ListItemData.initial) ? ListItemData.initial : "N"
                                                horizontalAlignment: HorizontalAlignment.Center
                                                verticalAlignment: VerticalAlignment.Center
                                                textStyle.color: Color.White
                                                textStyle.fontWeight: FontWeight.Bold
                                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                            }
                                        }
                                        Container {
                                            leftMargin: ui.du(1.7)
                                            verticalAlignment: VerticalAlignment.Center
                                            layoutProperties: StackLayoutProperties {
                                                spaceQuota: 1
                                            }
                                            Label {
                                                multiline: true
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                text: ListItemData ? ListItemData.name : ""
                                                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                                textStyle.fontWeight: FontWeight.Bold
                                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                            }
                                            Label {
                                                visible: ListItemData ? !!ListItemData.hasSub : false
                                                topMargin: ui.du(0.2)
                                                multiline: true
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                text: ListItemData ? ListItemData.subtitle : ""
                                                textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                            }
                                        }
                                        Label {
                                            leftMargin: ui.du(1.0)
                                            text: "›"
                                            verticalAlignment: VerticalAlignment.Center
                                            textStyle.color: (m10.dark ? Color.create("#9A9DA3") : Color.create("#8A8D91"))
                                            textStyle.base: SystemDefaults.TextStyles.SmallText
                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                        }
                                    }
                                    Container {
                                        leftMargin: ui.du(11.5)
                                        background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                                        preferredHeight: 1
                                        horizontalAlignment: HorizontalAlignment.Fill
                                    }
                                }
                            }
                        ]
                    }
                }

                // ===== TAB 4: THONG BAO =====
                Container {
                    visible: nav.tab === "notifs"
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    horizontalAlignment: HorizontalAlignment.Fill
                    layout: StackLayout {
                        orientation: LayoutOrientation.TopToBottom
                    }

                    Container {
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(2.4)
                        rightPadding: ui.du(2.2)
                        topPadding: ui.du(1.4)
                        bottomPadding: ui.du(1.3)
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        Container {
                            verticalAlignment: VerticalAlignment.Center
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            Label {
                                text: nav.notifUnread > 0 ? ("Thông báo · " + nav.notifUnread + " mới") : "Thông báo"
                                topMargin: 0
                                bottomMargin: 0
                                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            Label {
                                visible: nav.notifsMeta.length > 0
                                text: nav.notifsMeta
                                topMargin: ui.du(0.15)
                                bottomMargin: 0
                                textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                        Container {
                            verticalAlignment: VerticalAlignment.Center
                            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                            leftPadding: ui.du(1.9)
                            rightPadding: ui.du(1.9)
                            topPadding: ui.du(0.85)
                            bottomPadding: ui.du(0.85)
                            Label {
                                text: nav.notifsLoading ? "..." : "Làm mới"
                                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.loadNotifs(true, false)
                            }
                        }
                    }
                    Container {
                        background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                        preferredHeight: 1
                        horizontalAlignment: HorizontalAlignment.Fill
                    }

                    Container {
                        visible: nav.notifsLoading && nav.notifCount === 0
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        layout: DockLayout {}
                        Container {
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            ActivityIndicator {
                                running: nav.notifsLoading
                                preferredWidth: ui.du(7.0)
                                preferredHeight: ui.du(7.0)
                                horizontalAlignment: HorizontalAlignment.Center
                            }
                            Label {
                                topMargin: ui.du(1.5)
                                text: "Đang tải Thông báo..."
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                    }
                    Container {
                        visible: !nav.notifsLoading && nav.notifCount === 0 && (nav.notifsError.length > 0 || nav.notifsLoaded)
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(4)
                        rightPadding: ui.du(4)
                        topPadding: ui.du(5)
                        Label {
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.textAlign: TextAlign.Center
                            text: nav.notifsError.length > 0 ? nav.notifsError : "Chưa có thông báo mới."
                            textStyle.color: nav.notifsError.length > 0 ? (m10.dark ? Color.create("#FF6B6B") : Color.create("#C92A2A")) : (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        Button {
                            topMargin: ui.du(2.0)
                            text: "Thử tải lại"
                            horizontalAlignment: HorizontalAlignment.Center
                            onClicked: nav.loadNotifs(true, false)
                        }
                    }

                    ListView {
                        id: notifList
                        visible: nav.notifCount > 0
                        scrollRole: (nav.loggedIn && nav.pageDepth === 0 && nav.tab === "notifs" && nav.notifCount > 0) ? ScrollRole.Main : ScrollRole.None
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        horizontalAlignment: HorizontalAlignment.Fill
                        dataModel: notifModel

                        function doMore() {
                            nav.triggerManualMore("notifs")
                        }

                        attachedObjects: [
                            ListScrollStateHandler {
                                onAtEndChanged: {
                                    if (atEnd) nav.maybeAutoLoad("notifs")
                                }
                            }
                        ]

                        onTriggered: {
                            var it = dataModel.data(indexPath)
                            if (!it) return
                            if (it.isMore) {
                                nav.triggerManualMore("notifs")
                                return
                            }
                            if (it.canOpen && it.url) {
                                nav.openNotificationItem(it)
                            }
                        }
                        listItemComponents: [
                            ListItemComponent {
                                type: ""
                                Container {
                                    id: ntRoot
                                    minWidth: 1440
                                    preferredWidth: 1440
                                    maxWidth: 1440
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))

                                    Container {
                                        visible: ListItemData ? !ListItemData.isMore : false
                                        minWidth: 1440
                                        preferredWidth: 1440
                                        maxWidth: 1440
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        background: (ListItemData && ListItemData.unread) ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                        layout: StackLayout {
                                            orientation: LayoutOrientation.TopToBottom
                                        }
                                        Container {
                                            horizontalAlignment: HorizontalAlignment.Fill
                                            leftPadding: ui.du(2.2)
                                            rightPadding: ui.du(2.2)
                                            topPadding: ui.du(1.5)
                                            bottomPadding: ui.du(1.5)
                                            layout: StackLayout {
                                                orientation: LayoutOrientation.LeftToRight
                                            }
                                            Container {
                                                preferredWidth: ui.du(7.4)
                                                preferredHeight: ui.du(7.4)
                                                verticalAlignment: VerticalAlignment.Top
                                                layout: DockLayout {}
                                                ImageView {
                                                    visible: ListItemData ? !!ListItemData.hasAvatar : false
                                                    imageSource: (ListItemData && ListItemData.hasAvatar) ? ListItemData.avatarUri : ""
                                                    preferredWidth: ui.du(7.4)
                                                    preferredHeight: ui.du(7.4)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                }
                                                ImageView {
                                                    visible: ListItemData ? !ListItemData.hasAvatar : true
                                                    imageSource: (ListItemData && ListItemData.avatarFallback) ? ListItemData.avatarFallback : "asset:///icons/av_0.png"
                                                    preferredWidth: ui.du(7.4)
                                                    preferredHeight: ui.du(7.4)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                }
                                                Label {
                                                    visible: ListItemData ? !ListItemData.hasAvatar : true
                                                    text: (ListItemData && ListItemData.initial) ? ListItemData.initial : "F"
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    verticalAlignment: VerticalAlignment.Center
                                                    textStyle.color: Color.White
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                            }
                                            Container {
                                                leftMargin: ui.du(1.6)
                                                verticalAlignment: VerticalAlignment.Center
                                                layoutProperties: StackLayoutProperties {
                                                    spaceQuota: 1
                                                }
                                                Label {
                                                    multiline: true
                                                    horizontalAlignment: HorizontalAlignment.Fill
                                                    text: ListItemData ? ListItemData.text : ""
                                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                                    textStyle.fontWeight: (ListItemData && ListItemData.unread) ? FontWeight.Bold : FontWeight.Normal
                                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                Label {
                                                    visible: ListItemData ? !!ListItemData.hasTime : false
                                                    topMargin: ui.du(0.3)
                                                    text: ListItemData ? ListItemData.timeStr : ""
                                                    textStyle.color: (ListItemData && ListItemData.unread) ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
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
                                    }

                                    Container {
                                        visible: ListItemData ? !!ListItemData.isMore : false
                                        minWidth: 1440
                                        preferredWidth: 1440
                                        maxWidth: 1440
                                        leftPadding: ui.du(3.0)
                                        rightPadding: ui.du(3.0)
                                        topPadding: ui.du(1.6)
                                        bottomPadding: ui.du(2.4)
                                        background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                                        layout: DockLayout {}
                                        Container {
                                            minWidth: 1320
                                            preferredWidth: 1360
                                            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                            topPadding: ui.du(1.7)
                                            bottomPadding: ui.du(1.7)
                                            layout: DockLayout {}
                                            Label {
                                                text: (ListItemData && ListItemData.moreLabel) ? ListItemData.moreLabel : "Đang tải thêm..."
                                                horizontalAlignment: HorizontalAlignment.Center
                                                textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                                textStyle.fontWeight: FontWeight.Bold
                                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                            }
                                            gestureHandlers: TapHandler {
                                                onTapped: ntRoot.ListItem.view.doMore()
                                            }
                                        }
                                    }
                                }
                            }
                        ]
                    }
                }

                // ===== TAB 5: TIM KIEM (opened via top-right circular search icon) =====
                Container {
                    visible: nav.tab === "search"
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    horizontalAlignment: HorizontalAlignment.Fill
                    layout: StackLayout {
                        orientation: LayoutOrientation.TopToBottom
                    }

                    Container {
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        preferredHeight: ui.du(9.2)
                        leftPadding: ui.du(1.2)
                        rightPadding: ui.du(1.8)
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        Container {
                            preferredWidth: ui.du(7.4)
                            verticalAlignment: VerticalAlignment.Fill
                            layout: DockLayout {}
                            ImageView {
                                imageSource: "asset:///icons/btn_back.png"
                                preferredWidth: ui.du(5.4)
                                preferredHeight: ui.du(5.4)
                                scalingMethod: ScalingMethod.AspectFit
                                horizontalAlignment: HorizontalAlignment.Center
                                verticalAlignment: VerticalAlignment.Center
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.switchTab("feed")
                            }
                        }
                        TextField {
                            id: searchInput
                            verticalAlignment: VerticalAlignment.Center
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            hintText: "Tìm nhóm, trang, bài viết..."
                            input.submitKey: SubmitKey.Search
                            input.onSubmitted: nav.runSearch(false)
                        }
                        Container {
                            leftMargin: ui.du(1.0)
                            verticalAlignment: VerticalAlignment.Center
                            background: Color.create("#0866FF")
                            leftPadding: ui.du(2.1)
                            rightPadding: ui.du(2.1)
                            topPadding: ui.du(1.3)
                            bottomPadding: ui.du(1.3)
                            Label {
                                text: nav.searchLoading ? "..." : "Tìm"
                                textStyle.color: Color.White
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.runSearch(false)
                            }
                        }
                    }
                    Container {
                        visible: nav.searchRan
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(2.2)
                        rightPadding: ui.du(2.2)
                        bottomPadding: ui.du(1.1)
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            rightMargin: ui.du(1.0)
                            background: nav.searchSubTab === "entities" ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                            topPadding: ui.du(1.0)
                            bottomPadding: ui.du(1.0)
                            layout: DockLayout {}
                            Label {
                                text: "Nhóm & Trang (" + nav.searchEntCount + ")"
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.color: nav.searchSubTab === "entities" ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.searchSubTab = "entities"
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            background: nav.searchSubTab === "posts" ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                            topPadding: ui.du(1.0)
                            bottomPadding: ui.du(1.0)
                            layout: DockLayout {}
                            Label {
                                text: "Bài viết (" + nav.searchPostCount + ")"
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.color: nav.searchSubTab === "posts" ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.searchSubTab = "posts"
                            }
                        }
                    }
                    Container {
                        background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                        preferredHeight: 1
                        horizontalAlignment: HorizontalAlignment.Fill
                    }

                    Container {
                        visible: !nav.searchRan
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(4)
                        rightPadding: ui.du(4)
                        topPadding: ui.du(6)
                        Label {
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.textAlign: TextAlign.Center
                            text: "Nhập tên nhóm, trang hoặc từ khoá bài viết ở ô phía trên rồi bấm Tìm."
                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                    }
                    Container {
                        visible: nav.searchLoading && nav.searchEntCount === 0 && nav.searchPostCount === 0
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        layout: DockLayout {}
                        ActivityIndicator {
                            running: nav.searchLoading
                            preferredWidth: ui.du(7.0)
                            preferredHeight: ui.du(7.0)
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                        }
                    }
                    Container {
                        visible: nav.searchRan && !nav.searchLoading && ((nav.searchSubTab === "entities" && nav.searchEntCount === 0) || (nav.searchSubTab === "posts" && nav.searchPostCount === 0))
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(4)
                        rightPadding: ui.du(4)
                        topPadding: ui.du(5)
                        Label {
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.textAlign: TextAlign.Center
                            text: nav.searchError.length > 0 ? nav.searchError : "Không có kết quả phù hợp ở mục này."
                            textStyle.color: nav.searchError.length > 0 ? (m10.dark ? Color.create("#FF6B6B") : Color.create("#C92A2A")) : (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                    }

                    ListView {
                        id: searchEntList
                        visible: nav.searchSubTab === "entities" && nav.searchEntCount > 0
                        scrollRole: (nav.loggedIn && nav.pageDepth === 0 && nav.tab === "search" && nav.searchSubTab === "entities" && nav.searchEntCount > 0) ? ScrollRole.Main : ScrollRole.None
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        horizontalAlignment: HorizontalAlignment.Fill
                        dataModel: searchEntModel

                        function doMore() {
                            nav.triggerManualMore("search")
                        }

                        attachedObjects: [
                            ListScrollStateHandler {
                                onAtEndChanged: {
                                    if (atEnd) nav.maybeAutoLoad("search")
                                }
                            }
                        ]

                        onTriggered: {
                            var e = dataModel.data(indexPath)
                            if (!e) return
                            if (e.isMore) nav.triggerManualMore("search")
                            else if (e.canOpen) nav.openEntityPage(e.name, e.kind, e.url)
                        }
                        listItemComponents: [
                            ListItemComponent {
                                type: ""
                                Container {
                                    id: entRoot
                                    minWidth: 1440
                                    preferredWidth: 1440
                                    maxWidth: 1440
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))

                                    Container {
                                        visible: ListItemData ? !ListItemData.isMore : false
                                        minWidth: 1440
                                        preferredWidth: 1440
                                        maxWidth: 1440
                                        layout: StackLayout {
                                            orientation: LayoutOrientation.TopToBottom
                                        }
                                        Container {
                                            horizontalAlignment: HorizontalAlignment.Fill
                                            leftPadding: ui.du(2.4)
                                            rightPadding: ui.du(2.4)
                                            topPadding: ui.du(1.5)
                                            bottomPadding: ui.du(1.5)
                                            layout: StackLayout {
                                                orientation: LayoutOrientation.LeftToRight
                                            }
                                            Container {
                                                preferredWidth: ui.du(7.4)
                                                preferredHeight: ui.du(7.4)
                                                verticalAlignment: VerticalAlignment.Center
                                                layout: DockLayout {}
                                                ImageView {
                                                    visible: ListItemData ? !!ListItemData.hasAvatar : false
                                                    imageSource: (ListItemData && ListItemData.hasAvatar) ? ListItemData.avatarUri : ""
                                                    preferredWidth: ui.du(7.4)
                                                    preferredHeight: ui.du(7.4)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                }
                                                ImageView {
                                                    visible: ListItemData ? !ListItemData.hasAvatar : true
                                                    imageSource: (ListItemData && ListItemData.avatarFallback) ? ListItemData.avatarFallback : "asset:///icons/av_4.png"
                                                    preferredWidth: ui.du(7.4)
                                                    preferredHeight: ui.du(7.4)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                }
                                                Label {
                                                    visible: ListItemData ? !ListItemData.hasAvatar : true
                                                    text: (ListItemData && ListItemData.initial) ? ListItemData.initial : "F"
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    verticalAlignment: VerticalAlignment.Center
                                                    textStyle.color: Color.White
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                            }
                                            Container {
                                                leftMargin: ui.du(1.7)
                                                verticalAlignment: VerticalAlignment.Center
                                                layoutProperties: StackLayoutProperties {
                                                    spaceQuota: 1
                                                }
                                                Label {
                                                    multiline: true
                                                    horizontalAlignment: HorizontalAlignment.Fill
                                                    text: ListItemData ? ListItemData.name : ""
                                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                Label {
                                                    topMargin: ui.du(0.2)
                                                    multiline: true
                                                    horizontalAlignment: HorizontalAlignment.Fill
                                                    text: ListItemData ? (ListItemData.kind + (ListItemData.hasSub ? ("  ·  " + ListItemData.subtitle) : "")) : ""
                                                    textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                            }
                                            Label {
                                                visible: ListItemData ? !!ListItemData.canOpen : false
                                                text: "›"
                                                verticalAlignment: VerticalAlignment.Center
                                                textStyle.color: (m10.dark ? Color.create("#9A9DA3") : Color.create("#8A8D91"))
                                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                            }
                                        }
                                        Container {
                                            leftMargin: ui.du(11.5)
                                            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                                            preferredHeight: 1
                                            horizontalAlignment: HorizontalAlignment.Fill
                                        }
                                    }

                                    Container {
                                        visible: ListItemData ? !!ListItemData.isMore : false
                                        minWidth: 1440
                                        preferredWidth: 1440
                                        maxWidth: 1440
                                        leftPadding: ui.du(3.0)
                                        rightPadding: ui.du(3.0)
                                        topPadding: ui.du(1.6)
                                        bottomPadding: ui.du(2.4)
                                        background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                                        layout: DockLayout {}
                                        Container {
                                            minWidth: 1320
                                            preferredWidth: 1360
                                            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                            topPadding: ui.du(1.7)
                                            bottomPadding: ui.du(1.7)
                                            layout: DockLayout {}
                                            Label {
                                                text: (ListItemData && ListItemData.moreLabel) ? ListItemData.moreLabel : "Đang tải thêm..."
                                                horizontalAlignment: HorizontalAlignment.Center
                                                textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                                textStyle.fontWeight: FontWeight.Bold
                                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                            }
                                            gestureHandlers: TapHandler {
                                                onTapped: entRoot.ListItem.view.doMore()
                                            }
                                        }
                                    }
                                }
                            }
                        ]
                    }

                    ListView {
                        id: searchPostList
                        visible: nav.searchSubTab === "posts" && nav.searchPostCount > 0
                        scrollRole: (nav.loggedIn && nav.pageDepth === 0 && nav.tab === "search" && nav.searchSubTab === "posts" && nav.searchPostCount > 0) ? ScrollRole.Main : ScrollRole.None
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        horizontalAlignment: HorizontalAlignment.Fill
                        dataModel: searchPostModel

                        function doLike(item) {
                            nav.quickToggleLike(item)
                        }
                        function doReact(item) {
                            nav.openReactionPicker(item)
                        }
                        function doComment(item) {
                            nav.openPostDetail(item)
                        }
                        function doOpenGroup(item) {
                            nav.openGroupFromPost(item)
                        }
                        function doOpenAuthor(item) {
                            nav.openAuthorProfile(item)
                        }
                        function doOpenPhoto(item, idx) {
                            if (item) nav.openPhotoViewerEx(item.imagesJson, item.imagesLocalJson, idx, !!(item.hasVideo || item.hasPlayable), (typeof item.videoSlot === "number") ? item.videoSlot : -1)
                        }
                        function doMore() {
                            nav.triggerManualMore("search")
                        }
                        function noteRowBound(idx) {
                            nav.onStreamRowBound("search", idx)
                        }

                        attachedObjects: [
                            ListScrollStateHandler {
                                id: searchPostScroll
                                onScrollingChanged: {
                                    nav.onListScrolling("search", scrolling, searchPostScroll)
                                }
                                onAtBeginningChanged: {
                                    if (!atBeginning) nav.onListLeftTop("search", searchPostScroll)
                                }
                                onAtEndChanged: {
                                    if (atEnd) nav.maybeAutoLoad("search")
                                }
                            }
                        ]

                        onTriggered: {
                            var it = dataModel.data(indexPath)
                            if (!it) return
                            if (it.isMore) nav.triggerManualMore("search")
                        }
                        listItemComponents: [
                            ListItemComponent {
                                type: ""
                                Container {
                                    id: cardRoot
                                    minWidth: 1440
                                    preferredWidth: 1440
                                    maxWidth: 1440
                                    property int boundRowIdx: (ListItemData && !ListItemData.isMore && typeof ListItemData.rowIdx === "number") ? ListItemData.rowIdx : -1
                                    onBoundRowIdxChanged: {
                                        if (boundRowIdx >= 0 && cardRoot.ListItem.view) {
                                            cardRoot.ListItem.view.noteRowBound(boundRowIdx)
                                        }
                                    }
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))

                                    // Regular Facebook post card
                                    Container {
                                        visible: ListItemData ? !ListItemData.isMore : false
                                        minWidth: 1440
                                        preferredWidth: 1440
                                        maxWidth: 1440
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                                        bottomPadding: ui.du(1.1)

                                        Container {
                                            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                            horizontalAlignment: HorizontalAlignment.Fill
                                            topPadding: ui.du(1.9)

                                            // Author header
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                leftPadding: ui.du(2.4)
                                                rightPadding: ui.du(2.4)
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }

                                                // Circular avatar (real pre-masked JPEG or colored circle PNG + initial)
                                                Container {
                                                    preferredWidth: ui.du(7.4)
                                                    preferredHeight: ui.du(7.4)
                                                    minWidth: ui.du(7.4)
                                                    minHeight: ui.du(7.4)
                                                    verticalAlignment: VerticalAlignment.Top
                                                    layout: DockLayout {}

                                                    ImageView {
                                                        visible: ListItemData ? !!ListItemData.hasAvatar : false
                                                        imageSource: (ListItemData && ListItemData.hasAvatar) ? ListItemData.avatarUri : ""
                                                        preferredWidth: ui.du(7.4)
                                                        preferredHeight: ui.du(7.4)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    ImageView {
                                                        visible: ListItemData ? !ListItemData.hasAvatar : true
                                                        imageSource: (ListItemData && ListItemData.avatarFallback) ? ListItemData.avatarFallback : "asset:///icons/av_0.png"
                                                        preferredWidth: ui.du(7.4)
                                                        preferredHeight: ui.du(7.4)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    Label {
                                                        visible: ListItemData ? !ListItemData.hasAvatar : true
                                                        text: (ListItemData && ListItemData.initial) ? ListItemData.initial : "F"
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        textStyle.color: Color.White
                                                        textStyle.fontWeight: FontWeight.Bold
                                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: cardRoot.ListItem.view.doOpenAuthor(ListItemData)
                                                    }
                                                }

                                                Container {
                                                    leftMargin: ui.du(1.6)
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    verticalAlignment: VerticalAlignment.Center

                                                    Label {
                                                        multiline: true
                                                        horizontalAlignment: HorizontalAlignment.Fill
                                                        bottomMargin: 0
                                                        text: ListItemData ? (ListItemData.headerTitle ? ListItemData.headerTitle : ListItemData.authorLine) : ""
                                                        textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                                        textStyle.fontWeight: FontWeight.Bold
                                                        textStyle.base: SystemDefaults.TextStyles.BodyText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        gestureHandlers: TapHandler {
                                                            onTapped: {
                                                                if (ListItemData && ListItemData.hasGroupHeader && ListItemData.groupUrl && ListItemData.groupUrl.length > 0) {
                                                                    cardRoot.ListItem.view.doOpenGroup(ListItemData)
                                                                } else {
                                                                    cardRoot.ListItem.view.doOpenAuthor(ListItemData)
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Container {
                                                        visible: ListItemData ? ((ListItemData.headerSub && ListItemData.headerSub.length > 0) || !!ListItemData.hasMeta) : false
                                                        topMargin: ui.du(0.25)
                                                        horizontalAlignment: HorizontalAlignment.Fill
                                                        layout: StackLayout {
                                                            orientation: LayoutOrientation.LeftToRight
                                                        }
                                                        Label {
                                                            multiline: true
                                                            topMargin: 0
                                                            bottomMargin: 0
                                                            text: ListItemData ? (ListItemData.headerSub ? ListItemData.headerSub : ListItemData.metaLine) : ""
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                        ImageView {
                                                            leftMargin: ui.du(0.7)
                                                            imageSource: "asset:///icons/ic_globe.png"
                                                            preferredWidth: ui.du((m10.fs && m10.fs >= 130) ? 3.5 : ((m10.fs && m10.fs >= 115) ? 3.2 : 2.9))
                                                            preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 3.5 : ((m10.fs && m10.fs >= 115) ? 3.2 : 2.9))
                                                            minWidth: ui.du((m10.fs && m10.fs >= 130) ? 3.5 : ((m10.fs && m10.fs >= 115) ? 3.2 : 2.9))
                                                            minHeight: ui.du((m10.fs && m10.fs >= 130) ? 3.5 : ((m10.fs && m10.fs >= 115) ? 3.2 : 2.9))
                                                            scalingMethod: ScalingMethod.AspectFit
                                                            verticalAlignment: VerticalAlignment.Center
                                                        }
                                                        gestureHandlers: TapHandler {
                                                            onTapped: cardRoot.ListItem.view.doOpenAuthor(ListItemData)
                                                        }
                                                    }
                                                }
                                            }

                                            // Post body text
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                leftPadding: ui.du(2.4)
                                                rightPadding: ui.du(2.4)
                                                topPadding: ui.du(1.3)
                                                Label {
                                                    multiline: true
                                                    horizontalAlignment: HorizontalAlignment.Fill
                                                    text: ListItemData ? ListItemData.text : ""
                                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                            }

                                            // Single photo (or video cover with play icon)
                                            Container {
                                                visible: ListItemData ? (!!ListItemData.hasImage && !ListItemData.hasImage2) : false
                                                topMargin: ui.du(1.4)
                                                background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                layout: DockLayout {}
                                                ImageView {
                                                    imageSource: (ListItemData && ListItemData.hasImage) ? ListItemData.imageUri : ""
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    verticalAlignment: VerticalAlignment.Center
                                                    preferredWidth: 1440
                                                    maxWidth: 1440
                                                    maxHeight: ui.du(58)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                }
                                                ImageView {
                                                    visible: ListItemData ? (!!ListItemData.hasPlayable || !!ListItemData.hasVideo) : false
                                                    imageSource: "asset:///icons/ic_play_circle.png"
                                                    preferredWidth: ui.du(13.0)
                                                    preferredHeight: ui.du(13.0)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    verticalAlignment: VerticalAlignment.Center
                                                }
                                                Container {
                                                    visible: ListItemData ? !!ListItemData.hasExtraPhotos : false
                                                    horizontalAlignment: HorizontalAlignment.Right
                                                    verticalAlignment: VerticalAlignment.Bottom
                                                    rightMargin: ui.du(1.8)
                                                    bottomMargin: ui.du(1.6)
                                                    background: Color.create("#B8000000")
                                                    leftPadding: ui.du(1.6)
                                                    rightPadding: ui.du(1.6)
                                                    topPadding: ui.du(0.6)
                                                    bottomPadding: ui.du(0.6)
                                                    Label {
                                                        text: ListItemData ? ListItemData.extraPhotosText : ""
                                                        textStyle.color: Color.White
                                                        textStyle.fontWeight: FontWeight.Bold
                                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                    }
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: {
                                                        if (ListItemData && (ListItemData.hasPlayable || ListItemData.hasVideo)) {
                                                            cardRoot.ListItem.view.doComment(ListItemData)
                                                        } else {
                                                            cardRoot.ListItem.view.doOpenPhoto(ListItemData, 0)
                                                        }
                                                    }
                                                }
                                            }

                                            // Two-column multi-photo preview grid with +N badge
                                            Container {
                                                visible: ListItemData ? (!!ListItemData.hasImage && !!ListItemData.hasImage2) : false
                                                topMargin: ui.du(1.4)
                                                preferredWidth: 1440
                                                preferredHeight: ui.du(38)
                                                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }
                                                Container {
                                                    preferredWidth: 717
                                                    preferredHeight: ui.du(38)
                                                    rightMargin: 6
                                                    background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
                                                    layout: DockLayout {}
                                                    ImageView {
                                                        imageSource: (ListItemData && ListItemData.hasImage) ? ListItemData.imageUri : ""
                                                        preferredWidth: 717
                                                        preferredHeight: ui.du(38)
                                                        scalingMethod: ScalingMethod.AspectFill
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    ImageView {
                                                        visible: ListItemData ? ((!!ListItemData.hasVideo || !!ListItemData.hasPlayable) && ListItemData.videoSlot === 0) : false
                                                        imageSource: "asset:///icons/ic_play_circle.png"
                                                        preferredWidth: ui.du(10.5)
                                                        preferredHeight: ui.du(10.5)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: {
                                                            if (ListItemData && (ListItemData.hasVideo || ListItemData.hasPlayable) && ListItemData.videoSlot === 0) {
                                                                cardRoot.ListItem.view.doComment(ListItemData)
                                                            } else {
                                                                cardRoot.ListItem.view.doOpenPhoto(ListItemData, 0)
                                                            }
                                                        }
                                                    }
                                                }
                                                Container {
                                                    preferredWidth: 717
                                                    preferredHeight: ui.du(38)
                                                    background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
                                                    layout: DockLayout {}
                                                    ImageView {
                                                        imageSource: (ListItemData && ListItemData.hasImage2) ? ListItemData.image2Uri : ""
                                                        preferredWidth: 717
                                                        preferredHeight: ui.du(38)
                                                        scalingMethod: ScalingMethod.AspectFill
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    ImageView {
                                                        visible: ListItemData ? ((!!ListItemData.hasVideo || !!ListItemData.hasPlayable) && ListItemData.videoSlot === 1 && !ListItemData.hasExtraPhotos) : false
                                                        imageSource: "asset:///icons/ic_play_circle.png"
                                                        preferredWidth: ui.du(10.5)
                                                        preferredHeight: ui.du(10.5)
                                                        scalingMethod: ScalingMethod.AspectFit
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                    }
                                                    Container {
                                                        visible: ListItemData ? !!ListItemData.hasExtraPhotos : false
                                                        horizontalAlignment: HorizontalAlignment.Fill
                                                        verticalAlignment: VerticalAlignment.Fill
                                                        background: Color.create("#88000000")
                                                        layout: DockLayout {}
                                                        Label {
                                                            text: ListItemData ? ListItemData.extraPhotosText : ""
                                                            horizontalAlignment: HorizontalAlignment.Center
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: Color.White
                                                            textStyle.fontWeight: FontWeight.Bold
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: {
                                                            if (ListItemData && (ListItemData.hasVideo || ListItemData.hasPlayable) && ListItemData.videoSlot === 1) {
                                                                cardRoot.ListItem.view.doComment(ListItemData)
                                                            } else {
                                                                cardRoot.ListItem.view.doOpenPhoto(ListItemData, 1)
                                                            }
                                                        }
                                                    }
                                                }
                                            }

                                            // Playable video strip when thumbnail is absent or as clear CTA
                                            Container {
                                                visible: ListItemData ? ((!!ListItemData.hasPlayable || !!ListItemData.hasVideo) && (!ListItemData.hasImage || !!ListItemData.hasImage2 || !!ListItemData.hasExtraPhotos)) : false
                                                topMargin: ui.du(1.2)
                                                leftMargin: ui.du(2.4)
                                                rightMargin: ui.du(2.4)
                                                background: (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF"))
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                topPadding: ui.du(1.1)
                                                bottomPadding: ui.du(1.1)
                                                layout: DockLayout {}
                                                Label {
                                                    text: (ListItemData && ListItemData.hasHD) ? "▶ Bài có video HD — chạm để mở & phát" : ((ListItemData && ListItemData.videoSlot >= 2) ? ("▶ Bài có video (mục " + (ListItemData.videoSlot + 1) + ") — chạm để mở & phát") : "▶ Bài có video — chạm để mở & phát")
                                                    horizontalAlignment: HorizontalAlignment.Center
                                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: cardRoot.ListItem.view.doComment(ListItemData)
                                                }
                                            }

                                            // Stats row (reaction icon + counts)
                                            Container {
                                                visible: ListItemData ? !!ListItemData.hasStats : false
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                leftPadding: ui.du(2.4)
                                                rightPadding: ui.du(2.4)
                                                topPadding: ui.du(2.0)
                                                bottomPadding: ui.du(1.9)
                                                minHeight: ui.du(7.2)
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }
                                                ImageView {
                                                    visible: ListItemData ? !!ListItemData.hasStatsRx : false
                                                    imageSource: (ListItemData && ListItemData.statsRxIcon) ? ListItemData.statsRxIcon : "asset:///icons/rx_1.png"
                                                    preferredWidth: ui.du(4.0)
                                                    preferredHeight: ui.du(4.0)
                                                    rightMargin: ui.du(1.0)
                                                    scalingMethod: ScalingMethod.AspectFit
                                                    verticalAlignment: VerticalAlignment.Center
                                                }
                                                Label {
                                                    text: ListItemData ? ListItemData.statsLine : ""
                                                    verticalAlignment: VerticalAlignment.Center
                                                    textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                                gestureHandlers: TapHandler {
                                                    onTapped: cardRoot.ListItem.view.doComment(ListItemData)
                                                }
                                            }

                                            Container {
                                                topMargin: ui.du(1.1)
                                                leftMargin: ui.du(2.4)
                                                rightMargin: ui.du(2.4)
                                                background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                                                preferredHeight: 1
                                                horizontalAlignment: HorizontalAlignment.Fill
                                            }

                                            // 3-button interactive action bar (Thich / Binh luan / Cam xuc)
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Fill
                                                preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 10.8 : ((m10.fs && m10.fs >= 125) ? 10.0 : ((m10.fs && m10.fs >= 110) ? 9.3 : 8.6)))
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }

                                                // Thich (tap toggles like; long-press opens 7-reaction tray)
                                                Container {
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    verticalAlignment: VerticalAlignment.Fill
                                                    layout: DockLayout {}
                                                    Container {
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        layout: StackLayout {
                                                            orientation: LayoutOrientation.LeftToRight
                                                        }
                                                        ImageView {
                                                            imageSource: (ListItemData && ListItemData.rxIcon) ? ListItemData.rxIcon : "asset:///icons/ic_like.png"
                                                            preferredWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            scalingMethod: ScalingMethod.AspectFit
                                                            verticalAlignment: VerticalAlignment.Center
                                                        }
                                                        Label {
                                                            leftMargin: ui.du(1.0)
                                                            text: (ListItemData && ListItemData.rxLabel) ? ListItemData.rxLabel : "Thích"
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: Color.create((ListItemData && ListItemData.rxColor && ListItemData.rxColor.length === 7 && ListItemData.rxColor.toUpperCase() !== "#65676B") ? ((m10.dark && ListItemData.rxColor.toUpperCase() === "#0866FF") ? "#4599FF" : ListItemData.rxColor) : (m10.dark ? "#B0B3B8" : "#65676B"))
                                                            textStyle.fontWeight: FontWeight.Bold
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                    }
                                                    gestureHandlers: [
                                                        TapHandler {
                                                            onTapped: cardRoot.ListItem.view.doLike(ListItemData)
                                                        },
                                                        LongPressHandler {
                                                            onLongPressed: cardRoot.ListItem.view.doReact(ListItemData)
                                                        }
                                                    ]
                                                }

                                                // Binh luan (opens PostDetailPage)
                                                Container {
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    verticalAlignment: VerticalAlignment.Fill
                                                    layout: DockLayout {}
                                                    Container {
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        layout: StackLayout {
                                                            orientation: LayoutOrientation.LeftToRight
                                                        }
                                                        ImageView {
                                                            imageSource: "asset:///icons/ic_comment.png"
                                                            preferredWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            scalingMethod: ScalingMethod.AspectFit
                                                            verticalAlignment: VerticalAlignment.Center
                                                        }
                                                        Label {
                                                            leftMargin: ui.du(1.0)
                                                            text: "Bình luận"
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                            textStyle.fontWeight: FontWeight.Bold
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: cardRoot.ListItem.view.doComment(ListItemData)
                                                    }
                                                }

                                                // Cam xuc (opens floating 7-reaction tray)
                                                Container {
                                                    layoutProperties: StackLayoutProperties {
                                                        spaceQuota: 1
                                                    }
                                                    verticalAlignment: VerticalAlignment.Fill
                                                    layout: DockLayout {}
                                                    Container {
                                                        horizontalAlignment: HorizontalAlignment.Center
                                                        verticalAlignment: VerticalAlignment.Center
                                                        layout: StackLayout {
                                                            orientation: LayoutOrientation.LeftToRight
                                                        }
                                                        ImageView {
                                                            imageSource: "asset:///icons/ic_react.png"
                                                            preferredWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minWidth: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            minHeight: ui.du((m10.fs && m10.fs >= 145) ? 6.0 : ((m10.fs && m10.fs >= 125) ? 5.5 : ((m10.fs && m10.fs >= 110) ? 5.1 : ((m10.fs && m10.fs <= 90) ? 4.3 : 4.8))))
                                                            scalingMethod: ScalingMethod.AspectFit
                                                            verticalAlignment: VerticalAlignment.Center
                                                        }
                                                        Label {
                                                            leftMargin: ui.du(1.0)
                                                            text: "Cảm xúc"
                                                            verticalAlignment: VerticalAlignment.Center
                                                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                                            textStyle.fontWeight: FontWeight.Bold
                                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                        }
                                                    }
                                                    gestureHandlers: TapHandler {
                                                        onTapped: cardRoot.ListItem.view.doReact(ListItemData)
                                                    }
                                                }
                                            }
                                        }
                                    }

                                    // Infinite scroll footer (auto-triggered on scroll end, tap to retry)
                                    Container {
                                        visible: ListItemData ? !!ListItemData.isMore : false
                                        minWidth: 1440
                                        preferredWidth: 1440
                                        maxWidth: 1440
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        leftPadding: ui.du(3.0)
                                        rightPadding: ui.du(3.0)
                                        topPadding: ui.du(1.8)
                                        bottomPadding: ui.du(2.6)
                                        background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                                        layout: DockLayout {}

                                        Container {
                                            minWidth: 1320
                                            preferredWidth: 1360
                                            horizontalAlignment: HorizontalAlignment.Center
                                            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                            topPadding: ui.du(1.9)
                                            bottomPadding: ui.du(1.9)
                                            layout: DockLayout {}
                                            Container {
                                                horizontalAlignment: HorizontalAlignment.Center
                                                verticalAlignment: VerticalAlignment.Center
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }
                                                ActivityIndicator {
                                                    visible: ListItemData ? !!ListItemData.moreLoading : false
                                                    running: ListItemData ? !!ListItemData.moreLoading : false
                                                    preferredWidth: ui.du(4.2)
                                                    preferredHeight: ui.du(4.2)
                                                    rightMargin: ui.du(1.2)
                                                    verticalAlignment: VerticalAlignment.Center
                                                }
                                                Label {
                                                    text: (ListItemData && ListItemData.moreLabel) ? ListItemData.moreLabel : "Đang tải thêm..."
                                                    verticalAlignment: VerticalAlignment.Center
                                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                                    textStyle.fontWeight: FontWeight.Bold
                                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                                }
                                            }
                                            gestureHandlers: TapHandler {
                                                onTapped: cardRoot.ListItem.view.doMore()
                                            }
                                        }
                                    }
                                }
                            }
                        ]
                    }
                }

                // ===== TAB 6: MENU / CAI DAT =====
                ScrollView {
                    visible: nav.tab === "settings"
                    scrollRole: (nav.loggedIn && nav.pageDepth === 0 && nav.tab === "settings") ? ScrollRole.Main : ScrollRole.None
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    horizontalAlignment: HorizontalAlignment.Fill
                    Container {
                        background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(2.2)
                        rightPadding: ui.du(2.2)
                        topPadding: ui.du(2.0)
                        bottomPadding: ui.du(3.2)

                        Label {
                            text: "Menu"
                            bottomMargin: ui.du(1.4)
                            textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }

                        // Profile card with circular self avatar
                        Container {
                            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                            leftPadding: 1
                            rightPadding: 1
                            topPadding: 1
                            bottomPadding: 2
                            horizontalAlignment: HorizontalAlignment.Fill
                            Container {
                                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                horizontalAlignment: HorizontalAlignment.Fill
                                leftPadding: ui.du(2.4)
                                rightPadding: ui.du(2.4)
                                topPadding: ui.du(2.0)
                                bottomPadding: ui.du(1.9)
                                Container {
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.LeftToRight
                                    }
                                    Container {
                                        preferredWidth: ui.du(8.2)
                                        preferredHeight: ui.du(8.2)
                                        verticalAlignment: VerticalAlignment.Center
                                        layout: DockLayout {}
                                        ImageView {
                                            visible: nav.selfAvatarUri.length > 0
                                            imageSource: nav.selfAvatarUri
                                            preferredWidth: ui.du(8.2)
                                            preferredHeight: ui.du(8.2)
                                            scalingMethod: ScalingMethod.AspectFit
                                        }
                                        ImageView {
                                            visible: nav.selfAvatarUri.length === 0
                                            imageSource: "asset:///icons/av_0.png"
                                            preferredWidth: ui.du(8.2)
                                            preferredHeight: ui.du(8.2)
                                            scalingMethod: ScalingMethod.AspectFit
                                        }
                                        Label {
                                            visible: nav.selfAvatarUri.length === 0
                                            text: nav.pickInitial(nav.headerUserLabel())
                                            horizontalAlignment: HorizontalAlignment.Center
                                            verticalAlignment: VerticalAlignment.Center
                                            textStyle.color: Color.White
                                            textStyle.fontWeight: FontWeight.Bold
                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                        }
                                    }
                                    Container {
                                        leftMargin: ui.du(1.8)
                                        verticalAlignment: VerticalAlignment.Center
                                        layoutProperties: StackLayoutProperties {
                                            spaceQuota: 1
                                        }
                                        Label {
                                            multiline: true
                                            horizontalAlignment: HorizontalAlignment.Fill
                                            text: nav.headerUserLabel().length > 0 ? nav.headerUserLabel() : "Tài khoản Facebook"
                                            textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                            textStyle.fontWeight: FontWeight.Bold
                                            textStyle.base: SystemDefaults.TextStyles.BodyText
                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                        }
                                        Label {
                                            topMargin: ui.du(0.2)
                                            text: "Kiểu đăng nhập: " + nav.methodLabel(nav.authMethod)
                                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                            textStyle.base: SystemDefaults.TextStyles.SmallText
                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                        }
                                        Label {
                                            topMargin: ui.du(0.25)
                                            text: "Xem trang cá nhân ›"
                                            textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#1877F2"))
                                            textStyle.fontWeight: FontWeight.W600
                                            textStyle.base: SystemDefaults.TextStyles.SmallText
                                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                        }
                                    }
                                    gestureHandlers: TapHandler {
                                        onTapped: nav.openSelfProfile()
                                    }
                                }
                                Label {
                                    topMargin: ui.du(1.2)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: "UID (đã che): " + (nav.userMasked.length > 0 ? nav.userMasked : "-") + "\nCookie (chỉ tên): " + (nav.cookieKeysText.length > 0 ? nav.cookieKeysText : "-")
                                    textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                            }
                        }

                        // MessengerX direct launcher card
                        Container {
                            topMargin: ui.du(1.5)
                            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                            leftPadding: 1
                            rightPadding: 1
                            topPadding: 1
                            bottomPadding: 2
                            horizontalAlignment: HorizontalAlignment.Fill
                            Container {
                                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                horizontalAlignment: HorizontalAlignment.Fill
                                leftPadding: ui.du(2.4)
                                rightPadding: ui.du(2.4)
                                topPadding: ui.du(1.8)
                                bottomPadding: ui.du(1.8)
                                layout: StackLayout {
                                    orientation: LayoutOrientation.LeftToRight
                                }
                                ImageView {
                                    imageSource: "asset:///icons/ic_messx_blue.png"
                                    preferredWidth: ui.du(6.6)
                                    preferredHeight: ui.du(6.6)
                                    scalingMethod: ScalingMethod.AspectFit
                                    verticalAlignment: VerticalAlignment.Center
                                }
                                Container {
                                    leftMargin: ui.du(1.8)
                                    verticalAlignment: VerticalAlignment.Center
                                    layoutProperties: StackLayoutProperties {
                                        spaceQuota: 1
                                    }
                                    Label {
                                        text: "Mở MessengerX"
                                        textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                        textStyle.fontWeight: FontWeight.Bold
                                        textStyle.base: SystemDefaults.TextStyles.BodyText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                    Label {
                                        topMargin: ui.du(0.2)
                                        text: "Chuyển nhanh sang ứng dụng nhắn tin MessX"
                                        textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                                Label {
                                    text: "›"
                                    verticalAlignment: VerticalAlignment.Center
                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: nav.openMessX()
                                }
                            }
                        }

                        // Capabilities status card
                        Container {
                            topMargin: ui.du(1.5)
                            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                            leftPadding: 1
                            rightPadding: 1
                            topPadding: 1
                            bottomPadding: 2
                            horizontalAlignment: HorizontalAlignment.Fill
                            Container {
                                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                horizontalAlignment: HorizontalAlignment.Fill
                                leftPadding: ui.du(2.4)
                                rightPadding: ui.du(2.4)
                                topPadding: ui.du(1.9)
                                bottomPadding: ui.du(1.9)
                                Label {
                                    text: "Trạng thái thao tác (tự dò mã)"
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Label {
                                    topMargin: ui.du(0.8)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: "• Thích / Cảm xúc: " + (nav.capCanLike ? "Sẵn sàng" : "Chưa thấy mã") + "\n" +
                                        "• Gửi bình luận: " + (nav.capCanComment ? "Sẵn sàng" : "Chưa thấy mã") + "\n" +
                                        "• Tải thêm bình luận: " + (nav.capCanLoadComments ? "Sẵn sàng" : "Chưa thấy mã") + "\n" +
                                        "• Đăng bài ảnh: " + (nav.capCanPost ? "Sẵn sàng" : "Chưa thấy mã") + "\n" +
                                        "• Tổng mã đang lưu: " + nav.capTotalDocs
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Button {
                                    topMargin: ui.du(1.4)
                                    text: nav.discovering ? "Đang quét gói script..." : "Dò lại mã thao tác"
                                    enabled: !nav.discovering && !nav.probing
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.runDiscover()
                                }
                            }
                        }

                        // Survey / Probe card
                        Container {
                            topMargin: ui.du(1.5)
                            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                            leftPadding: 1
                            rightPadding: 1
                            topPadding: 1
                            bottomPadding: 2
                            horizontalAlignment: HorizontalAlignment.Fill
                            Container {
                                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                horizontalAlignment: HorizontalAlignment.Fill
                                leftPadding: ui.du(2.4)
                                rightPadding: ui.du(2.4)
                                topPadding: ui.du(1.9)
                                bottomPadding: ui.du(2.0)
                                Label {
                                    text: "Khảo sát chi tiết"
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Label {
                                    topMargin: ui.du(0.6)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: "Quét 5 trang, tự dò mã thao tác và ghi file Documents/facebookx1/fbx_khao_sat.txt (ẩn 100% mật khẩu, cookie và nội dung riêng tư)."
                                    textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Button {
                                    topMargin: ui.du(1.5)
                                    text: nav.probing ? "Đang khảo sát..." : "Chạy khảo sát chi tiết"
                                    enabled: !nav.probing && !nav.discovering
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.runProbe()
                                }
                                Container {
                                    visible: nav.probing
                                    topMargin: ui.du(1.2)
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.LeftToRight
                                    }
                                    ActivityIndicator {
                                        running: nav.probing
                                        preferredWidth: ui.du(4.3)
                                        preferredHeight: ui.du(4.3)
                                        verticalAlignment: VerticalAlignment.Center
                                    }
                                    Label {
                                        leftMargin: ui.du(1.2)
                                        multiline: true
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        layoutProperties: StackLayoutProperties {
                                            spaceQuota: 1
                                        }
                                        text: "Đang quét 5 trang và gói script (khoảng 15–30 giây)..."
                                        textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                                Container {
                                    visible: nav.probeError.length > 0
                                    topMargin: ui.du(1.2)
                                    background: (m10.dark ? Color.create("#442628") : Color.create("#FCECEC"))
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    leftPadding: ui.du(1.8)
                                    rightPadding: ui.du(1.8)
                                    topPadding: ui.du(1)
                                    bottomPadding: ui.du(1)
                                    Label {
                                        multiline: true
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        text: nav.probeError
                                        textStyle.color: (m10.dark ? Color.create("#FF6B6B") : Color.create("#C92A2A"))
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                                Container {
                                    visible: nav.probeHeadline.length > 0
                                    topMargin: ui.du(1.3)
                                    background: (m10.dark ? Color.create("#1F3A2A") : Color.create("#E7F7EC"))
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    leftPadding: ui.du(1.8)
                                    rightPadding: ui.du(1.8)
                                    topPadding: ui.du(1.1)
                                    bottomPadding: ui.du(1.1)
                                    Label {
                                        multiline: true
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        text: "✓ " + nav.probeHeadline
                                        textStyle.color: (m10.dark ? Color.create("#5CD685") : Color.create("#1B7F3A"))
                                        textStyle.fontWeight: FontWeight.Bold
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                                Label {
                                    visible: nav.probeDetails.length > 0
                                    topMargin: ui.du(1)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: nav.probeDetails
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Label {
                                    visible: nav.reportExists
                                    topMargin: ui.du(1)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: "File: " + nav.reportPath + " (" + nav.fmtSize(nav.reportBytes) + ")"
                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Button {
                                    visible: nav.reportExists
                                    topMargin: ui.du(1.2)
                                    text: nav.showPreview ? "Ẩn bản xem trước" : "Xem trước fbx_khao_sat.txt"
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.togglePreview()
                                }
                                Container {
                                    visible: nav.showPreview && nav.previewText.length > 0
                                    topMargin: ui.du(1)
                                    background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    leftPadding: ui.du(1.6)
                                    rightPadding: ui.du(1.6)
                                    topPadding: ui.du(1.2)
                                    bottomPadding: ui.du(1.2)
                                    Label {
                                        multiline: true
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        text: nav.previewText
                                        textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                            }
                        }

                        // Network & Data card
                        Container {
                            topMargin: ui.du(1.5)
                            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                            leftPadding: 1
                            rightPadding: 1
                            topPadding: 1
                            bottomPadding: 2
                            horizontalAlignment: HorizontalAlignment.Fill
                            Container {
                                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                horizontalAlignment: HorizontalAlignment.Fill
                                leftPadding: ui.du(2.4)
                                rightPadding: ui.du(2.4)
                                topPadding: ui.du(1.9)
                                bottomPadding: ui.du(1.9)
                                Label {
                                    text: "Kết nối & Dữ liệu"
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Button {
                                    topMargin: ui.du(1.2)
                                    text: nav.netBusy ? "Đang kiểm tra..." : "Kiểm tra mạng & TLS 1.3"
                                    enabled: !nav.netBusy && !nav.probing
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.runSelfTest()
                                }
                                Label {
                                    visible: nav.netSummary.length > 0
                                    topMargin: ui.du(1.1)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: nav.netSummary
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Button {
                                    topMargin: ui.du(1.1)
                                    text: "Xoá bộ nhớ đệm ảnh & video tạm"
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: nav.clearCache()
                                }
                                Button {
                                    topMargin: ui.du(1.1)
                                    text: "Đăng xuất"
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    onClicked: logoutDialog.show()
                                }
                            }
                        }

                        Label {
                            topMargin: ui.du(2)
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.textAlign: TextAlign.Center
                            text: "FacebookX v0.4.36 WebView (1.0.0.45) · Lõi " + nav.coreVersion
                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                    }
                }

                // ===== BOTTOM 4-TAB ICON BAR (Trang chu | Messenger | Thong bao | Menu) =====
                Container {
                    background: ((m10.dark || nav.tab === "videos") ? Color.create("#3E4042") : Color.create("#DADDE1"))
                    preferredHeight: 1
                    horizontalAlignment: HorizontalAlignment.Fill
                }
                Container {
                    background: ((m10.dark || nav.tab === "videos") ? Color.create("#242526") : Color.create("#FFFFFF"))
                    horizontalAlignment: HorizontalAlignment.Fill
                    preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 15.0 : ((m10.fs && m10.fs >= 130) ? 14.2 : ((m10.fs && m10.fs >= 115) ? 13.4 : 12.6)))
                    minHeight: ui.du((m10.fs && m10.fs >= 145) ? 15.0 : ((m10.fs && m10.fs >= 130) ? 14.2 : ((m10.fs && m10.fs >= 115) ? 13.4 : 12.6)))
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    attachedObjects: [
                        LayoutUpdateHandler {
                            id: bottomTabBarLayout
                            onLayoutFrameChanged: {
                                if (layoutFrame.height > 40) {
                                    var bh = Math.round(layoutFrame.height) + 1
                                    if (bh !== nav.bottomBarH) {
                                        nav.bottomBarH = bh
                                        nav.reelStageH = Math.max(360, nav.appRootH - bh)
                                    }
                                }
                            }
                        }
                    ]
                    // 1. Trang chu
                    Container {
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        verticalAlignment: VerticalAlignment.Fill
                        background: ((m10.dark || nav.tab === "videos") ? Color.create("#242526") : Color.create("#FFFFFF"))
                        layout: StackLayout {
                            orientation: LayoutOrientation.TopToBottom
                        }
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            preferredHeight: 5
                            background: nav.tab === "feed" ? Color.create("#0866FF") : Color.Transparent
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            horizontalAlignment: HorizontalAlignment.Fill
                            topPadding: ui.du(0.6)
                            bottomPadding: ui.du(0.4)
                            leftPadding: 0
                            rightPadding: 0
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            Container {
                                horizontalAlignment: HorizontalAlignment.Center
                                preferredWidth: ui.du(8.8)
                                preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 7.2 : ((m10.fs && m10.fs >= 115) ? 6.9 : 6.5))
                                minWidth: ui.du(8.8)
                                minHeight: ui.du((m10.fs && m10.fs >= 130) ? 7.2 : ((m10.fs && m10.fs >= 115) ? 6.9 : 6.5))
                                layout: DockLayout {}
                                ImageView {
                                    imageSource: nav.tab === "feed" ? "asset:///icons/tab_home_on.png" : "asset:///icons/tab_home.png"
                                    preferredWidth: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    minWidth: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    minHeight: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    scalingMethod: ScalingMethod.AspectFit
                                    horizontalAlignment: HorizontalAlignment.Center
                                    verticalAlignment: VerticalAlignment.Center
                                }
                            }
                            Label {
                                text: "Trang chủ"
                                topMargin: 0
                                bottomMargin: 0
                                leftMargin: 0
                                rightMargin: 0
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.textAlign: TextAlign.Center
                                textStyle.color: nav.tab === "feed" ? ((m10.dark || nav.tab === "videos") ? Color.create("#4599FF") : Color.create("#0866FF")) : ((m10.dark || nav.tab === "videos") ? Color.create("#C7CACF") : Color.create("#4B4D52"))
                                textStyle.fontWeight: nav.tab === "feed" ? FontWeight.Bold : FontWeight.Normal
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                        gestureHandlers: TapHandler {
                            onTapped: nav.switchTab("feed")
                        }
                    }
                    // 2. Reels (full-screen vertical video tab beside Messenger, like iPhone Facebook)
                    Container {
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        verticalAlignment: VerticalAlignment.Fill
                        background: ((m10.dark || nav.tab === "videos") ? Color.create("#242526") : Color.create("#FFFFFF"))
                        layout: StackLayout {
                            orientation: LayoutOrientation.TopToBottom
                        }
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            preferredHeight: 5
                            background: nav.tab === "videos" ? Color.create("#0866FF") : Color.Transparent
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            horizontalAlignment: HorizontalAlignment.Fill
                            topPadding: ui.du(0.6)
                            bottomPadding: ui.du(0.4)
                            leftPadding: 0
                            rightPadding: 0
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            Container {
                                horizontalAlignment: HorizontalAlignment.Center
                                preferredWidth: ui.du(8.8)
                                preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 7.2 : ((m10.fs && m10.fs >= 115) ? 6.9 : 6.5))
                                minWidth: ui.du(8.8)
                                minHeight: ui.du((m10.fs && m10.fs >= 130) ? 7.2 : ((m10.fs && m10.fs >= 115) ? 6.9 : 6.5))
                                layout: DockLayout {}
                                ImageView {
                                    imageSource: nav.tab === "videos" ? "asset:///icons/tab_video_on.png" : "asset:///icons/tab_video.png"
                                    preferredWidth: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    minWidth: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    minHeight: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    scalingMethod: ScalingMethod.AspectFit
                                    horizontalAlignment: HorizontalAlignment.Center
                                    verticalAlignment: VerticalAlignment.Center
                                }
                            }
                            Label {
                                text: "Reels"
                                topMargin: 0
                                bottomMargin: 0
                                leftMargin: 0
                                rightMargin: 0
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.textAlign: TextAlign.Center
                                textStyle.color: nav.tab === "videos" ? Color.create("#4599FF") : ((m10.dark || nav.tab === "videos") ? Color.create("#C7CACF") : Color.create("#4B4D52"))
                                textStyle.fontWeight: nav.tab === "videos" ? FontWeight.Bold : FontWeight.Normal
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                        gestureHandlers: TapHandler {
                            onTapped: nav.switchTab("videos")
                        }
                    }
                    // 3. Messenger -> MessX
                    Container {
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        verticalAlignment: VerticalAlignment.Fill
                        background: ((m10.dark || nav.tab === "videos") ? Color.create("#242526") : Color.create("#FFFFFF"))
                        layout: StackLayout {
                            orientation: LayoutOrientation.TopToBottom
                        }
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            preferredHeight: 5
                            background: Color.Transparent
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            horizontalAlignment: HorizontalAlignment.Fill
                            topPadding: ui.du(0.6)
                            bottomPadding: ui.du(0.4)
                            leftPadding: 0
                            rightPadding: 0
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            Container {
                                horizontalAlignment: HorizontalAlignment.Center
                                preferredWidth: ui.du(8.8)
                                preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 7.2 : ((m10.fs && m10.fs >= 115) ? 6.9 : 6.5))
                                minWidth: ui.du(8.8)
                                minHeight: ui.du((m10.fs && m10.fs >= 130) ? 7.2 : ((m10.fs && m10.fs >= 115) ? 6.9 : 6.5))
                                layout: DockLayout {}
                                ImageView {
                                    imageSource: "asset:///icons/tab_messenger.png"
                                    preferredWidth: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    minWidth: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    minHeight: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    scalingMethod: ScalingMethod.AspectFit
                                    horizontalAlignment: HorizontalAlignment.Center
                                    verticalAlignment: VerticalAlignment.Center
                                }
                            }
                            Label {
                                text: "Messenger"
                                topMargin: 0
                                bottomMargin: 0
                                leftMargin: 0
                                rightMargin: 0
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.textAlign: TextAlign.Center
                                textStyle.color: ((m10.dark || nav.tab === "videos") ? Color.create("#C7CACF") : Color.create("#4B4D52"))
                                textStyle.fontWeight: FontWeight.Normal
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                        gestureHandlers: TapHandler {
                            onTapped: nav.openMessX()
                        }
                    }
                    // 3. Thong bao
                    Container {
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        verticalAlignment: VerticalAlignment.Fill
                        background: ((m10.dark || nav.tab === "videos") ? Color.create("#242526") : Color.create("#FFFFFF"))
                        layout: StackLayout {
                            orientation: LayoutOrientation.TopToBottom
                        }
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            preferredHeight: 5
                            background: nav.tab === "notifs" ? Color.create("#0866FF") : Color.Transparent
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            horizontalAlignment: HorizontalAlignment.Fill
                            topPadding: ui.du(0.6)
                            bottomPadding: ui.du(0.4)
                            leftPadding: 0
                            rightPadding: 0
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            Container {
                                horizontalAlignment: HorizontalAlignment.Center
                                preferredWidth: ui.du(8.8)
                                preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 7.2 : ((m10.fs && m10.fs >= 115) ? 6.9 : 6.5))
                                minWidth: ui.du(8.8)
                                minHeight: ui.du((m10.fs && m10.fs >= 130) ? 7.2 : ((m10.fs && m10.fs >= 115) ? 6.9 : 6.5))
                                layout: DockLayout {}
                                ImageView {
                                    imageSource: nav.tab === "notifs" ? "asset:///icons/tab_bell_on.png" : "asset:///icons/tab_bell.png"
                                    preferredWidth: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    minWidth: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    minHeight: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    scalingMethod: ScalingMethod.AspectFit
                                    horizontalAlignment: HorizontalAlignment.Center
                                    verticalAlignment: VerticalAlignment.Center
                                }
                                Container {
                                    visible: nav.notifUnread > 0
                                    horizontalAlignment: HorizontalAlignment.Right
                                    verticalAlignment: VerticalAlignment.Top
                                    rightMargin: ui.du(0.2)
                                    topMargin: 0
                                    preferredWidth: ui.du((m10.fs && m10.fs >= 130) ? 4.8 : 4.2)
                                    preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 4.8 : 4.2)
                                    minWidth: ui.du((m10.fs && m10.fs >= 130) ? 4.8 : 4.2)
                                    minHeight: ui.du((m10.fs && m10.fs >= 130) ? 4.8 : 4.2)
                                    layout: DockLayout {}
                                    ImageView {
                                        imageSource: "asset:///icons/badge_red.png"
                                        preferredWidth: ui.du((m10.fs && m10.fs >= 130) ? 4.8 : 4.2)
                                        preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 4.8 : 4.2)
                                        scalingMethod: ScalingMethod.AspectFit
                                    }
                                    Label {
                                        text: nav.notifUnread > 9 ? "9+" : ("" + nav.notifUnread)
                                        topMargin: 0
                                        bottomMargin: 0
                                        horizontalAlignment: HorizontalAlignment.Center
                                        verticalAlignment: VerticalAlignment.Center
                                        textStyle.color: Color.White
                                        textStyle.fontWeight: FontWeight.Bold
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                            }
                            Label {
                                text: "Thông báo"
                                topMargin: 0
                                bottomMargin: 0
                                leftMargin: 0
                                rightMargin: 0
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.textAlign: TextAlign.Center
                                textStyle.color: nav.tab === "notifs" ? ((m10.dark || nav.tab === "videos") ? Color.create("#4599FF") : Color.create("#0866FF")) : ((m10.dark || nav.tab === "videos") ? Color.create("#C7CACF") : Color.create("#4B4D52"))
                                textStyle.fontWeight: nav.tab === "notifs" ? FontWeight.Bold : FontWeight.Normal
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                        gestureHandlers: TapHandler {
                            onTapped: nav.switchTab("notifs")
                        }
                    }
                    // 4. Menu
                    Container {
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        verticalAlignment: VerticalAlignment.Fill
                        background: ((m10.dark || nav.tab === "videos") ? Color.create("#242526") : Color.create("#FFFFFF"))
                        layout: StackLayout {
                            orientation: LayoutOrientation.TopToBottom
                        }
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            preferredHeight: 5
                            background: nav.tab === "settings" ? Color.create("#0866FF") : Color.Transparent
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            horizontalAlignment: HorizontalAlignment.Fill
                            topPadding: ui.du(0.6)
                            bottomPadding: ui.du(0.4)
                            leftPadding: 0
                            rightPadding: 0
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            Container {
                                horizontalAlignment: HorizontalAlignment.Center
                                preferredWidth: ui.du(8.8)
                                preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 7.2 : ((m10.fs && m10.fs >= 115) ? 6.9 : 6.5))
                                minWidth: ui.du(8.8)
                                minHeight: ui.du((m10.fs && m10.fs >= 130) ? 7.2 : ((m10.fs && m10.fs >= 115) ? 6.9 : 6.5))
                                layout: DockLayout {}
                                ImageView {
                                    imageSource: nav.tab === "settings" ? "asset:///icons/tab_menu_on.png" : "asset:///icons/tab_menu.png"
                                    preferredWidth: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    minWidth: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    minHeight: ui.du((m10.fs && m10.fs >= 130) ? 6.8 : ((m10.fs && m10.fs >= 115) ? 6.5 : 6.2))
                                    scalingMethod: ScalingMethod.AspectFit
                                    horizontalAlignment: HorizontalAlignment.Center
                                    verticalAlignment: VerticalAlignment.Center
                                }
                            }
                            Label {
                                text: "Menu"
                                topMargin: 0
                                bottomMargin: 0
                                leftMargin: 0
                                rightMargin: 0
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.textAlign: TextAlign.Center
                                textStyle.color: nav.tab === "settings" ? ((m10.dark || nav.tab === "videos") ? Color.create("#4599FF") : Color.create("#0866FF")) : ((m10.dark || nav.tab === "videos") ? Color.create("#C7CACF") : Color.create("#4B4D52"))
                                textStyle.fontWeight: nav.tab === "settings" ? FontWeight.Bold : FontWeight.Normal
                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                        gestureHandlers: TapHandler {
                            onTapped: nav.switchTab("settings")
                        }
                    }
                }
            }
        }

        // ===== FULL-SCREEN INLINE REELS WEBVIEW OVERLAY (single reusable instance, zero reflow) =====
        Container {
            id: reelInlineLayer
            visible: nav.reelOverlayOpen
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Top
            minHeight: Math.max(360, nav.appRootH - nav.bottomBarH)
            preferredHeight: Math.max(360, nav.appRootH - nav.bottomBarH)
            maxHeight: Math.max(360, nav.appRootH - nav.bottomBarH)
            background: Color.create("#000000")
            layout: DockLayout {}

            attachedObjects: [
                LayoutUpdateHandler {
                    id: reelInlineLayout
                    onLayoutFrameChanged: {
                        if (layoutFrame.width >= 300) {
                            nav.reelStageW = Math.round(layoutFrame.width)
                        }
                        if (layoutFrame.height >= 300) {
                            var capH = Math.max(360, nav.appRootH - nav.bottomBarH)
                            nav.reelStageH = Math.min(Math.round(layoutFrame.height), capH)
                        }
                    }
                }
            ]

            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Top
                minHeight: Math.max(360, nav.appRootH - nav.bottomBarH)
                preferredHeight: Math.max(360, nav.appRootH - nav.bottomBarH)
                maxHeight: Math.max(360, nav.appRootH - nav.bottomBarH)
                background: Color.create("#000000")
                layout: DockLayout {}
                onTouch: nav.handleReelTouchEvent(event, true)

                WebView {
                    id: reelInlineWeb
                    horizontalAlignment: HorizontalAlignment.Fill
                    verticalAlignment: VerticalAlignment.Top
                    minWidth: nav.appRootW
                    preferredWidth: nav.appRootW
                    maxWidth: nav.appRootW
                    minHeight: Math.max(360, nav.appRootH - nav.bottomBarH)
                    preferredHeight: Math.max(360, nav.appRootH - nav.bottomBarH)
                    maxHeight: Math.max(360, nav.appRootH - nav.bottomBarH)
                    settings.javaScriptEnabled: true

                    onLoadingChanged: {
                        if (!nav.reelOverlayOpen) return
                        if (loadRequest.status == WebLoadStatus.Started) {
                            nav.reelLoadingPage = true
                            nav.reelHasError = false
                            nav.reelStatusText = "Đang nạp khung phát..."
                        } else if (loadRequest.status == WebLoadStatus.Succeeded) {
                            nav.reelLoadingPage = false
                            if (!nav.reelPlaying && !nav.reelHasError) {
                                nav.reelStatusText = "Đang khởi chạy video..."
                            }
                        } else if (loadRequest.status == WebLoadStatus.Failed) {
                            nav.reelLoadingPage = false
                            nav.reelPlaying = false
                            nav.reelHasError = true
                            nav.reelErrorText = "Không tải được khung phát WebView nội bộ."
                        }
                    }

                    onMessageReceived: {
                        nav.handleReelWebMsg(message.data)
                    }
                }
            }

            // Minimal translucent top bar (COMPLETELY hidden once playing; shows on pause/end/load/error/top-tap)
            Container {
                visible: !nav.reelKeepHud && (!nav.reelPlaying || nav.reelPeekChrome || nav.reelHasError || nav.reelLoadingPage)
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
                        onTapped: nav.stopReelInline(true)
                    }
                }

                Label {
                    text: nav.reelHeaderText()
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
                        onTapped: nav.reloadReelInline()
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
                        onTapped: nav.openReelExternal()
                    }
                }
            }

            // Center spinner while buffering / booting WebView
            Container {
                visible: nav.reelLoadingPage && !nav.reelHasError
                horizontalAlignment: HorizontalAlignment.Center
                verticalAlignment: VerticalAlignment.Center
                background: Color.create("#CC18191A")
                leftPadding: ui.du(3.2)
                rightPadding: ui.du(3.2)
                topPadding: ui.du(2.4)
                bottomPadding: ui.du(2.4)
                ActivityIndicator {
                    running: nav.reelOverlayOpen && nav.reelLoadingPage && !nav.reelHasError
                    horizontalAlignment: HorizontalAlignment.Center
                    preferredWidth: ui.du(8.0)
                    preferredHeight: ui.du(8.0)
                }
                Label {
                    text: nav.reelStatusText
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: ui.du(1.2)
                    textStyle.color: Color.White
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
            }

            // Inline error card with back, retry, and external player actions
            Container {
                visible: nav.reelHasError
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
                    text: "Chưa phát được Reel này"
                    horizontalAlignment: HorizontalAlignment.Center
                    textStyle.color: Color.White
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.base: SystemDefaults.TextStyles.BodyText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
                Label {
                    text: nav.reelErrorText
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
                        rightMargin: ui.du(1.2)
                        background: Color.create("#3A3B3C")
                        leftPadding: ui.du(2.2)
                        rightPadding: ui.du(2.2)
                        topPadding: ui.du(1.4)
                        bottomPadding: ui.du(1.4)
                        Label {
                            text: "Đóng"
                            textStyle.color: Color.White
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        gestureHandlers: TapHandler {
                            onTapped: nav.stopReelInline(true)
                        }
                    }
                    Container {
                        rightMargin: ui.du(1.2)
                        background: Color.create("#3A3B3C")
                        leftPadding: ui.du(2.2)
                        rightPadding: ui.du(2.2)
                        topPadding: ui.du(1.4)
                        bottomPadding: ui.du(1.4)
                        Label {
                            text: "Thử lại"
                            textStyle.color: Color.White
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        gestureHandlers: TapHandler {
                            onTapped: nav.reloadReelInline()
                        }
                    }
                    Container {
                        background: Color.create("#0866FF")
                        leftPadding: ui.du(2.2)
                        rightPadding: ui.du(2.2)
                        topPadding: ui.du(1.4)
                        bottomPadding: ui.du(1.4)
                        Label {
                            text: "Mở ngoài"
                            textStyle.color: Color.White
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        gestureHandlers: TapHandler {
                            onTapped: nav.openReelExternal()
                        }
                    }
                }
            }

            // Subtle status bar (completely hidden once playing)
            Container {
                visible: !nav.reelKeepHud && (!nav.reelPlaying || nav.reelPeekChrome) && !nav.reelHasError && nav.reelStatusText.length > 0
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Bottom
                background: Color.create("#CC141414")
                leftPadding: ui.du(2.2)
                rightPadding: ui.du(2.2)
                topPadding: ui.du(1.0)
                bottomPadding: ui.du(1.0)
                Label {
                    text: nav.reelStatusText
                    horizontalAlignment: HorizontalAlignment.Center
                    textStyle.textAlign: TextAlign.Center
                    textStyle.color: Color.create("#B0B3B8")
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
            }
            // ===== AUTO-OVERLAY HUD PANEL 1/3: Top translucent Reels header (matches videoList) =====
            Container {
                visible: nav.reelKeepHud && (nav.reelHudVisible || nav.reelHasError)
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Top
                background: Color.create("#66000000")
                leftPadding: ui.du(2.6)
                rightPadding: ui.du(2.2)
                topPadding: ui.du(1.4)
                bottomPadding: ui.du(1.2)
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                Container {
                    verticalAlignment: VerticalAlignment.Center
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    layout: StackLayout {
                        orientation: LayoutOrientation.TopToBottom
                    }
                    Label {
                        text: "Reels" + (nav.reelHudCounter.length > 0 ? ("  ·  " + nav.reelHudCounter + (nav.videosLoading ? ("  (+" + nav.reelsBatchSize + "...)") : "")) : "")
                        bottomMargin: 0
                        textStyle.color: Color.White
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.base: SystemDefaults.TextStyles.BodyText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    Label {
                        visible: nav.videosMeta.length > 0
                        topMargin: 0
                        text: nav.videosMeta
                        textStyle.color: Color.create("#D0D2D6")
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                }
                Container {
                    verticalAlignment: VerticalAlignment.Center
                    background: Color.create("#99242526")
                    leftPadding: ui.du(2.0)
                    rightPadding: ui.du(2.0)
                    topPadding: ui.du(0.95)
                    bottomPadding: ui.du(0.95)
                    Label {
                        text: nav.videosLoading ? "..." : "Làm mới"
                        textStyle.color: Color.White
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    gestureHandlers: TapHandler {
                        onTapped: nav.loadVideos(true, false, false, false)
                    }
                }
            }

            // ===== AUTO-OVERLAY HUD PANEL 2/3: Bottom author, caption & stats panel =====
            Container {
                visible: nav.reelKeepHud && nav.reelHudVisible && !nav.reelHasError
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Bottom
                bottomMargin: 4
                background: Color.create("#88000000")
                leftPadding: ui.du(2.6)
                rightPadding: ui.du(15.0)
                topPadding: ui.du(1.8)
                bottomPadding: ui.du(2.0)
                layout: StackLayout {
                    orientation: LayoutOrientation.TopToBottom
                }
                onTouch: nav.handleReelTouchEvent(event, false)

                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    bottomPadding: ui.du(0.7)
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    Container {
                        preferredWidth: ui.du(6.8)
                        preferredHeight: ui.du(6.8)
                        minWidth: ui.du(6.8)
                        minHeight: ui.du(6.8)
                        verticalAlignment: VerticalAlignment.Center
                        layout: DockLayout {}
                        ImageView {
                            visible: nav.reelHudHasAvatar
                            imageSource: nav.reelHudAvatarUri
                            preferredWidth: ui.du(6.8)
                            preferredHeight: ui.du(6.8)
                            scalingMethod: ScalingMethod.AspectFit
                        }
                        ImageView {
                            visible: !nav.reelHudHasAvatar
                            imageSource: nav.reelHudAvatarFallback
                            preferredWidth: ui.du(6.8)
                            preferredHeight: ui.du(6.8)
                            scalingMethod: ScalingMethod.AspectFit
                        }
                        Label {
                            visible: !nav.reelHudHasAvatar
                            text: nav.reelHudInitial
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            textStyle.color: Color.White
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                    }
                    Container {
                        leftPadding: ui.du(1.6)
                        verticalAlignment: VerticalAlignment.Center
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        Label {
                            text: nav.reelHudAuthor
                            bottomMargin: 0
                            textStyle.color: Color.White
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        Label {
                            visible: nav.reelHudHasMeta && nav.reelHudMetaLine.length > 0
                            topMargin: ui.du(0.2)
                            text: nav.reelHudMetaLine
                            textStyle.color: Color.create("#D0D2D6")
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                    }
                    gestureHandlers: TapHandler {
                        onTapped: nav.reelHudDoOpenAuthor()
                    }
                }

                Label {
                    visible: nav.reelHudCaption.length > 0
                    topMargin: ui.du(0.3)
                    multiline: true
                    horizontalAlignment: HorizontalAlignment.Fill
                    text: nav.reelHudCaption
                    textStyle.color: Color.create("#F2F3F5")
                    textStyle.base: SystemDefaults.TextStyles.BodyText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    gestureHandlers: TapHandler {
                        onTapped: nav.reelHudDoComment()
                    }
                }

                Container {
                    topPadding: ui.du(1.0)
                    bottomPadding: ui.du(0.2)
                    horizontalAlignment: HorizontalAlignment.Fill
                    Label {
                        text: nav.reelHudStatsLine
                        textStyle.color: Color.create("#C7CACF")
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    gestureHandlers: TapHandler {
                        onTapped: nav.reelHudDoComment()
                    }
                }
            }

            // ===== AUTO-OVERLAY HUD PANEL 3/3: Right-side vertical action rail =====
            Container {
                visible: nav.reelKeepHud && nav.reelHudVisible && !nav.reelHasError
                horizontalAlignment: HorizontalAlignment.Right
                verticalAlignment: VerticalAlignment.Bottom
                rightMargin: ui.du(1.8)
                bottomMargin: ui.du(2.4)
                leftPadding: ui.du(0.8)
                rightPadding: ui.du(0.8)
                topPadding: ui.du(1.0)
                bottomPadding: ui.du(1.0)
                background: Color.create("#59000000")
                layout: StackLayout {
                    orientation: LayoutOrientation.TopToBottom
                }
                onTouch: nav.handleReelTouchEvent(event, false)

                Container {
                    horizontalAlignment: HorizontalAlignment.Center
                    minWidth: ui.du(11.0)
                    topPadding: ui.du(0.8)
                    bottomPadding: ui.du(1.0)
                    layout: StackLayout {
                        orientation: LayoutOrientation.TopToBottom
                    }
                    Container {
                        horizontalAlignment: HorizontalAlignment.Center
                        preferredWidth: ui.du(7.4)
                        preferredHeight: ui.du(7.4)
                        background: nav.reelHudLiked ? Color.create("#E6E7F3FF") : Color.create("#E6F0F2F5")
                        layout: DockLayout {}
                        ImageView {
                            imageSource: nav.reelHudRxIcon
                            preferredWidth: ui.du(4.6)
                            preferredHeight: ui.du(4.6)
                            scalingMethod: ScalingMethod.AspectFit
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                        }
                    }
                    Label {
                        topMargin: ui.du(0.5)
                        horizontalAlignment: HorizontalAlignment.Center
                        text: nav.reelHudLikeLabel
                        textStyle.color: nav.reelHudLiked ? Color.create("#4599FF") : Color.White
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    gestureHandlers: TapHandler {
                        onTapped: nav.reelHudDoLike()
                    }
                }

                Container {
                    horizontalAlignment: HorizontalAlignment.Center
                    minWidth: ui.du(11.0)
                    topPadding: ui.du(1.0)
                    bottomPadding: ui.du(1.0)
                    layout: StackLayout {
                        orientation: LayoutOrientation.TopToBottom
                    }
                    Container {
                        horizontalAlignment: HorizontalAlignment.Center
                        preferredWidth: ui.du(7.4)
                        preferredHeight: ui.du(7.4)
                        background: Color.create("#E6F0F2F5")
                        layout: DockLayout {}
                        ImageView {
                            imageSource: "asset:///icons/ic_comment.png"
                            preferredWidth: ui.du(4.6)
                            preferredHeight: ui.du(4.6)
                            scalingMethod: ScalingMethod.AspectFit
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                        }
                    }
                    Label {
                        topMargin: ui.du(0.5)
                        horizontalAlignment: HorizontalAlignment.Center
                        text: nav.reelHudCommentLabel
                        textStyle.color: Color.White
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    gestureHandlers: TapHandler {
                        onTapped: nav.reelHudDoComment()
                    }
                }

                Container {
                    horizontalAlignment: HorizontalAlignment.Center
                    minWidth: ui.du(11.0)
                    topPadding: ui.du(1.0)
                    bottomPadding: ui.du(1.0)
                    layout: StackLayout {
                        orientation: LayoutOrientation.TopToBottom
                    }
                    Container {
                        horizontalAlignment: HorizontalAlignment.Center
                        preferredWidth: ui.du(7.4)
                        preferredHeight: ui.du(7.4)
                        background: Color.create("#E6F0F2F5")
                        layout: DockLayout {}
                        ImageView {
                            imageSource: "asset:///icons/ic_react.png"
                            preferredWidth: ui.du(4.5)
                            preferredHeight: ui.du(4.5)
                            scalingMethod: ScalingMethod.AspectFit
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                        }
                    }
                    Label {
                        topMargin: ui.du(0.5)
                        horizontalAlignment: HorizontalAlignment.Center
                        text: "Cảm xúc"
                        textStyle.color: Color.White
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    gestureHandlers: TapHandler {
                        onTapped: nav.reelHudDoReact()
                    }
                }

                Container {
                    visible: nav.reelHudHasHD
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: ui.du(0.8)
                    minWidth: ui.du(8.8)
                    minHeight: ui.du(5.2)
                    leftPadding: ui.du(1.1)
                    rightPadding: ui.du(1.1)
                    topPadding: ui.du(0.65)
                    bottomPadding: ui.du(0.65)
                    background: (nav.reelQual === "HD") ? Color.create("#E62B8A3E") : Color.create("#D90866FF")
                    layout: DockLayout {}
                    Label {
                        text: (nav.reelQual === "HD") ? "HD ✓" : "HD"
                        horizontalAlignment: HorizontalAlignment.Center
                        verticalAlignment: VerticalAlignment.Center
                        textStyle.color: Color.White
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    gestureHandlers: TapHandler {
                        onTapped: nav.reelHudToggleHD()
                    }
                }

                Container {
                    horizontalAlignment: HorizontalAlignment.Center
                    topMargin: ui.du(0.8)
                    minWidth: ui.du(8.8)
                    minHeight: ui.du(5.0)
                    leftPadding: ui.du(1.1)
                    rightPadding: ui.du(1.1)
                    topPadding: ui.du(0.65)
                    bottomPadding: ui.du(0.65)
                    background: Color.create("#B32E3033")
                    layout: DockLayout {}
                    Label {
                        text: "Ngoài"
                        horizontalAlignment: HorizontalAlignment.Center
                        verticalAlignment: VerticalAlignment.Center
                        textStyle.color: Color.create("#E4E6EB")
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    gestureHandlers: TapHandler {
                        onTapped: nav.openReelExternal()
                    }
                }

                Label {
                    topMargin: ui.du(0.8)
                    horizontalAlignment: HorizontalAlignment.Center
                    text: nav.reelHudCounter
                    textStyle.color: Color.create("#D0D2D6")
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
            }
        }

        // Floating 7-reaction overlay tray
        Container {
            visible: nav.rxPickerOpen
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            background: Color.create("#66000000")
            layout: DockLayout {}
            gestureHandlers: TapHandler {
                onTapped: nav.closeReactionPicker()
            }

            Container {
                horizontalAlignment: HorizontalAlignment.Center
                verticalAlignment: VerticalAlignment.Center
                preferredWidth: 1360
                maxWidth: 1380
                background: (m10.dark ? Color.create("#3E4042") : Color.create("#DADDE1"))
                leftPadding: 2
                rightPadding: 2
                topPadding: 2
                bottomPadding: 3
                layout: DockLayout {}

                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                    leftPadding: ui.du(1.6)
                    rightPadding: ui.du(1.6)
                    topPadding: ui.du(2.0)
                    bottomPadding: ui.du(1.8)
                    layout: StackLayout {
                        orientation: LayoutOrientation.TopToBottom
                    }
                    gestureHandlers: TapHandler {
                        onTapped: {}
                    }

                    Container {
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(1.0)
                        rightPadding: ui.du(1.0)
                        bottomPadding: ui.du(1.2)
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        Label {
                            text: nav.rxTargetAuthor.length > 0 ? ("Cảm xúc cho " + nav.rxTargetAuthor) : "Chọn cảm xúc"
                            verticalAlignment: VerticalAlignment.Center
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        Label {
                            text: "Đóng"
                            verticalAlignment: VerticalAlignment.Center
                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            gestureHandlers: TapHandler {
                                onTapped: nav.closeReactionPicker()
                            }
                        }
                    }

                    Container {
                        horizontalAlignment: HorizontalAlignment.Fill
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: nav.rxTargetCur === 1 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            ImageView {
                                imageSource: "asset:///icons/rx_1.png"
                                preferredWidth: ui.du(8.2)
                                preferredHeight: ui.du(8.2)
                                scalingMethod: ScalingMethod.AspectFit
                                horizontalAlignment: HorizontalAlignment.Center
                            }
                            Label {
                                topMargin: ui.du(0.6)
                                text: "Thích"
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.textAlign: TextAlign.Center
                                textStyle.color: nav.rxTargetCur === 1 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: nav.rxTargetCur === 1 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.pickReactionFromTray(1)
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: nav.rxTargetCur === 2 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            ImageView {
                                imageSource: "asset:///icons/rx_2.png"
                                preferredWidth: ui.du(8.2)
                                preferredHeight: ui.du(8.2)
                                scalingMethod: ScalingMethod.AspectFit
                                horizontalAlignment: HorizontalAlignment.Center
                            }
                            Label {
                                topMargin: ui.du(0.6)
                                text: "Yêu"
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.textAlign: TextAlign.Center
                                textStyle.color: nav.rxTargetCur === 2 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: nav.rxTargetCur === 2 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.pickReactionFromTray(2)
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: nav.rxTargetCur === 16 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            ImageView {
                                imageSource: "asset:///icons/rx_16.png"
                                preferredWidth: ui.du(8.2)
                                preferredHeight: ui.du(8.2)
                                scalingMethod: ScalingMethod.AspectFit
                                horizontalAlignment: HorizontalAlignment.Center
                            }
                            Label {
                                topMargin: ui.du(0.6)
                                text: "Thương"
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.textAlign: TextAlign.Center
                                textStyle.color: nav.rxTargetCur === 16 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: nav.rxTargetCur === 16 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.pickReactionFromTray(16)
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: nav.rxTargetCur === 4 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            ImageView {
                                imageSource: "asset:///icons/rx_4.png"
                                preferredWidth: ui.du(8.2)
                                preferredHeight: ui.du(8.2)
                                scalingMethod: ScalingMethod.AspectFit
                                horizontalAlignment: HorizontalAlignment.Center
                            }
                            Label {
                                topMargin: ui.du(0.6)
                                text: "Haha"
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.textAlign: TextAlign.Center
                                textStyle.color: nav.rxTargetCur === 4 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: nav.rxTargetCur === 4 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.pickReactionFromTray(4)
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: nav.rxTargetCur === 3 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            ImageView {
                                imageSource: "asset:///icons/rx_3.png"
                                preferredWidth: ui.du(8.2)
                                preferredHeight: ui.du(8.2)
                                scalingMethod: ScalingMethod.AspectFit
                                horizontalAlignment: HorizontalAlignment.Center
                            }
                            Label {
                                topMargin: ui.du(0.6)
                                text: "Wow"
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.textAlign: TextAlign.Center
                                textStyle.color: nav.rxTargetCur === 3 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: nav.rxTargetCur === 3 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.pickReactionFromTray(3)
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: nav.rxTargetCur === 7 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            ImageView {
                                imageSource: "asset:///icons/rx_7.png"
                                preferredWidth: ui.du(8.2)
                                preferredHeight: ui.du(8.2)
                                scalingMethod: ScalingMethod.AspectFit
                                horizontalAlignment: HorizontalAlignment.Center
                            }
                            Label {
                                topMargin: ui.du(0.6)
                                text: "Buồn"
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.textAlign: TextAlign.Center
                                textStyle.color: nav.rxTargetCur === 7 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: nav.rxTargetCur === 7 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.pickReactionFromTray(7)
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: nav.rxTargetCur === 8 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            ImageView {
                                imageSource: "asset:///icons/rx_8.png"
                                preferredWidth: ui.du(8.2)
                                preferredHeight: ui.du(8.2)
                                scalingMethod: ScalingMethod.AspectFit
                                horizontalAlignment: HorizontalAlignment.Center
                            }
                            Label {
                                topMargin: ui.du(0.6)
                                text: "Phẫn nộ"
                                horizontalAlignment: HorizontalAlignment.Center
                                textStyle.textAlign: TextAlign.Center
                                textStyle.color: nav.rxTargetCur === 8 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: nav.rxTargetCur === 8 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: nav.pickReactionFromTray(8)
                            }
                        }
                    }

                    Container {
                        visible: nav.rxTargetCur > 0
                        topMargin: ui.du(1.4)
                        horizontalAlignment: HorizontalAlignment.Fill
                        background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                        topPadding: ui.du(1.2)
                        bottomPadding: ui.du(1.2)
                        layout: DockLayout {}
                        Label {
                            text: "Bỏ cảm xúc hiện tại"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            textStyle.color: (m10.dark ? Color.create("#FF6B6B") : Color.create("#C92A2A"))
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        gestureHandlers: TapHandler {
                            onTapped: nav.pickReactionFromTray(0)
                        }
                    }
                }
            }
        }
    }
}
