// FacebookX v0.4.36 - ProfilePage (Thong tin tai khoan + nut Nhan tin MessengerX + bai viet gan day)
import bb.cascades 1.4
import QtQuick 1.0 as QQ

Page {
    id: profilePage
    actionBarVisibility: ChromeVisibility.Hidden

    property bool isSubPage: true
    property bool isProfilePage: true
    property variant navPane: null
    property bool hostReady: false
    property string base: "http://127.0.0.1:47835"

    property string profileId: ""
    property string profileUsername: ""
    property string profileName: "Facebook"
    property string profileUrl: ""
    property string profileAvatarUrl: ""
    property bool profileHasAvatar: false
    property string profileAvatarUri: ""
    property string profileAvatarFallback: "asset:///icons/av_0.png"
    property string profileInitial: "F"
    property bool profileHasCover: false
    property string profileCoverUri: ""
    property string profileBio: ""
    property string profileCategory: ""
    property string profileFriends: ""
    property string profileFollowers: ""
    property string profileIntroText: ""
    property bool isSelfProfile: false
    property bool profileIsPage: false
    property bool profileCanMessage: true
    property bool profileHydrated: false
    property string profileMeta: ""
    property string profileError: ""
    property bool profileFromCache: false
    property bool profileFromSnapshot: false

    property bool profileLoading: false
    property bool profileLoadingMore: false
    property bool topupRetried: false
    property int topupTries: 0
    property bool messxBusy: false
    property int postCount: 0
    property bool hasMore: false
    property int batchSize: 20
    property int nextTriggerIdx: -1
    property bool userScrolled: false
    property bool listScrolling: false
    property int maxSeenIdx: -1
    property double moreAfterMs: 0
    property int reqGen: 0
    property int mediaSeq: 0
    property int mediaPending: 0
    property bool mediaPolling: false
    property int mediaErrors: 0

    function authToken() {
        return profilePage.hostReady ? profilePage.navPane.getToken() : ""
    }

    function toFileUri(p) {
        if (!p || p.length === 0) return ""
        return profilePage.hostReady ? profilePage.navPane.toFileUri(p) : ("file://" + p)
    }

    function syncLocalPost(postId, fbId, rxKey, reacts, comms, shares, cmJson) {
        if (!profilePage.hostReady) return
        profilePage.navPane.syncModelReaction(profModel, postId, fbId, rxKey, reacts, comms, shares, cmJson)
    }

    function stopTimers() {
        profMediaTimer.stop()
        profAvatarTimer.stop()
        profTopupRetryTimer.stop()
    }

    function makeHeaderRow() {
        var subParts = []
        if (profilePage.profileCategory.length > 0) subParts.push(profilePage.profileCategory)
        if (profilePage.profileUsername.length > 0) subParts.push("@" + profilePage.profileUsername)
        if (profilePage.profileId.length > 0) subParts.push("ID: " + profilePage.profileId)
        var statParts = []
        if (profilePage.profileFriends.length > 0) statParts.push(profilePage.profileFriends)
        if (profilePage.profileFollowers.length > 0) statParts.push(profilePage.profileFollowers)
        var postHead = profilePage.postCount > 0 ? ("Bài viết gần đây (" + profilePage.postCount + ")") : "Bài viết gần đây"
        var msgLbl = profilePage.messxBusy ? "Đang mở MessengerX..." : "Nhắn tin Messenger"
        var statusTxt = ""
        if (profilePage.profileLoading) {
            statusTxt = "Đang tải đầy đủ thông tin tài khoản..."
        } else if (profilePage.profileLoadingMore && profilePage.postCount <= 3) {
            statusTxt = "Đang tải thêm bài viết gần đây..."
        } else if (profilePage.profileError.length > 0) {
            statusTxt = profilePage.profileError
        } else if (profilePage.profileFromSnapshot) {
            statusTxt = (profilePage.profileMeta.length > 0 ? (profilePage.profileMeta + " · ") : "Bản đã lưu · ") + "chạm Tải lại để cập nhật mới."
        }
        return {
            "rowType": "header",
            "rowIdx": -1,
            "isMore": true,
            "postId": "",
            "name": profilePage.profileName.length > 0 ? profilePage.profileName : "Facebook",
            "subLine": subParts.join("  ·  "),
            "hasSub": subParts.length > 0,
            "hasAvatar": profilePage.profileHasAvatar,
            "avatarUri": profilePage.profileAvatarUri,
            "avatarFallback": profilePage.profileAvatarFallback.length > 0 ? profilePage.profileAvatarFallback : "asset:///icons/av_0.png",
            "initial": profilePage.profileInitial.length > 0 ? profilePage.profileInitial : "F",
            "hasCover": profilePage.profileHasCover,
            "coverUri": profilePage.profileCoverUri,
            "bio": profilePage.profileBio,
            "hasBio": profilePage.profileBio.length > 0,
            "statsLine": statParts.join("  ·  "),
            "hasStats": statParts.length > 0,
            "introText": profilePage.profileIntroText,
            "hasIntro": profilePage.profileIntroText.length > 0,
            "canMessage": profilePage.profileCanMessage,
            "messxBusy": profilePage.messxBusy,
            "msgLabel": msgLbl,
            "hasUrl": profilePage.profileUrl.length > 0,
            "loading": profilePage.profileLoading,
            "statusText": statusTxt,
            "hasStatus": statusTxt.length > 0,
            "postHeading": postHead
        }
    }

    function makePostCard(rawIt, idx) {
        var norm = profilePage.hostReady ? profilePage.navPane.normalizePost(rawIt, idx) : null
        if (!norm) return null
        norm.rowType = "post"
        norm.rowIdx = idx
        norm.hasGroupHeader = false
        norm.headerTitle = norm.authorName
        norm.headerSub = norm.metaLine
        if ((!norm.authorId || norm.authorId.length === 0) && profilePage.profileId.length > 0) {
            norm.authorId = profilePage.profileId
        }
        if ((!norm.authorUrl || norm.authorUrl.length === 0) && profilePage.profileUrl.length > 0) {
            norm.authorUrl = profilePage.profileUrl
        }
        return norm
    }

    function makeMoreRowLocal(busy) {
        return {
            "rowType": "more",
            "rowIdx": -1,
            "isMore": true,
            "postId": "",
            "loading": !!busy,
            "label": busy ? ("Đang tải thêm " + profilePage.batchSize + " bài...") : "Tải thêm bài viết"
        }
    }

    function makeEmptyRowLocal() {
        var msg = profilePage.profileLoading ? "Đang tải bài viết gần đây..." : "Chưa có bài viết công khai hiển thị. Chạm để tải lại."
        return {
            "rowType": "empty",
            "rowIdx": -1,
            "isMore": true,
            "postId": "",
            "loading": profilePage.profileLoading,
            "label": msg
        }
    }

    function updateHeaderOnly() {
        if (profModel.size() <= 0) {
            profModel.append(profilePage.makeHeaderRow())
            return
        }
        profModel.replace(0, profilePage.makeHeaderRow())
    }

    function setTailMoreBusy(busy) {
        var sz = profModel.size()
        if (sz <= 1) return
        var tail = profModel.value(sz - 1)
        if (!tail || tail.rowType !== "more") return
        profModel.replace(sz - 1, profilePage.makeMoreRowLocal(busy))
    }

    function applyProfileMeta(info) {
        if (!info) return
        if (info.id && ("" + info.id).length > 0) profilePage.profileId = "" + info.id
        if (info.username && ("" + info.username).length > 0) profilePage.profileUsername = "" + info.username
        if (info.name && ("" + info.name).length > 0 && info.name !== "Facebook") profilePage.profileName = "" + info.name
        if (info.url && ("" + info.url).length > 0) profilePage.profileUrl = "" + info.url
        if (info.avatar_url && ("" + info.avatar_url).length > 0) profilePage.profileAvatarUrl = "" + info.avatar_url
        var avLoc = info.avatar_local ? ("" + info.avatar_local) : ""
        if (avLoc.length > 0) {
            profilePage.profileAvatarUri = profilePage.toFileUri(avLoc)
            profilePage.profileHasAvatar = true
        }
        var covLoc = info.cover_local ? ("" + info.cover_local) : ""
        if (covLoc.length > 0) {
            profilePage.profileCoverUri = profilePage.toFileUri(covLoc)
            profilePage.profileHasCover = true
        }
        if (profilePage.hostReady && profilePage.profileName.length > 0) {
            profilePage.profileInitial = profilePage.navPane.pickInitial(profilePage.profileName)
            profilePage.profileAvatarFallback = profilePage.navPane.pickAvatarFallback(profilePage.profileName)
        }
        profilePage.profileMeta = info.meta ? ("" + info.meta) : ""
        profilePage.profileBio = info.bio ? ("" + info.bio) : ""
        profilePage.profileCategory = info.category ? ("" + info.category) : ""
        profilePage.profileFriends = info.friends_label ? ("" + info.friends_label) : ""
        profilePage.profileFollowers = info.followers_label ? ("" + info.followers_label) : ""
        var intros = (info.intro_items && info.intro_items.length > 0) ? info.intro_items : []
        if (intros.length > 0) {
            var lines = []
            for (var i = 0; i < intros.length; i++) {
                var s = intros[i] ? ("" + intros[i]) : ""
                if (s.length > 0) lines.push("• " + s)
            }
            profilePage.profileIntroText = lines.join("\n")
        } else {
            profilePage.profileIntroText = ""
        }
        profilePage.profileIsPage = !!info.is_page
        profilePage.profileCanMessage = (typeof info.can_message === "boolean") ? info.can_message : true
        profilePage.profileHydrated = !!info.hydrated
        if (info.meta && ("" + info.meta).length > 0) profilePage.profileMeta = "" + info.meta
    }

    function applyPosts(list, hasMoreFlag, replaceAll) {
        var arr = (list && list.length > 0) ? list : []
        if (replaceAll) {
            profModel.clear()
            profModel.append(profilePage.makeHeaderRow())
            var count = 0
            for (var i = 0; i < arr.length; i++) {
                var c = profilePage.makePostCard(arr[i], count)
                if (c) {
                    profModel.append(c)
                    count = count + 1
                }
            }
            profilePage.postCount = count
            profilePage.updateHeaderOnly()
            if (count === 0) {
                profModel.append(profilePage.makeEmptyRowLocal())
            } else if (hasMoreFlag) {
                profModel.append(profilePage.makeMoreRowLocal(false))
            }
            return count
        }
        // Append delta rows in place
        var sz = profModel.size()
        if (sz > 1) {
            var tail = profModel.value(sz - 1)
            if (tail && (tail.rowType === "more" || tail.rowType === "empty")) {
                profModel.removeAt(sz - 1)
            }
        }
        var seen = {}
        var curN = profModel.size()
        for (var k = 1; k < curN; k++) {
            var ex = profModel.value(k)
            if (ex && ex.postId && ex.postId.length > 0) seen["" + ex.postId] = true
        }
        var added = 0
        for (var j = 0; j < arr.length; j++) {
            var raw = arr[j]
            var pid = (raw && raw.id) ? ("" + raw.id) : ""
            if (pid.length > 0 && seen[pid]) continue
            var card = profilePage.makePostCard(raw, profilePage.postCount + added)
            if (card) {
                if (pid.length > 0) seen[pid] = true
                profModel.append(card)
                added = added + 1
            }
        }
        profilePage.postCount = profilePage.postCount + added
        profilePage.updateHeaderOnly()
        if (profilePage.postCount === 0) {
            profModel.append(profilePage.makeEmptyRowLocal())
        } else if (hasMoreFlag) {
            profModel.append(profilePage.makeMoreRowLocal(false))
        }
        return added
    }

    function startMediaPoll(seq, pending) {
        if (typeof seq === "number" && seq > profilePage.mediaSeq && pending === 0) {
            profilePage.mediaPending = 1
        } else {
            profilePage.mediaPending = (typeof pending === "number" && pending > 0) ? pending : 0
        }
        profilePage.mediaErrors = 0
        if (profilePage.mediaPending > 0 && !profilePage.mediaPolling) {
            profMediaTimer.start()
        }
    }

    function pollMedia() {
        if (profilePage.mediaPolling || !profilePage.hostReady) return
        profilePage.mediaPolling = true
        var myGen = profilePage.reqGen
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            profilePage.mediaPolling = false
            if (profilePage.reqGen !== myGen) return
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) {
                profilePage.mediaErrors = profilePage.mediaErrors + 1
                if (profilePage.mediaErrors < 4 && profilePage.mediaPending > 0) {
                    profMediaTimer.start()
                }
                return
            }
            profilePage.mediaErrors = 0
            if (r.updates && r.updates.length > 0) {
                profilePage.navPane.patchModelMedia(profModel, r.updates)
            }
            if (typeof r.seq === "number" && r.seq < profilePage.mediaSeq) {
                profilePage.mediaSeq = 0
                profilePage.mediaPending = (typeof r.pending === "number" && r.pending > 0) ? r.pending : (r.seq > 0 ? 1 : 0)
                if (profilePage.mediaPending > 0) {
                    profMediaTimer.start()
                }
                return
            }
            if (typeof r.seq === "number" && r.seq > profilePage.mediaSeq) {
                profilePage.mediaSeq = r.seq
            }
            profilePage.mediaPending = (typeof r.pending === "number" && r.pending > 0) ? r.pending : 0
            if (profilePage.mediaPending > 0) {
                profMediaTimer.start()
            }
        }
        var url = profilePage.base + "/api/media/status?stream=profile&since=" + profilePage.mediaSeq
        x.open("GET", url, true)
        var tok = profilePage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function refreshCachedHeaderMedia() {
        if (profilePage.profileLoading) return
        var myGen = profilePage.reqGen
        var qs = "id=" + encodeURIComponent(profilePage.profileId) +
            "&url=" + encodeURIComponent(profilePage.profileUrl) +
            "&name=" + encodeURIComponent(profilePage.profileName) +
            "&header_only=1"
        if (profilePage.isSelfProfile || profilePage.profileId === "me") qs = qs + "&self=1"
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            if (profilePage.reqGen !== myGen) return
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (r && r.ok && r.profile) {
                var hadCov = profilePage.profileHasCover
                var oldAv = profilePage.profileAvatarUri
                var covLoc = r.profile.cover_local ? ("" + r.profile.cover_local) : ""
                var avLoc = r.profile.avatar_local ? ("" + r.profile.avatar_local) : ""
                if (covLoc.length > 0) {
                    profilePage.profileCoverUri = profilePage.toFileUri(covLoc)
                    profilePage.profileHasCover = true
                }
                if (avLoc.length > 0) {
                    profilePage.profileAvatarUri = profilePage.toFileUri(avLoc)
                    profilePage.profileHasAvatar = true
                }
                if (profilePage.profileHasCover !== hadCov || profilePage.profileAvatarUri !== oldAv) {
                    profilePage.updateHeaderOnly()
                }
            }
        }
        x.open("GET", profilePage.base + "/api/profile?" + qs, true)
        var tok = profilePage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function loadLocalSeed(myGen) {
        var qs = "kind=profile&id=" + encodeURIComponent(profilePage.profileId) + "&url=" + encodeURIComponent(profilePage.profileUrl)
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            if (profilePage.reqGen !== myGen || !profilePage.profileLoading || profilePage.postCount > 0) return
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) return
            if (r.profile) profilePage.applyProfileMeta(r.profile)
            if (r.posts && r.posts.length > 0) {
                profilePage.applyPosts(r.posts, true, true)
                profilePage.setTailMoreBusy(true)
            }
        }
        x.open("GET", profilePage.base + "/api/local/seed?" + qs, true)
        var tok = profilePage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function reload(forceRefresh) {
        if (profilePage.profileLoading) return
        profilePage.stopTimers()
        profilePage.reqGen = profilePage.reqGen + 1
        var myGen = profilePage.reqGen
        profilePage.profileLoading = true
        profilePage.profileLoadingMore = false
        profilePage.topupRetried = false
        profilePage.topupTries = 0
        profTopupRetryTimer.stop()
        profilePage.profileError = ""
        profilePage.mediaSeq = 0
        profilePage.nextTriggerIdx = -1
        profilePage.userScrolled = false
        profilePage.maxSeenIdx = -1
        profilePage.moreAfterMs = 0
        if (profModel.size() === 0) {
            profModel.append(profilePage.makeHeaderRow())
            profModel.append(profilePage.makeEmptyRowLocal())
        } else {
            profilePage.updateHeaderOnly()
        }
        if (!forceRefresh && profilePage.postCount === 0) profilePage.loadLocalSeed(myGen)
        var qs = "id=" + encodeURIComponent(profilePage.profileId) +
            "&url=" + encodeURIComponent(profilePage.profileUrl) +
            "&name=" + encodeURIComponent(profilePage.profileName) +
            "&avatar=" + encodeURIComponent(profilePage.profileAvatarUrl) +
            "&batch=" + profilePage.batchSize
        if (profilePage.isSelfProfile || profilePage.profileId === "me") qs = qs + "&self=1"
        if (forceRefresh) qs = qs + "&refresh=1"
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            if (profilePage.reqGen !== myGen) return
            profilePage.profileLoading = false
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) {
                profilePage.profileError = (r && r.error) ? r.error : ("Chưa tải được thông tin tài khoản (HTTP " + x.status + ").")
                profilePage.updateHeaderOnly()
                if (profilePage.postCount === 0 && profModel.size() > 1) {
                    profModel.replace(1, profilePage.makeEmptyRowLocal())
                } else if (profilePage.postCount > 0) {
                    profilePage.setTailMoreBusy(false)
                }
                return
            }
            profilePage.profileFromCache = !!r.from_cache
            profilePage.profileFromSnapshot = !!r.from_snapshot
            if (r.is_self) {
                profilePage.isSelfProfile = true
                profilePage.profileCanMessage = false
            }
            if (r.profile) {
                profilePage.applyProfileMeta(r.profile)
            }
            if (r.partial && r.error) {
                profilePage.profileError = "Đang hiển thị thông tin cơ bản (" + r.error + ")."
            }
            var hm = !!r.has_more
            profilePage.hasMore = hm
            profilePage.applyPosts(r.posts, hm, true)
            profilePage.nextTriggerIdx = (hm && profilePage.postCount > 0) ? 0 : -1
            profilePage.startMediaPoll(r.media_seq, r.media_pending)
            if (r.profile && !profilePage.profileHasCover && r.profile.cover_url && ("" + r.profile.cover_url).length > 0) {
                profAvatarTimer.start()
            }
            if (r.needs_topup && hm && profilePage.postCount < profilePage.batchSize) {
                profilePage.loadMore(true)
            }
        }
        x.open("GET", profilePage.base + "/api/profile?" + qs, true)
        var tok = profilePage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function loadMore(isTopup) {
        if (profilePage.profileLoading || profilePage.profileLoadingMore || !profilePage.hasMore) return
        var myGen = profilePage.reqGen
        profilePage.profileLoadingMore = true
        profilePage.setTailMoreBusy(true)
        if (isTopup) profilePage.updateHeaderOnly()
        var prevCnt = profilePage.postCount
        var reqBatch = profilePage.batchSize
        if (isTopup && prevCnt > 0 && prevCnt < profilePage.batchSize) {
            reqBatch = profilePage.batchSize - prevCnt
            if (reqBatch < 4) reqBatch = 4
        }
        var qs = "id=" + encodeURIComponent(profilePage.profileId) +
            "&url=" + encodeURIComponent(profilePage.profileUrl) +
            "&more=1&delta_only=1&batch=" + reqBatch
        if (isTopup) qs = qs + "&topup=1"
        if (profilePage.isSelfProfile || profilePage.profileId === "me") qs = qs + "&self=1"
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            if (profilePage.reqGen !== myGen) return
            profilePage.profileLoadingMore = false
            var now = (new Date()).getTime()
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) {
                profilePage.moreAfterMs = now + 7000
                profilePage.setTailMoreBusy(false)
                if (isTopup) profilePage.updateHeaderOnly()
                if (r && r.error && profilePage.hostReady) {
                    profilePage.navPane.showToast(r.error)
                }
                return
            }
            var hm = !!r.has_more
            profilePage.hasMore = hm
            var delta = r.delta_mode ? (r.delta ? r.delta : []) : (r.posts ? r.posts : [])
            var added = profilePage.applyPosts(delta, hm, false)
            if (hm && profilePage.postCount > 0) {
                if (added > 0) {
                    var pTrig = profilePage.postCount - 3
                    if (pTrig < 1) pTrig = 1
                    profilePage.nextTriggerIdx = isTopup ? 1 : pTrig
                    profilePage.moreAfterMs = now + 450
                } else {
                    profilePage.nextTriggerIdx = profilePage.postCount - 1
                    profilePage.moreAfterMs = now + 7000
                }
            } else {
                profilePage.nextTriggerIdx = -1
            }
            profilePage.startMediaPoll(r.media_seq, r.media_pending)
            if (isTopup && added > 0 && hm && profilePage.postCount < 7 && profilePage.topupTries < 1) {
                profilePage.topupTries = profilePage.topupTries + 1
                profilePage.loadMore(true)
                return
            }
            if (isTopup && added === 0 && hm && !profilePage.topupRetried) {
                profilePage.topupRetried = true
                profTopupRetryTimer.stop()
                profTopupRetryTimer.start()
            }
            if (isTopup && profilePage.userScrolled) {
                profilePage.noteRowBound(profilePage.maxSeenIdx)
            }
        }
        x.open("GET", profilePage.base + "/api/profile?" + qs, true)
        var tok = profilePage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function noteRowBound(idx) {
        if (typeof idx !== "number" || idx < 0) return
        if (idx > profilePage.maxSeenIdx) profilePage.maxSeenIdx = idx
        if (!profilePage.userScrolled) return
        if (!profilePage.hasMore || profilePage.profileLoading || profilePage.profileLoadingMore) return
        if (profilePage.nextTriggerIdx < 0 || profilePage.maxSeenIdx < profilePage.nextTriggerIdx) return
        var now = (new Date()).getTime()
        if (now < profilePage.moreAfterMs) return
        profilePage.loadMore(false)
    }

    function startMessXChat() {
        if (profilePage.messxBusy || !profilePage.hostReady) return
        profilePage.messxBusy = true
        profilePage.updateHeaderOnly()
        profilePage.navPane.openMessXChat(profilePage.profileId, profilePage.profileUrl, profilePage.profileName, function(resolvedId) {
            profilePage.messxBusy = false
            if (resolvedId && resolvedId.length > 0 && profilePage.profileId.length === 0) {
                profilePage.profileId = resolvedId
            }
            profilePage.updateHeaderOnly()
        })
    }

    attachedObjects: [
        ArrayDataModel {
            id: profModel
        },
        QQ.Timer {
            id: profMediaTimer
            interval: 400
            repeat: false
            onTriggered: profilePage.pollMedia()
        },
        QQ.Timer {
            id: profAvatarTimer
            interval: 1800
            repeat: false
            onTriggered: profilePage.refreshCachedHeaderMedia()
        },
        QQ.Timer {
            id: profTopupRetryTimer
            interval: 900
            repeat: false
            onTriggered: profilePage.loadMore(true)
        }
    ]

    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
        layout: StackLayout {
            orientation: LayoutOrientation.TopToBottom
        }

        // Top navigation bar
        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
            leftPadding: ui.du(1.6)
            rightPadding: ui.du(2.0)
            topPadding: ui.du(1.4)
            bottomPadding: ui.du(1.4)
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            Container {
                preferredWidth: ui.du(7.8)
                preferredHeight: ui.du(7.2)
                verticalAlignment: VerticalAlignment.Center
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
                    onTapped: {
                        profilePage.stopTimers()
                        if (profilePage.hostReady) profilePage.navPane.pop()
                    }
                }
            }
            Label {
                leftMargin: ui.du(0.8)
                rightMargin: ui.du(1.2)
                verticalAlignment: VerticalAlignment.Center
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                text: profilePage.profileName.length > 0 ? profilePage.profileName : "Trang cá nhân"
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
                topPadding: ui.du(0.9)
                bottomPadding: ui.du(0.9)
                Label {
                    text: profilePage.profileLoading ? "..." : "Tải lại"
                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
                gestureHandlers: TapHandler {
                    onTapped: profilePage.reload(true)
                }
            }
        }
        Container {
            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
            preferredHeight: 1
            horizontalAlignment: HorizontalAlignment.Fill
        }

        // Scrollable profile header + recent posts
        ListView {
            id: profList
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            horizontalAlignment: HorizontalAlignment.Fill
            dataModel: profModel
            scrollRole: ScrollRole.Main

            function itemType(data, indexPath) {
                return (data && data.rowType) ? data.rowType : "post"
            }
            function doMessage() {
                profilePage.startMessXChat()
            }
            function doOpenBrowser() {
                if (profilePage.profileUrl.length === 0) return
                try { Qt.openUrlExternally(profilePage.profileUrl) } catch (e) {}
            }
            function doReload() {
                profilePage.reload(true)
            }
            function doMore() {
                profilePage.loadMore(false)
            }
            function doLike(item) {
                if (profilePage.hostReady) profilePage.navPane.quickToggleLike(item)
            }
            function doComment(item) {
                if (profilePage.hostReady) profilePage.navPane.openPostDetail(item)
            }
            function doOpenPhoto(item, idx) {
                if (profilePage.hostReady && item) profilePage.navPane.openPhotoViewerEx(item.imagesJson, item.imagesLocalJson, idx, !!(item.hasVideo || item.hasPlayable), (typeof item.videoSlot === "number") ? item.videoSlot : -1)
            }
            function doPlayVideo(item, qual) {
                if (profilePage.hostReady && item && item.videoKey) profilePage.navPane.playVideo(item.videoKey, qual)
            }
            function noteRowBound(idx) {
                profilePage.noteRowBound(idx)
            }

            attachedObjects: [
                ListScrollStateHandler {
                    onScrollingChanged: {
                        profilePage.listScrolling = scrolling
                        if (scrolling) {
                            profilePage.userScrolled = true
                            profilePage.noteRowBound(profilePage.maxSeenIdx)
                        }
                    }
                    onAtEndChanged: {
                        if (atEnd && profilePage.userScrolled) {
                            profilePage.loadMore(false)
                        }
                    }
                }
            ]

            listItemComponents: [
                ListItemComponent {
                    type: "header"
                    Container {
                        id: pHdrRoot
                        minWidth: 1440
                        preferredWidth: 1440
                        maxWidth: 1440
                        horizontalAlignment: HorizontalAlignment.Fill
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        layout: StackLayout {
                            orientation: LayoutOrientation.TopToBottom
                        }

                        // Cover banner
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            preferredHeight: (ListItemData && ListItemData.hasCover) ? ui.du(24.0) : ui.du(10.5)
                            background: (m10.dark ? Color.create("#2D4563") : Color.create("#D8E6FF"))
                            layout: DockLayout {}
                            ImageView {
                                visible: ListItemData ? !!ListItemData.hasCover : false
                                imageSource: (ListItemData && ListItemData.hasCover) ? ListItemData.coverUri : ""
                                horizontalAlignment: HorizontalAlignment.Fill
                                verticalAlignment: VerticalAlignment.Fill
                                scalingMethod: ScalingMethod.AspectFill
                            }
                        }

                        // Avatar + Identity + MessengerX CTA
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(2.8)
                            rightPadding: ui.du(2.8)
                            topPadding: ui.du(2.0)
                            bottomPadding: ui.du(2.2)
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }

                            Container {
                                horizontalAlignment: HorizontalAlignment.Fill
                                layout: StackLayout {
                                    orientation: LayoutOrientation.LeftToRight
                                }
                                Container {
                                    preferredWidth: ui.du(14.8)
                                    preferredHeight: ui.du(14.8)
                                    minWidth: ui.du(14.8)
                                    minHeight: ui.du(14.8)
                                    verticalAlignment: VerticalAlignment.Center
                                    layout: DockLayout {}
                                    ImageView {
                                        visible: ListItemData ? !!ListItemData.hasAvatar : false
                                        imageSource: (ListItemData && ListItemData.hasAvatar) ? ListItemData.avatarUri : ""
                                        preferredWidth: ui.du(14.4)
                                        preferredHeight: ui.du(14.4)
                                        scalingMethod: ScalingMethod.AspectFit
                                        horizontalAlignment: HorizontalAlignment.Center
                                        verticalAlignment: VerticalAlignment.Center
                                    }
                                    ImageView {
                                        visible: ListItemData ? !ListItemData.hasAvatar : true
                                        imageSource: (ListItemData && ListItemData.avatarFallback) ? ListItemData.avatarFallback : "asset:///icons/av_0.png"
                                        preferredWidth: ui.du(14.4)
                                        preferredHeight: ui.du(14.4)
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
                                        textStyle.base: SystemDefaults.TextStyles.BodyText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                                Container {
                                    leftMargin: ui.du(2.2)
                                    verticalAlignment: VerticalAlignment.Center
                                    layoutProperties: StackLayoutProperties {
                                        spaceQuota: 1
                                    }
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.TopToBottom
                                    }
                                    Label {
                                        multiline: true
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        bottomMargin: 0
                                        text: (ListItemData && ListItemData.name) ? ListItemData.name : "Facebook"
                                        textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                        textStyle.fontWeight: FontWeight.Bold
                                        textStyle.base: SystemDefaults.TextStyles.BodyText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                    Label {
                                        visible: ListItemData ? !!ListItemData.hasSub : false
                                        multiline: true
                                        topMargin: ui.du(0.4)
                                        bottomMargin: 0
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        text: (ListItemData && ListItemData.subLine) ? ListItemData.subLine : ""
                                        textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                    Label {
                                        visible: ListItemData ? !!ListItemData.hasStats : false
                                        multiline: true
                                        topMargin: ui.du(0.5)
                                        bottomMargin: 0
                                        horizontalAlignment: HorizontalAlignment.Fill
                                        text: (ListItemData && ListItemData.statsLine) ? ListItemData.statsLine : ""
                                        textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                        textStyle.fontWeight: FontWeight.Bold
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                            }

                            Label {
                                visible: ListItemData ? !!ListItemData.hasBio : false
                                topMargin: ui.du(1.8)
                                multiline: true
                                horizontalAlignment: HorizontalAlignment.Fill
                                text: (ListItemData && ListItemData.bio) ? ListItemData.bio : ""
                                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }

                            // Primary CTA: open direct chat inside MessengerX
                            Container {
                                visible: ListItemData ? !!ListItemData.canMessage : true
                                topMargin: ui.du(2.2)
                                horizontalAlignment: HorizontalAlignment.Fill
                                preferredHeight: ui.du(8.2)
                                background: (ListItemData && ListItemData.messxBusy) ? Color.create("#5B9BFF") : Color.create("#0866FF")
                                layout: DockLayout {}
                                Container {
                                    horizontalAlignment: HorizontalAlignment.Center
                                    verticalAlignment: VerticalAlignment.Center
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.LeftToRight
                                    }
                                    ActivityIndicator {
                                        visible: ListItemData ? !!ListItemData.messxBusy : false
                                        running: ListItemData ? !!ListItemData.messxBusy : false
                                        preferredWidth: ui.du(4.2)
                                        preferredHeight: ui.du(4.2)
                                        rightMargin: ui.du(1.2)
                                        verticalAlignment: VerticalAlignment.Center
                                    }
                                    Container {
                                        visible: ListItemData ? !ListItemData.messxBusy : true
                                        preferredWidth: ui.du(4.8)
                                        preferredHeight: ui.du(4.8)
                                        rightMargin: ui.du(1.2)
                                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                        verticalAlignment: VerticalAlignment.Center
                                        layout: DockLayout {}
                                        ImageView {
                                            imageSource: "asset:///icons/ic_messx_blue.png"
                                            preferredWidth: ui.du(3.8)
                                            preferredHeight: ui.du(3.8)
                                            scalingMethod: ScalingMethod.AspectFit
                                            horizontalAlignment: HorizontalAlignment.Center
                                            verticalAlignment: VerticalAlignment.Center
                                        }
                                    }
                                    Label {
                                        text: (ListItemData && ListItemData.msgLabel) ? ListItemData.msgLabel : "Nhắn tin Messenger"
                                        verticalAlignment: VerticalAlignment.Center
                                        textStyle.color: Color.White
                                        textStyle.fontWeight: FontWeight.Bold
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: pHdrRoot.ListItem.view.doMessage()
                                }
                            }

                            // Secondary action: open Facebook profile URL externally
                            Container {
                                visible: ListItemData ? !!ListItemData.hasUrl : false
                                topMargin: ui.du(1.2)
                                horizontalAlignment: HorizontalAlignment.Fill
                                preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 8.2 : 7.2)
                                background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                                layout: DockLayout {}
                                Label {
                                    text: "Mở trang gốc trên trình duyệt"
                                    horizontalAlignment: HorizontalAlignment.Center
                                    verticalAlignment: VerticalAlignment.Center
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: pHdrRoot.ListItem.view.doOpenBrowser()
                                }
                            }

                            // Loading or notice line
                            Container {
                                visible: ListItemData ? !!ListItemData.hasStatus : false
                                topMargin: ui.du(1.6)
                                horizontalAlignment: HorizontalAlignment.Fill
                                background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                                leftPadding: ui.du(1.8)
                                rightPadding: ui.du(1.8)
                                topPadding: ui.du(1.1)
                                bottomPadding: ui.du(1.1)
                                layout: StackLayout {
                                    orientation: LayoutOrientation.LeftToRight
                                }
                                ActivityIndicator {
                                    visible: ListItemData ? !!ListItemData.loading : false
                                    running: ListItemData ? !!ListItemData.loading : false
                                    preferredWidth: ui.du(3.8)
                                    preferredHeight: ui.du(3.8)
                                    rightMargin: ui.du(1.1)
                                    verticalAlignment: VerticalAlignment.Center
                                }
                                Label {
                                    multiline: true
                                    verticalAlignment: VerticalAlignment.Center
                                    layoutProperties: StackLayoutProperties {
                                        spaceQuota: 1
                                    }
                                    text: (ListItemData && ListItemData.statusText) ? ListItemData.statusText : ""
                                    textStyle.color: (m10.dark ? Color.create("#C7CACF") : Color.create("#4B4F56"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                            }
                        }

                        // Intro details section
                        Container {
                            visible: ListItemData ? !!ListItemData.hasIntro : false
                            horizontalAlignment: HorizontalAlignment.Fill
                            background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                            preferredHeight: ui.du(0.8)
                        }
                        Container {
                            visible: ListItemData ? !!ListItemData.hasIntro : false
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(2.8)
                            rightPadding: ui.du(2.8)
                            topPadding: ui.du(1.8)
                            bottomPadding: ui.du(2.0)
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }
                            Label {
                                text: "Giới thiệu"
                                bottomMargin: ui.du(0.8)
                                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            Label {
                                multiline: true
                                horizontalAlignment: HorizontalAlignment.Fill
                                text: (ListItemData && ListItemData.introText) ? ListItemData.introText : ""
                                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#1C1E21"))
                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }

                        // Posts section heading
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                            preferredHeight: ui.du(0.9)
                        }
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                            leftPadding: ui.du(2.8)
                            rightPadding: ui.du(2.8)
                            topPadding: ui.du(1.6)
                            bottomPadding: ui.du(1.2)
                            Label {
                                text: (ListItemData && ListItemData.postHeading) ? ListItemData.postHeading : "Bài viết gần đây"
                                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                            preferredHeight: 1
                        }
                    }
                },

                ListItemComponent {
                    type: "post"
                    Container {
                        id: pCardRoot
                        minWidth: 1440
                        preferredWidth: 1440
                        maxWidth: 1440
                        horizontalAlignment: HorizontalAlignment.Fill
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        layout: StackLayout {
                            orientation: LayoutOrientation.TopToBottom
                        }

                        property int boundIdx: (ListItemData && typeof ListItemData.rowIdx === "number") ? ListItemData.rowIdx : -1
                        onBoundIdxChanged: {
                            if (boundIdx >= 0 && pCardRoot.ListItem && pCardRoot.ListItem.view) {
                                pCardRoot.ListItem.view.noteRowBound(boundIdx)
                            }
                        }

                        // Post header
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(2.4)
                            rightPadding: ui.du(2.4)
                            topPadding: ui.du(1.8)
                            layout: StackLayout {
                                orientation: LayoutOrientation.LeftToRight
                            }
                            Container {
                                preferredWidth: ui.du(7.2)
                                preferredHeight: ui.du(7.2)
                                verticalAlignment: VerticalAlignment.Center
                                layout: DockLayout {}
                                ImageView {
                                    visible: ListItemData ? !!ListItemData.hasAvatar : false
                                    imageSource: (ListItemData && ListItemData.hasAvatar) ? ListItemData.avatarUri : ""
                                    preferredWidth: ui.du(7.2)
                                    preferredHeight: ui.du(7.2)
                                    scalingMethod: ScalingMethod.AspectFit
                                }
                                ImageView {
                                    visible: ListItemData ? !ListItemData.hasAvatar : true
                                    imageSource: (ListItemData && ListItemData.avatarFallback) ? ListItemData.avatarFallback : "asset:///icons/av_0.png"
                                    preferredWidth: ui.du(7.2)
                                    preferredHeight: ui.du(7.2)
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
                                    bottomMargin: 0
                                    text: ListItemData ? (ListItemData.headerTitle ? ListItemData.headerTitle : ListItemData.authorName) : ""
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Label {
                                    visible: ListItemData ? !!ListItemData.hasMeta : false
                                    topMargin: ui.du(0.2)
                                    text: ListItemData ? ListItemData.metaLine : ""
                                    textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                            }
                            gestureHandlers: TapHandler {
                                onTapped: pCardRoot.ListItem.view.doComment(ListItemData)
                            }
                        }

                        // Body text
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(2.4)
                            rightPadding: ui.du(2.4)
                            topPadding: ui.du(1.2)
                            Label {
                                multiline: true
                                horizontalAlignment: HorizontalAlignment.Fill
                                text: ListItemData ? ListItemData.text : ""
                                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: pCardRoot.ListItem.view.doComment(ListItemData)
                            }
                        }

                        // Single photo
                        Container {
                            visible: ListItemData ? (!!ListItemData.hasImage && !ListItemData.hasImage2) : false
                            topMargin: ui.du(1.4)
                            horizontalAlignment: HorizontalAlignment.Fill
                            background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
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
                                preferredWidth: ui.du(11)
                                preferredHeight: ui.du(11)
                                scalingMethod: ScalingMethod.AspectFit
                                horizontalAlignment: HorizontalAlignment.Center
                                verticalAlignment: VerticalAlignment.Center
                            }
                            Container {
                                visible: ListItemData ? !!ListItemData.hasExtraPhotos : false
                                horizontalAlignment: HorizontalAlignment.Right
                                verticalAlignment: VerticalAlignment.Bottom
                                rightMargin: ui.du(1.8)
                                bottomMargin: ui.du(1.8)
                                background: Color.create("#AA000000")
                                leftPadding: ui.du(1.6)
                                rightPadding: ui.du(1.6)
                                topPadding: ui.du(0.6)
                                bottomPadding: ui.du(0.6)
                                Label {
                                    text: (ListItemData && ListItemData.extraPhotosText) ? ListItemData.extraPhotosText : ""
                                    textStyle.color: Color.White
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                            }
                            gestureHandlers: TapHandler {
                                onTapped: {
                                    if (ListItemData && ListItemData.hasPlayable && ListItemData.videoKey) {
                                        pCardRoot.ListItem.view.doPlayVideo(ListItemData, "sd")
                                    } else if (ListItemData && ListItemData.hasVideo) {
                                        pCardRoot.ListItem.view.doComment(ListItemData)
                                    } else {
                                        pCardRoot.ListItem.view.doOpenPhoto(ListItemData, 0)
                                    }
                                }
                            }
                        }

                        // Two photos side by side
                        Container {
                            visible: ListItemData ? (!!ListItemData.hasImage && !!ListItemData.hasImage2) : false
                            topMargin: ui.du(1.4)
                            horizontalAlignment: HorizontalAlignment.Fill
                            preferredHeight: ui.du(34)
                            layout: StackLayout {
                                orientation: LayoutOrientation.LeftToRight
                            }
                            Container {
                                layoutProperties: StackLayoutProperties {
                                    spaceQuota: 1
                                }
                                verticalAlignment: VerticalAlignment.Fill
                                rightMargin: 3
                                layout: DockLayout {}
                                ImageView {
                                    imageSource: (ListItemData && ListItemData.hasImage) ? ListItemData.imageUri : ""
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    verticalAlignment: VerticalAlignment.Fill
                                    scalingMethod: ScalingMethod.AspectFill
                                }
                                ImageView {
                                    visible: ListItemData ? ((!!ListItemData.hasVideo || !!ListItemData.hasPlayable) && ListItemData.videoSlot === 0) : false
                                    imageSource: "asset:///icons/ic_play_circle.png"
                                    preferredWidth: ui.du(9.5)
                                    preferredHeight: ui.du(9.5)
                                    scalingMethod: ScalingMethod.AspectFit
                                    horizontalAlignment: HorizontalAlignment.Center
                                    verticalAlignment: VerticalAlignment.Center
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: {
                                        if (ListItemData && (ListItemData.hasVideo || ListItemData.hasPlayable) && ListItemData.videoSlot === 0) {
                                            pCardRoot.ListItem.view.doComment(ListItemData)
                                        } else {
                                            pCardRoot.ListItem.view.doOpenPhoto(ListItemData, 0)
                                        }
                                    }
                                }
                            }
                            Container {
                                layoutProperties: StackLayoutProperties {
                                    spaceQuota: 1
                                }
                                verticalAlignment: VerticalAlignment.Fill
                                leftMargin: 3
                                layout: DockLayout {}
                                ImageView {
                                    imageSource: (ListItemData && ListItemData.hasImage2) ? ListItemData.image2Uri : ""
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    verticalAlignment: VerticalAlignment.Fill
                                    scalingMethod: ScalingMethod.AspectFill
                                }
                                ImageView {
                                    visible: ListItemData ? ((!!ListItemData.hasVideo || !!ListItemData.hasPlayable) && ListItemData.videoSlot === 1 && !ListItemData.hasExtraPhotos) : false
                                    imageSource: "asset:///icons/ic_play_circle.png"
                                    preferredWidth: ui.du(9.5)
                                    preferredHeight: ui.du(9.5)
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
                                        text: (ListItemData && ListItemData.extraPhotosText) ? ListItemData.extraPhotosText : ""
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
                                            pCardRoot.ListItem.view.doComment(ListItemData)
                                        } else {
                                            pCardRoot.ListItem.view.doOpenPhoto(ListItemData, 1)
                                        }
                                    }
                                }
                            }
                        }

                        // Video strip for mixed photo+video or text-only video cards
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
                                onTapped: {
                                    if (ListItemData && ListItemData.hasPlayable && ListItemData.videoKey) {
                                        pCardRoot.ListItem.view.doPlayVideo(ListItemData, "sd")
                                    } else if (ListItemData) {
                                        pCardRoot.ListItem.view.doComment(ListItemData)
                                    }
                                }
                            }
                        }

                        // Stats line
                        Container {
                            visible: ListItemData ? (ListItemData.statsLine && ListItemData.statsLine.length > 0) : false
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(2.4)
                            rightPadding: ui.du(2.4)
                            topPadding: ui.du(2.0)
                            bottomPadding: ui.du(1.9)
                            minHeight: ui.du(7.2)
                            Label {
                                text: ListItemData ? ListItemData.statsLine : ""
                                verticalAlignment: VerticalAlignment.Center
                                textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: pCardRoot.ListItem.view.doComment(ListItemData)
                            }
                        }

                        Container {
                            topMargin: ui.du(0.8)
                            leftMargin: ui.du(2.2)
                            rightMargin: ui.du(2.2)
                            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                            preferredHeight: 1
                            horizontalAlignment: HorizontalAlignment.Fill
                        }

                        // Action bar: Like & Comment
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 10.8 : ((m10.fs && m10.fs >= 125) ? 10.0 : ((m10.fs && m10.fs >= 110) ? 9.3 : 8.6)))
                            layout: StackLayout {
                                orientation: LayoutOrientation.LeftToRight
                            }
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
                                        rightMargin: ui.du(1.1)
                                        scalingMethod: ScalingMethod.AspectFit
                                        verticalAlignment: VerticalAlignment.Center
                                    }
                                    Label {
                                        text: (ListItemData && ListItemData.rxLabel) ? ListItemData.rxLabel : "Thích"
                                        verticalAlignment: VerticalAlignment.Center
                                        textStyle.color: Color.create((ListItemData && ListItemData.rxColor && ListItemData.rxColor.length === 7 && ListItemData.rxColor.toUpperCase() !== "#65676B") ? ((m10.dark && ListItemData.rxColor.toUpperCase() === "#0866FF") ? "#4599FF" : ListItemData.rxColor) : (m10.dark ? "#B0B3B8" : "#65676B"))
                                        textStyle.fontWeight: FontWeight.Bold
                                        textStyle.base: SystemDefaults.TextStyles.BodyText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: pCardRoot.ListItem.view.doLike(ListItemData)
                                }
                            }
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
                                        rightMargin: ui.du(1.1)
                                        scalingMethod: ScalingMethod.AspectFit
                                        verticalAlignment: VerticalAlignment.Center
                                    }
                                    Label {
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
                                    onTapped: pCardRoot.ListItem.view.doComment(ListItemData)
                                }
                            }
                        }

                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                            preferredHeight: ui.du(1.0)
                        }
                    }
                },

                ListItemComponent {
                    type: "more"
                    Container {
                        id: pMoreRoot
                        minWidth: 1440
                        preferredWidth: 1440
                        maxWidth: 1440
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(2.8)
                        rightPadding: ui.du(2.8)
                        topPadding: ui.du(2.0)
                        bottomPadding: ui.du(3.2)
                        background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 8.8 : 7.8)
                            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                            layout: DockLayout {}
                            Container {
                                horizontalAlignment: HorizontalAlignment.Center
                                verticalAlignment: VerticalAlignment.Center
                                layout: StackLayout {
                                    orientation: LayoutOrientation.LeftToRight
                                }
                                ActivityIndicator {
                                    visible: ListItemData ? !!ListItemData.loading : false
                                    running: ListItemData ? !!ListItemData.loading : false
                                    preferredWidth: ui.du(3.8)
                                    preferredHeight: ui.du(3.8)
                                    rightMargin: ui.du(1.0)
                                    verticalAlignment: VerticalAlignment.Center
                                }
                                Label {
                                    text: (ListItemData && ListItemData.label) ? ListItemData.label : "Tải thêm bài viết"
                                    verticalAlignment: VerticalAlignment.Center
                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                            }
                            gestureHandlers: TapHandler {
                                onTapped: pMoreRoot.ListItem.view.doMore()
                            }
                        }
                    }
                },

                ListItemComponent {
                    type: "empty"
                    Container {
                        id: pEmptyRoot
                        minWidth: 1440
                        preferredWidth: 1440
                        maxWidth: 1440
                        horizontalAlignment: HorizontalAlignment.Fill
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        leftPadding: ui.du(3.2)
                        rightPadding: ui.du(3.2)
                        topPadding: ui.du(4.0)
                        bottomPadding: ui.du(6.0)
                        layout: StackLayout {
                            orientation: LayoutOrientation.TopToBottom
                        }
                        ActivityIndicator {
                            visible: ListItemData ? !!ListItemData.loading : false
                            running: ListItemData ? !!ListItemData.loading : false
                            horizontalAlignment: HorizontalAlignment.Center
                            preferredWidth: ui.du(6.0)
                            preferredHeight: ui.du(6.0)
                            bottomMargin: ui.du(1.4)
                        }
                        Label {
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Center
                            textStyle.textAlign: TextAlign.Center
                            text: (ListItemData && ListItemData.label) ? ListItemData.label : "Chưa có bài viết công khai hiển thị."
                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        gestureHandlers: TapHandler {
                            onTapped: pEmptyRoot.ListItem.view.doReload()
                        }
                    }
                }
            ]
        }
    }
}
