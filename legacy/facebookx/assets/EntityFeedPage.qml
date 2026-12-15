// FacebookX v0.4.36 - EntityFeedPage (Trang / Nhom: giao dien nhom + bo dem da nhom + ghim bai dang xem + media ngam)
import bb.cascades 1.4
import bb.system 1.2
import QtQuick 1.0 as QQ

Page {
    id: entityPage
    actionBarVisibility: ChromeVisibility.Hidden

    property bool isSubPage: true
    property bool isEntityPage: true
    property variant navPane: null
    property bool hostReady: false
    property string base: "http://127.0.0.1:47835"
    property string entityTitle: ""
    property string entitySubtitle: ""
    property string entityUrl: ""
    property bool isGroupPage: false
    property bool entityLoading: false
    property bool entityLoadingMore: false
    property string entityMeta: ""
    property string entityError: ""
    property int entityCount: 0
    property int entityServerCount: 0
    property bool entityHasMore: false
    property int entityBatchSize: 20
    property int entityNextTriggerIdx: -1
    property bool entityUserScrolled: false
    property bool entityScrolling: false
    property int entityMaxSeenIdx: -1
    property double entityMoreAfter: 0
    property int entityMediaSeq: 0
    property int entityMediaPending: 0
    property bool entityMediaPolling: false
    property int entityMediaErrors: 0
    property int entityReqGen: 0
    property int entityTopupTries: 0
    property string anchorPostJson: ""
    property string anchorPostId: ""
    property string anchorPermalink: ""
    property string anchorFp: ""
    property string groupId: ""
    property string groupCoverUrl: ""
    property string groupCoverLocal: ""
    property string groupCoverUri: ""
    property bool groupHasCover: false
    property string groupSubtitleLine: "Nhóm Facebook"
    property string groupAbout: ""
    property bool groupAboutExpanded: false
    property bool groupJoined: false
    property string groupJoinState: ""
    property bool groupJoinBusy: false
    property string groupThemeColor: "#4B46A2"
    property string groupBtnColor: "#39357D"
    property string groupCoverBgColor: "#3E3A85"
    property bool groupCoverFetching: false

    // Local floating 7-reaction tray state (stays above EntityFeedPage)
    property bool rxPickerOpen: false
    property string rxTargetPostId: ""
    property string rxTargetFbId: ""
    property string rxTargetPermalink: ""
    property string rxTargetAuthor: ""
    property int rxTargetCur: 0
    property int rxTargetReacts: 0
    property int rxTargetComms: 0
    property int rxTargetShares: 0

    function isValidHexColor(s) {
        if (!s) return false
        return /^#[0-9A-Fa-f]{6}$/.test("" + s)
    }

    function darkenHex(hex, factor) {
        if (!entityPage.isValidHexColor(hex)) return "#39357D"
        var r = Math.floor(parseInt(hex.substring(1, 3), 16) * factor)
        var g = Math.floor(parseInt(hex.substring(3, 5), 16) * factor)
        var b = Math.floor(parseInt(hex.substring(5, 7), 16) * factor)
        if (r < 0) r = 0
        if (g < 0) g = 0
        if (b < 0) b = 0
        if (r > 255) r = 255
        if (g > 255) g = 255
        if (b > 255) b = 255
        var hr = (r < 16 ? "0" : "") + r.toString(16)
        var hg = (g < 16 ? "0" : "") + g.toString(16)
        var hb = (b < 16 ? "0" : "") + b.toString(16)
        return "#" + hr + hg + hb
    }

    function makeGroupHeaderRow() {
        var selfAv = (entityPage.hostReady && entityPage.navPane.selfAvatarUri) ? ("" + entityPage.navPane.selfAvatarUri) : ""
        var selfNm = entityPage.hostReady ? ("" + entityPage.navPane.headerUserLabel()) : ""
        var selfInit = entityPage.hostReady ? ("" + entityPage.navPane.pickInitial(selfNm)) : "F"
        var aboutFull = entityPage.groupAbout ? ("" + entityPage.groupAbout) : ""
        var aboutHasToggle = aboutFull.length > 180
        var aboutText = (aboutHasToggle && !entityPage.groupAboutExpanded) ? (aboutFull.substring(0, 178) + "...") : aboutFull
        var joinLbl = "Tham gia nhóm"
        if (entityPage.groupJoinBusy) joinLbl = "Đang gửi..."
        else if (entityPage.groupJoined) joinLbl = "Đã tham gia"
        else if (entityPage.groupJoinState === "CAN_REQUEST" || entityPage.groupJoinState === "REQUESTED") joinLbl = (entityPage.groupJoinState === "REQUESTED") ? "Đã gửi yêu cầu" : "Yêu cầu tham gia"
        var isJoinedStyle = entityPage.groupJoined || entityPage.groupJoinState === "REQUESTED"
        var statusNote = ""
        if (entityPage.entityLoading && entityPage.entityCount === 0) {
            statusNote = "Đang tải bài viết trong nhóm..."
        } else if (entityPage.entityLoading && entityPage.entityCount > 0) {
            statusNote = "Đang tải thêm bài viết trong nhóm..."
        } else if (!entityPage.entityLoading && entityPage.entityCount === 0) {
            statusNote = entityPage.entityError.length > 0 ? ("Lỗi: " + entityPage.entityError) : "Nhóm này chưa trả bài viết sẵn ở lần tải đầu."
        }
        return {
            "isGroupHeader": true,
            "isMore": false,
            "rowIdx": -1,
            "title": entityPage.entityTitle ? ("" + entityPage.entityTitle) : "Nhóm",
            "subtitleLine": (entityPage.groupSubtitleLine && entityPage.groupSubtitleLine.length > 0) ? ("" + entityPage.groupSubtitleLine) : "Nhóm Facebook",
            "hasCover": !!entityPage.groupHasCover,
            "coverUri": entityPage.groupHasCover ? ("" + entityPage.groupCoverUri) : "",
            "coverBg": entityPage.groupCoverBgColor,
            "hasAbout": aboutFull.length > 0,
            "aboutText": aboutText,
            "aboutHasToggle": aboutHasToggle,
            "aboutToggleText": entityPage.groupAboutExpanded ? "Thu gọn" : "Xem thêm",
            "joined": isJoinedStyle,
            "joinLabel": joinLbl,
            "joinBg": isJoinedStyle ? "#E4E6EB" : "#1877F2",
            "joinFg": isJoinedStyle ? "#050505" : "#FFFFFF",
            "selfHasAvatar": selfAv.length > 0,
            "selfAvatarUri": selfAv,
            "selfInitial": selfInit,
            "showStatusBar": entityPage.entityLoading || entityPage.entityCount === 0,
            "showStatusSpinner": !!entityPage.entityLoading,
            "showRetryBtn": !entityPage.entityLoading && entityPage.entityCount === 0,
            "statusNote": statusNote,
            "isError": !entityPage.entityLoading && entityPage.entityCount === 0 && entityPage.entityError.length > 0,
            "postCount": entityPage.entityCount
        }
    }

    function ensureGroupHeaderRow() {
        if (!entityPage.isGroupPage) return
        var hrow = entityPage.makeGroupHeaderRow()
        var sz = localModel.size()
        if (sz === 0) {
            localModel.append(hrow)
        } else {
            var first = localModel.value(0)
            if (first && first.isGroupHeader) {
                localModel.replace(0, hrow)
            } else {
                localModel.insert(0, hrow)
            }
        }
    }

    function fetchGroupCoverAsync(u) {
        if (!u || u.length === 0 || entityPage.groupCoverFetching || !entityPage.hostReady) return
        entityPage.groupCoverFetching = true
        var myGen = entityPage.entityReqGen
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            entityPage.groupCoverFetching = false
            if (entityPage.entityReqGen !== myGen) return
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) return
            var lp = r.local_path ? ("" + r.local_path) : ""
            var uri = r.uri ? ("" + r.uri) : ((lp.length > 0 && entityPage.hostReady) ? entityPage.navPane.toFileUri(lp) : "")
            if (uri.length > 0) {
                entityPage.groupCoverLocal = lp
                entityPage.groupCoverUri = uri
                entityPage.groupHasCover = true
                entityPage.ensureGroupHeaderRow()
            }
        }
        x.open("POST", entityPage.base + "/api/image/fetch", true)
        var tok = entityPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.setRequestHeader("Content-Type", "application/json")
        x.send(JSON.stringify({"url": u, "max_width": 960}))
    }

    function applyGroupHeader(g) {
        if (!g || !entityPage.isGroupPage) return
        if (g.id && ("" + g.id).length > 0) entityPage.groupId = "" + g.id
        if (g.name && ("" + g.name).length > 0 && g.name !== "Facebook" && g.name !== "Nhóm") {
            entityPage.entityTitle = "" + g.name
        }
        if (g.subtitle_line && ("" + g.subtitle_line).length > 0) {
            entityPage.groupSubtitleLine = "" + g.subtitle_line
        } else {
            var parts = []
            if (g.privacy && ("" + g.privacy).length > 0) parts.push("" + g.privacy)
            if (g.member_count && ("" + g.member_count).length > 0) parts.push("" + g.member_count)
            if (parts.length > 0) entityPage.groupSubtitleLine = parts.join(" · ")
        }
        if (g.about && ("" + g.about).length > 0) entityPage.groupAbout = "" + g.about
        if (typeof g.joined === "boolean") entityPage.groupJoined = g.joined
        if (g.join_state && ("" + g.join_state).length > 0) entityPage.groupJoinState = "" + g.join_state
        var tc = (g.theme_color && entityPage.isValidHexColor(g.theme_color)) ? ("" + g.theme_color) : "#4B46A2"
        entityPage.groupThemeColor = tc
        entityPage.groupBtnColor = entityPage.darkenHex(tc, 0.76)
        entityPage.groupCoverBgColor = entityPage.darkenHex(tc, 0.84)
        var cu = g.cover_url ? ("" + g.cover_url) : ""
        var cl = g.cover_local ? ("" + g.cover_local) : ""
        if (cu.length > 0) entityPage.groupCoverUrl = cu
        if (cl.length > 0 && entityPage.hostReady) {
            entityPage.groupCoverLocal = cl
            entityPage.groupCoverUri = entityPage.navPane.toFileUri(cl)
            entityPage.groupHasCover = true
        } else if (cu.length > 0 && !entityPage.groupHasCover) {
            entityPage.fetchGroupCoverAsync(cu)
        }
        entityPage.ensureGroupHeaderRow()
    }

    function toggleGroupAbout() {
        entityPage.groupAboutExpanded = !entityPage.groupAboutExpanded
        entityPage.ensureGroupHeaderRow()
    }

    function requestJoinGroup() {
        if (!entityPage.isGroupPage || entityPage.groupJoinBusy || entityPage.groupJoined) return
        if (entityPage.groupJoinState === "REQUESTED") return
        entityPage.groupJoinBusy = true
        entityPage.ensureGroupHeaderRow()
        var myGen = entityPage.entityReqGen
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            entityPage.groupJoinBusy = false
            if (entityPage.entityReqGen !== myGen) return
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (r && r.ok && r.joined) {
                entityPage.groupJoined = true
                entityPage.groupJoinState = "MEMBER"
                entityPage.ensureGroupHeaderRow()
                if (entityPage.hostReady) {
                    entityPage.navPane.showToast(r.message ? ("" + r.message) : "Đã gửi yêu cầu tham gia nhóm!")
                }
                return
            }
            entityPage.ensureGroupHeaderRow()
            if (entityPage.hostReady) {
                var msg = (r && r.error) ? ("" + r.error) : "Chưa gửi được yêu cầu tham gia nhóm."
                entityPage.navPane.showToast(msg)
            }
        }
        x.open("POST", entityPage.base + "/api/group/join", true)
        var tok = entityPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.setRequestHeader("Content-Type", "application/json")
        x.send(JSON.stringify({"group_id": entityPage.groupId, "url": entityPage.entityUrl}))
    }

    function openRx(item) {
        if (!item || item.isMore || item.isGroupHeader) return
        if (entityPage.hostReady) entityPage.navPane.lastCardActMs = (new Date()).getTime()
        entityPage.rxTargetPostId = item.postId ? item.postId : ""
        entityPage.rxTargetFbId = item.feedbackId ? item.feedbackId : ""
        entityPage.rxTargetPermalink = item.permalink ? item.permalink : ""
        entityPage.rxTargetAuthor = item.authorName ? item.authorName : "bài viết"
        entityPage.rxTargetCur = item.viewerReaction ? item.viewerReaction : (item.viewerLiked ? 1 : 0)
        entityPage.rxTargetReacts = item.reactions ? item.reactions : 0
        entityPage.rxTargetComms = item.comments ? item.comments : 0
        entityPage.rxTargetShares = item.shares ? item.shares : 0
        entityPage.rxPickerOpen = true
    }

    function closeRx() {
        entityPage.rxPickerOpen = false
    }

    function pickRx(k) {
        entityPage.rxPickerOpen = false
        if (!entityPage.hostReady) return
        var nextK = (entityPage.rxTargetCur === k) ? 0 : k
        entityPage.navPane.sendPostReaction(
            entityPage.rxTargetPostId,
            entityPage.rxTargetFbId,
            entityPage.rxTargetPermalink,
            entityPage.rxTargetCur,
            nextK,
            entityPage.rxTargetReacts,
            entityPage.rxTargetComms,
            entityPage.rxTargetShares
        )
    }

    function syncLocalPost(postId, fbId, rxKey, reacts, comms, shares, cmJson) {
        if (!entityPage.hostReady) return
        entityPage.navPane.syncModelReaction(localModel, postId, fbId, rxKey, reacts, comms, shares, cmJson)
    }

    function stopTimers() {
        entityMediaTimer.stop()
        entityScrollTimer.stop()
        entityPage.entityMediaPending = 0
        entityPage.entityMediaPolling = false
    }

    function authToken() {
        return (typeof m10 !== "undefined" && m10.token) ? m10.token : (entityPage.hostReady ? entityPage.navPane.getToken() : "")
    }

    function normPerm(u) {
        if (!u) return ""
        var s = ("" + u).replace(/#.*$/, "").replace(/\?.*$/, "").replace(/\/+$/, "")
        return s.toLowerCase()
    }

    function makeFp(author, text) {
        var a = author ? ("" + author).toLowerCase() : ""
        var t = text ? ("" + text).toLowerCase().substring(0, 60) : ""
        if (t.length === 0) return ""
        return a + "::" + t
    }

    function cloneForEntityCard(row, rowIdx, isPinned) {
        var author = (row.authorName && row.authorName.length > 0) ? ("" + row.authorName) : "Facebook"
        var meta = row.metaLine ? ("" + row.metaLine) : ""
        var hTitle = entityPage.isGroupPage ? author : ((row.headerTitle && row.headerTitle.length > 0) ? ("" + row.headerTitle) : author)
        var hSub = entityPage.isGroupPage ? meta : ((row.headerSub && row.headerSub.length > 0) ? ("" + row.headerSub) : meta)
        var rk = (typeof row.viewerReaction === "number" && row.viewerReaction > 0) ? row.viewerReaction : (row.viewerLiked ? 1 : 0)
        var reacts = (typeof row.reactions === "number" && row.reactions > 0) ? row.reactions : 0
        var comms = (typeof row.comments === "number" && row.comments > 0) ? row.comments : 0
        var shares = (typeof row.shares === "number" && row.shares > 0) ? row.shares : 0
        var stLine = row.statsLine ? ("" + row.statsLine) : (entityPage.hostReady ? entityPage.navPane.buildStatsLine(reacts, comms, shares, rk) : "")
        var rxIc = row.rxIcon ? ("" + row.rxIcon) : (entityPage.hostReady ? entityPage.navPane.rxMetaIcon(rk) : "asset:///icons/ic_like.png")
        var rxLb = row.rxLabel ? ("" + row.rxLabel) : (entityPage.hostReady ? entityPage.navPane.rxMetaLabel(rk) : "Thích")
        var rxCl = row.rxColor ? ("" + row.rxColor) : (entityPage.hostReady ? entityPage.navPane.rxMetaColor(rk) : "#65676B")
        return {
            "rowIdx": rowIdx,
            "isMore": false,
            "moreLoading": false,
            "moreLabel": "",
            "isPinnedAnchor": !!isPinned,
            "postId": row.postId ? ("" + row.postId) : "",
            "permalink": row.permalink ? ("" + row.permalink) : "",
            "authorId": row.authorId ? ("" + row.authorId) : "",
            "authorUrl": row.authorUrl ? ("" + row.authorUrl) : "",
            "authorAvatarUrl": row.authorAvatarUrl ? ("" + row.authorAvatarUrl) : "",
            "authorName": author,
            "initial": row.initial ? ("" + row.initial) : "F",
            "avatarFallback": row.avatarFallback ? ("" + row.avatarFallback) : "asset:///icons/av_0.png",
            "hasAvatar": !!row.hasAvatar,
            "avatarUri": row.avatarUri ? ("" + row.avatarUri) : "",
            "authorLine": author,
            "groupName": entityPage.isGroupPage ? entityPage.entityTitle : (row.groupName ? ("" + row.groupName) : ""),
            "groupUrl": entityPage.isGroupPage ? entityPage.entityUrl : (row.groupUrl ? ("" + row.groupUrl) : ""),
            "hasGroupHeader": entityPage.isGroupPage,
            "headerTitle": hTitle,
            "headerSub": hSub,
            "metaLine": meta,
            "hasMeta": meta.length > 0,
            "text": row.text ? ("" + row.text) : "",
            "fullText": row.fullText ? ("" + row.fullText) : (row.text ? ("" + row.text) : ""),
            "videoTitle": row.videoTitle ? ("" + row.videoTitle) : "",
            "hasVideo": !!row.hasVideo,
            "hasPlayable": !!row.hasPlayable,
            "hasHD": !!row.hasHD,
            "videoKey": row.videoKey ? ("" + row.videoKey) : "",
            "videoSlot": (typeof row.videoSlot === "number") ? row.videoSlot : -1,
            "videoCount": (typeof row.videoCount === "number") ? row.videoCount : 0,
            "videoPermalink": row.videoPermalink ? ("" + row.videoPermalink) : "",
            "hasImage": !!row.hasImage,
            "imageUri": row.imageUri ? ("" + row.imageUri) : "",
            "hasImage2": !!row.hasImage2,
            "image2Uri": row.image2Uri ? ("" + row.image2Uri) : "",
            "hasExtraPhotos": !!row.hasExtraPhotos,
            "extraPhotosText": row.extraPhotosText ? ("" + row.extraPhotosText) : "",
            "imagesJson": row.imagesJson ? ("" + row.imagesJson) : "[]",
            "imagesLocalJson": row.imagesLocalJson ? ("" + row.imagesLocalJson) : "[]",
            "feedbackId": row.feedbackId ? ("" + row.feedbackId) : "",
            "viewerLiked": rk > 0,
            "viewerReaction": rk,
            "rxIcon": rxIc,
            "rxLabel": rxLb,
            "rxColor": rxCl,
            "reactions": reacts,
            "comments": comms,
            "shares": shares,
            "statsLine": stLine,
            "hasStats": stLine.length > 0,
            "hasStatsRx": reacts > 0 || rk > 0,
            "statsRxIcon": (rk > 0 && entityPage.hostReady) ? entityPage.navPane.rxMetaIcon(rk) : "asset:///icons/rx_1.png",
            "previewCommentsJson": (row.previewCommentsJson && row.previewCommentsJson.length > 0) ? ("" + row.previewCommentsJson) : "[]"
        }
    }

    function setAnchorPost(item) {
        if (!item || item.isMore || item.isGroupHeader) return
        var card = entityPage.cloneForEntityCard(item, 0, true)
        entityPage.anchorPostId = card.postId
        entityPage.anchorPermalink = entityPage.normPerm(card.permalink)
        entityPage.anchorFp = entityPage.makeFp(card.authorName, card.text)
        try { entityPage.anchorPostJson = JSON.stringify(card) } catch (e) { entityPage.anchorPostJson = "" }
        entityPage.entityCount = 1
        localModel.clear()
        if (entityPage.isGroupPage) {
            localModel.append(entityPage.makeGroupHeaderRow())
        }
        localModel.append(card)
        if (entityPage.isGroupPage && entityPage.hostReady) {
            localModel.append(entityPage.navPane.makeMoreRow("Đang tải thêm bài viết trong nhóm...", true))
        }
    }

    function matchesAnchor(rawIt) {
        if (!rawIt || entityPage.anchorPostJson.length === 0) return false
        var cid = rawIt.id ? ("" + rawIt.id) : ""
        if (cid.length > 0 && entityPage.anchorPostId.length > 0 && cid === entityPage.anchorPostId) return true
        var cp = entityPage.normPerm(rawIt.permalink)
        if (cp.length > 0 && entityPage.anchorPermalink.length > 0 && cp === entityPage.anchorPermalink) return true
        var cfp = entityPage.makeFp(rawIt.author, rawIt.text)
        if (cfp.length > 0 && entityPage.anchorFp.length > 0 && cfp === entityPage.anchorFp) return true
        return false
    }

    function applyEntityItems(rawArr, hasMore, resetList) {
        if (!entityPage.hostReady) return 0
        var list = rawArr ? rawArr : []
        var moreLabel = hasMore ? (entityPage.isGroupPage ? "Vuốt để tự tải thêm bài" : ("Vuốt để tự tải thêm " + entityPage.entityBatchSize + " bài")) : ""
        if (resetList) {
            localModel.clear()
            if (entityPage.isGroupPage) {
                localModel.append(entityPage.makeGroupHeaderRow())
            }
            if (entityPage.anchorPostJson.length > 0) {
                try {
                    var anc = JSON.parse(entityPage.anchorPostJson)
                    localModel.append(anc)
                } catch (ea) {}
            }
        }
        var sz = localModel.size()
        var firstRow = sz > 0 ? localModel.value(0) : null
        var startOffset = (firstRow && firstRow.isGroupHeader) ? 1 : 0
        var tail = sz > startOffset ? localModel.value(sz - 1) : null
        var hasTailMore = !!(tail && tail.isMore)
        var endIdx = hasTailMore ? (sz - 1) : sz
        var existingPosts = endIdx - startOffset
        if (existingPosts < 0) existingPosts = 0
        var seen = {}
        for (var e = startOffset; e < endIdx; e++) {
            var er = localModel.value(e)
            if (er && !er.isGroupHeader && er.postId) seen["" + er.postId] = true
        }
        var freshCards = []
        var writeIdx = existingPosts
        for (var i = 0; i < list.length; i++) {
            var raw = list[i]
            if (!raw || entityPage.matchesAnchor(raw)) continue
            var rid = raw.id ? ("" + raw.id) : ""
            if (rid.length > 0 && seen[rid]) continue
            if (rid.length > 0) seen[rid] = true
            var normRow = entityPage.navPane.normalizePost(raw, writeIdx)
            freshCards.push(entityPage.cloneForEntityCard(normRow, writeIdx, false))
            writeIdx = writeIdx + 1
        }
        if (freshCards.length > 0) {
            var start = 0
            if (hasTailMore) {
                localModel.replace(sz - 1, freshCards[0])
                start = 1
            }
            for (var j = start; j < freshCards.length; j++) {
                localModel.append(freshCards[j])
            }
            if (hasMore) {
                localModel.append(entityPage.navPane.makeMoreRow(moreLabel, false))
            }
            entityPage.entityCount = existingPosts + freshCards.length
            if (entityPage.isGroupPage) entityPage.ensureGroupHeaderRow()
            return freshCards.length
        }
        if (hasMore) {
            if (hasTailMore) localModel.replace(sz - 1, entityPage.navPane.makeMoreRow(moreLabel, false))
            else if (existingPosts > 0) localModel.append(entityPage.navPane.makeMoreRow(moreLabel, false))
        } else if (entityPage.isGroupPage && existingPosts <= 1) {
            var retryMsg = entityPage.entityLoading ? "Đang tải thêm bài viết trong nhóm..." : "Chưa tải thêm được bài trong nhóm. Chạm để tải lại."
            var retryRow = entityPage.navPane.makeMoreRow(retryMsg, entityPage.entityLoading)
            if (hasTailMore) localModel.replace(sz - 1, retryRow)
            else localModel.append(retryRow)
        } else if (hasTailMore) {
            if (typeof localModel.removeAt === "function") localModel.removeAt(sz - 1)
            else localModel.replace(sz - 1, entityPage.navPane.makeMoreRow("Đã hết bài viết", false))
        }
        entityPage.entityCount = existingPosts
        if (entityPage.isGroupPage) entityPage.ensureGroupHeaderRow()
        return 0
    }

    function setTailMoreBusy(busy) {
        if (!entityPage.hostReady) return
        var sz = localModel.size()
        if (sz <= 0) return
        var tail = localModel.value(sz - 1)
        if (!tail || !tail.isMore) return
        var lbl = entityPage.isGroupPage ? (busy ? "Đang tải thêm bài..." : "Vuốt để tự tải thêm bài") : (busy ? ("Đang tải thêm " + entityPage.entityBatchSize + " bài...") : ("Vuốt để tự tải thêm " + entityPage.entityBatchSize + " bài"))
        localModel.replace(sz - 1, entityPage.navPane.makeMoreRow(lbl, busy))
    }

    function startEntityMediaPoll(seq, pending) {
        if (typeof seq === "number" && seq > entityPage.entityMediaSeq && pending === 0) {
            entityPage.entityMediaPending = 1
        } else {
            entityPage.entityMediaPending = (typeof pending === "number" && pending > 0) ? pending : 0
        }
        entityPage.entityMediaErrors = 0
        if (entityPage.entityMediaPending > 0 && !entityPage.entityMediaPolling) {
            entityMediaTimer.start()
        }
    }

    function pollEntityMedia() {
        if (entityPage.entityMediaPolling || !entityPage.hostReady) return
        entityPage.entityMediaPolling = true
        var myGen = entityPage.entityReqGen
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            entityPage.entityMediaPolling = false
            if (entityPage.entityReqGen !== myGen) return
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) {
                entityPage.entityMediaErrors = entityPage.entityMediaErrors + 1
                if (entityPage.entityMediaErrors < 4 && entityPage.entityMediaPending > 0) {
                    entityMediaTimer.start()
                }
                return
            }
            entityPage.entityMediaErrors = 0
            if (r.updates && r.updates.length > 0) {
                entityPage.navPane.patchModelMedia(localModel, r.updates)
            }
            if (typeof r.seq === "number" && r.seq > entityPage.entityMediaSeq) {
                entityPage.entityMediaSeq = r.seq
            }
            entityPage.entityMediaPending = (typeof r.pending === "number" && r.pending > 0) ? r.pending : 0
            if (entityPage.entityMediaPending > 0) {
                entityMediaTimer.start()
            }
        }
        x.open("GET", entityPage.base + "/api/media/status?stream=entity&since=" + entityPage.entityMediaSeq, true)
        var tok = entityPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function noteRowBound(idx) {
        if (idx > entityPage.entityMaxSeenIdx) entityPage.entityMaxSeenIdx = idx
        if (entityPage.entityUserScrolled) {
            entityPage.checkSwipePrefetch(false)
        }
    }

    function checkSwipePrefetch(forceEnd) {
        if (!entityPage.entityHasMore || entityPage.entityLoading || entityPage.entityLoadingMore) return
        if (!forceEnd) {
            if (entityPage.entityNextTriggerIdx < 0) return
            var curIdx = entityPage.entityMaxSeenIdx
            if (entityScroll.firstVisibleItem && entityScroll.firstVisibleItem.length > 0) {
                var fv = entityScroll.firstVisibleItem[0]
                if (typeof fv === "number") {
                    if (entityPage.isGroupPage) fv = fv - 1
                    if (fv > curIdx) curIdx = fv
                }
            }
            if (curIdx < entityPage.entityNextTriggerIdx) return
        }
        var now = (new Date()).getTime()
        if (now < entityPage.entityMoreAfter) return
        entityPage.loadMore(false)
    }

    function loadLocalSeed(myGen) {
        var qs = "kind=group&url=" + encodeURIComponent(entityPage.entityUrl)
        if (entityPage.entityTitle.length > 0) qs = qs + "&name=" + encodeURIComponent(entityPage.entityTitle)
        if (entityPage.anchorPostId.length > 0) qs = qs + "&anchor_id=" + encodeURIComponent(entityPage.anchorPostId)
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            if (entityPage.entityReqGen !== myGen || !entityPage.entityLoading || entityPage.entityCount > 1) return
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) return
            if (r.group) entityPage.applyGroupHeader(r.group)
            if (r.posts && r.posts.length > 0) {
                entityPage.applyEntityItems(r.posts, true, true)
                entityPage.setTailMoreBusy(true)
            }
        }
        x.open("GET", entityPage.base + "/api/local/seed?" + qs, true)
        var tok = entityPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function reload(forceRefresh) {
        if (!entityPage.entityUrl || entityPage.entityUrl.length === 0 || entityPage.entityLoading) return
        entityPage.stopTimers()
        entityPage.entityReqGen = entityPage.entityReqGen + 1
        var myGen = entityPage.entityReqGen
        entityPage.entityLoading = true
        entityPage.entityLoadingMore = false
        entityPage.entityError = ""
        entityPage.entityMediaSeq = 0
        entityPage.entityServerCount = 0
        entityPage.entityNextTriggerIdx = -1
        entityPage.entityUserScrolled = false
        entityPage.entityScrolling = false
        entityPage.entityMaxSeenIdx = -1
        entityPage.entityMoreAfter = 0
        entityPage.entityTopupTries = 0
        entityPage.groupCoverFetching = false
        if (entityPage.isGroupPage) {
            entityPage.ensureGroupHeaderRow()
            if (entityPage.hostReady && entityPage.entityCount > 0 && entityPage.entityCount <= 1) {
                var rsz = localModel.size()
                var rtail = rsz > 0 ? localModel.value(rsz - 1) : false
                var busyRow = entityPage.navPane.makeMoreRow("Đang tải thêm bài viết trong nhóm...", true)
                if (rtail && rtail.isMore) localModel.replace(rsz - 1, busyRow)
                else localModel.append(busyRow)
            }
        }
        if (!forceRefresh && entityPage.isGroupPage && entityPage.entityCount <= 1) entityPage.loadLocalSeed(myGen)
        var qs = "url=" + encodeURIComponent(entityPage.entityUrl) + "&fast=1&batch=" + entityPage.entityBatchSize
        if (entityPage.isGroupPage && entityPage.entityTitle.length > 0) qs = qs + "&group_name=" + encodeURIComponent(entityPage.entityTitle)
        if (entityPage.anchorPostId.length > 0) qs = qs + "&anchor_id=" + encodeURIComponent(entityPage.anchorPostId)
        if (forceRefresh) qs = qs + "&refresh=1"
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            if (entityPage.entityReqGen !== myGen) return
            entityPage.entityLoading = false
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) {
                entityPage.entityError = (!r) ? ("Không nhận được phản hồi từ lõi FacebookX (HTTP " + x.status + ").") : (r.error ? r.error : "Không tải được trang này.")
                if (entityPage.isGroupPage) {
                    entityPage.ensureGroupHeaderRow()
                    if (entityPage.hostReady && entityPage.entityCount <= 1) {
                        var esz = localModel.size()
                        var etail = esz > 0 ? localModel.value(esz - 1) : false
                        var errRow = entityPage.navPane.makeMoreRow("Chưa tải thêm được bài trong nhóm. Chạm để thử lại.", false)
                        if (etail && etail.isMore) localModel.replace(esz - 1, errRow)
                        else if (esz > 0) localModel.append(errRow)
                    }
                }
                if (entityPage.entityCount > 1) entityPage.setTailMoreBusy(false)
                if (entityPage.entityCount > 0 && entityPage.hostReady) entityPage.navPane.showToast(entityPage.entityError)
                return
            }
            if (r.caps && entityPage.hostReady) entityPage.navPane.applyCaps(r.caps)
            if (entityPage.isGroupPage && r.group) entityPage.applyGroupHeader(r.group)
            var hasMore = !!r.has_more
            entityPage.entityHasMore = hasMore
            entityPage.entityServerCount = (typeof r.total === "number") ? r.total : (r.posts ? r.posts.length : 0)
            entityPage.applyEntityItems(r.posts, hasMore, true)
            entityPage.entityMeta = r.meta ? r.meta : ""
            entityPage.entityNextTriggerIdx = (hasMore && entityPage.entityCount > 0) ? 0 : -1
            entityPage.startEntityMediaPoll(r.media_seq, r.media_pending)
            if (r.needs_topup && hasMore && entityPage.entityServerCount < entityPage.entityBatchSize) {
                entityPage.loadMore(true)
            }
        }
        x.open("GET", entityPage.base + "/api/page?" + qs, true)
        var tok = entityPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function loadMore(isTopup) {
        if (!entityPage.entityUrl || entityPage.entityLoading || entityPage.entityLoadingMore || !entityPage.entityHasMore) return
        var myGen = entityPage.entityReqGen
        entityPage.entityLoadingMore = true
        entityPage.setTailMoreBusy(true)
        var reqBatch = entityPage.entityBatchSize
        if (isTopup) {
            reqBatch = entityPage.entityBatchSize - entityPage.entityServerCount
            if (reqBatch < 1) reqBatch = entityPage.entityBatchSize
        }
        var prevModelCount = entityPage.entityCount
        var qs = "url=" + encodeURIComponent(entityPage.entityUrl) + "&more=1&delta_only=1&batch=" + reqBatch
        if (entityPage.anchorPostId.length > 0) qs = qs + "&anchor_id=" + encodeURIComponent(entityPage.anchorPostId)
        if (isTopup) qs = qs + "&topup=1"
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            if (entityPage.entityReqGen !== myGen) return
            entityPage.entityLoadingMore = false
            var now = (new Date()).getTime()
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) {
                entityPage.entityMoreAfter = now + 7000
                entityPage.setTailMoreBusy(false)
                if ((!isTopup || entityPage.entityCount <= 4) && r && r.error && entityPage.hostReady) {
                    entityPage.navPane.showToast(r.error)
                }
                return
            }
            if (r.caps && entityPage.hostReady) entityPage.navPane.applyCaps(r.caps)
            var hasMore = !!r.has_more
            entityPage.entityHasMore = hasMore
            if (typeof r.total === "number") entityPage.entityServerCount = r.total
            var delta = r.delta_mode ? (r.delta ? r.delta : []) : (r.posts ? r.posts : [])
            var added = entityPage.applyEntityItems(delta, hasMore, false)
            if (hasMore && entityPage.entityCount > 0) {
                if (isTopup) {
                    entityPage.entityNextTriggerIdx = 0
                    entityPage.entityMoreAfter = now + (entityPage.isGroupPage ? 600 : 250)
                } else if (added > 0) {
                    if (entityPage.isGroupPage) {
                        var gTrig = entityPage.entityCount - 3
                        if (gTrig < 1) gTrig = 1
                        entityPage.entityNextTriggerIdx = gTrig
                        entityPage.entityMoreAfter = now + 550
                    } else {
                        entityPage.entityNextTriggerIdx = prevModelCount
                        entityPage.entityMoreAfter = now + 400
                    }
                } else {
                    entityPage.entityNextTriggerIdx = entityPage.entityCount > 1 ? (entityPage.entityCount - 1) : 0
                    entityPage.entityMoreAfter = now + 7000
                }
            } else {
                entityPage.entityNextTriggerIdx = -1
            }
            entityPage.startEntityMediaPoll(r.media_seq, r.media_pending)
            var topupTarget = entityPage.isGroupPage ? 5 : 10
            var topupLimit = entityPage.isGroupPage ? 1 : 2
            if (isTopup && added > 0 && hasMore && entityPage.entityServerCount < topupTarget && entityPage.entityTopupTries < topupLimit) {
                entityPage.entityTopupTries = entityPage.entityTopupTries + 1
                entityPage.loadMore(true)
                return
            }
            if (isTopup && entityPage.entityUserScrolled) {
                entityPage.checkSwipePrefetch(false)
            }
        }
        x.open("GET", entityPage.base + "/api/page?" + qs, true)
        var tok = entityPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    attachedObjects: [
        ArrayDataModel {
            id: localModel
        },
        QQ.Timer {
            id: entityMediaTimer
            interval: 450
            repeat: false
            onTriggered: entityPage.pollEntityMedia()
        },
        QQ.Timer {
            id: entityScrollTimer
            interval: 280
            repeat: false
            onTriggered: entityPage.checkSwipePrefetch(false)
        }
    ]

    Container {
        background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        layout: DockLayout {}

        Container {
            background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            layout: StackLayout {
                orientation: LayoutOrientation.TopToBottom
            }

            // Dynamic colored top bar for groups, white top bar for pages
            Container {
                background: entityPage.isGroupPage ? Color.create(entityPage.groupThemeColor) : (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                horizontalAlignment: HorizontalAlignment.Fill
                preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 10.8 : ((m10.fs && m10.fs >= 130) ? 10.0 : 9.2))
                minHeight: ui.du((m10.fs && m10.fs >= 145) ? 10.8 : ((m10.fs && m10.fs >= 130) ? 10.0 : 9.2))
                leftPadding: ui.du(1.4)
                rightPadding: ui.du(2.0)
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }

                Container {
                    preferredWidth: ui.du(7.8)
                    verticalAlignment: VerticalAlignment.Fill
                    layout: DockLayout {}
                    ImageView {
                        imageSource: entityPage.isGroupPage ? "asset:///icons/btn_back_white.png" : "asset:///icons/btn_back.png"
                        preferredWidth: ui.du(5.4)
                        preferredHeight: ui.du(5.4)
                        scalingMethod: ScalingMethod.AspectFit
                        horizontalAlignment: HorizontalAlignment.Center
                        verticalAlignment: VerticalAlignment.Center
                    }
                    gestureHandlers: TapHandler {
                        onTapped: {
                            entityPage.stopTimers()
                            if (entityPage.hostReady) entityPage.navPane.pop()
                        }
                    }
                }
                Label {
                    text: entityPage.entityTitle
                    verticalAlignment: VerticalAlignment.Center
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    textStyle.color: entityPage.isGroupPage ? Color.White : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.base: SystemDefaults.TextStyles.BodyText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
                Container {
                    verticalAlignment: VerticalAlignment.Center
                    background: entityPage.isGroupPage ? Color.create(entityPage.groupBtnColor) : (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                    leftPadding: ui.du(1.9)
                    rightPadding: ui.du(1.9)
                    topPadding: ui.du(0.9)
                    bottomPadding: ui.du(0.9)
                    Label {
                        text: entityPage.entityLoading ? "..." : "Tải lại"
                        textStyle.color: entityPage.isGroupPage ? Color.White : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                    gestureHandlers: TapHandler {
                        onTapped: entityPage.reload(true)
                    }
                }
            }
            Container {
                visible: !entityPage.isGroupPage
                background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                preferredHeight: 1
                horizontalAlignment: HorizontalAlignment.Fill
            }
            Container {
                visible: !entityPage.isGroupPage && (entityPage.entityMeta.length > 0 || entityPage.entityCount > 0 || entityPage.entitySubtitle.length > 0)
                background: (m10.dark ? Color.create("#2C2D2E") : Color.create("#F7F8FA"))
                horizontalAlignment: HorizontalAlignment.Fill
                leftPadding: ui.du(2.4)
                rightPadding: ui.du(2.4)
                topPadding: ui.du(0.9)
                bottomPadding: ui.du(0.9)
                Label {
                    multiline: true
                    horizontalAlignment: HorizontalAlignment.Fill
                    text: (entityPage.entitySubtitle.length > 0 ? (entityPage.entitySubtitle + "  ·  ") : "") + (entityPage.entityLoading ? (entityPage.entityCount > 0 ? "Đang tải thêm bài viết..." : "Đang tải bài viết...") : (entityPage.entityCount + " bài" + (entityPage.entityMeta.length > 0 ? ("  ·  " + entityPage.entityMeta) : "")))
                    textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
            }
            Container {
                visible: !entityPage.isGroupPage
                background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                preferredHeight: ui.du(0.8)
                horizontalAlignment: HorizontalAlignment.Fill
            }

            Container {
                visible: !entityPage.isGroupPage && entityPage.entityLoading && entityPage.entityCount === 0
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
                        running: entityPage.entityLoading
                        horizontalAlignment: HorizontalAlignment.Center
                        preferredWidth: ui.du(7)
                        preferredHeight: ui.du(7)
                    }
                    Label {
                        topMargin: ui.du(1.6)
                        text: "Đang tải bài viết..."
                        horizontalAlignment: HorizontalAlignment.Center
                        textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                }
            }
            Container {
                visible: !entityPage.isGroupPage && !entityPage.entityLoading && entityPage.entityCount === 0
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
                    text: entityPage.entityError.length > 0 ? ("Lỗi: " + entityPage.entityError) : "Trang hoặc nhóm này chưa trả bài viết sẵn ở lần tải đầu."
                    textStyle.color: entityPage.entityError.length > 0 ? (m10.dark ? Color.create("#FF6B6B") : Color.create("#C92A2A")) : (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                    textStyle.base: SystemDefaults.TextStyles.BodyText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
                Button {
                    topMargin: ui.du(2.2)
                    text: "Thử tải lại"
                    horizontalAlignment: HorizontalAlignment.Center
                    onClicked: entityPage.reload(true)
                }
            }
            ListView {
                id: entityList
                visible: entityPage.entityCount > 0 || entityPage.isGroupPage
                scrollRole: (entityPage.entityCount > 0 || entityPage.isGroupPage) ? ScrollRole.Main : ScrollRole.None
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                horizontalAlignment: HorizontalAlignment.Fill
                dataModel: localModel

                function itemType(data, indexPath) {
                    return (data && data.isGroupHeader) ? "group_header" : ""
                }
                function doOpenGroupCover() {
                    if (!entityPage.hostReady) return
                    var u = entityPage.groupCoverUrl ? ("" + entityPage.groupCoverUrl) : ""
                    var lp = entityPage.groupCoverLocal ? ("" + entityPage.groupCoverLocal) : ""
                    if (u.length === 0 && lp.length === 0) return
                    entityPage.navPane.openPhotoViewer(JSON.stringify(u.length > 0 ? [u] : []), JSON.stringify(lp.length > 0 ? [lp] : []), 0)
                }
                function doJoinGroup() {
                    entityPage.requestJoinGroup()
                }
                function doToggleAbout() {
                    entityPage.toggleGroupAbout()
                }
                function doGroupComposeHint() {
                    if (entityPage.hostReady) entityPage.navPane.showToast("Đăng bài trực tiếp vào nhóm sẽ được bổ sung ở bản tới.")
                }
                function doReloadGroup() {
                    entityPage.reload(true)
                }
                function doLike(item) {
                    if (entityPage.hostReady) entityPage.navPane.quickToggleLike(item)
                }
                function doReact(item) {
                    entityPage.openRx(item)
                }
                function doComment(item) {
                    if (entityPage.hostReady) entityPage.navPane.openPostDetail(item)
                }
                function doOpenAuthor(item) {
                    if (entityPage.hostReady) entityPage.navPane.openAuthorProfile(item)
                }
                function doOpenPhoto(item, idx) {
                    if (entityPage.hostReady && item) entityPage.navPane.openPhotoViewerEx(item.imagesJson, item.imagesLocalJson, idx, !!(item.hasVideo || item.hasPlayable), (typeof item.videoSlot === "number") ? item.videoSlot : -1)
                }
                function doMore() {
                    if (!entityPage.entityHasMore && entityPage.isGroupPage && !entityPage.entityLoading && !entityPage.entityLoadingMore) {
                        entityPage.reload(true)
                        return
                    }
                    entityPage.loadMore(false)
                }
                function noteRowBound(idx) {
                    entityPage.noteRowBound(idx)
                }

                attachedObjects: [
                    ListScrollStateHandler {
                        id: entityScroll
                        onScrollingChanged: {
                            entityPage.entityScrolling = scrolling
                            if (scrolling) {
                                entityPage.entityUserScrolled = true
                                if (!entityScrollTimer.running) entityScrollTimer.start()
                            } else {
                                entityPage.checkSwipePrefetch(false)
                            }
                        }
                        onAtBeginningChanged: {
                            if (!atBeginning) {
                                entityPage.entityUserScrolled = true
                                entityPage.checkSwipePrefetch(false)
                            }
                        }
                        onAtEndChanged: {
                            if (atEnd) entityPage.checkSwipePrefetch(true)
                        }
                    }
                ]

                onTriggered: {
                    var it = dataModel.data(indexPath)
                    if (!it) return
                }
                listItemComponents: [
                    ListItemComponent {
                        type: "group_header"
                        Container {
                            id: grpHdrRoot
                            minWidth: 1440
                            preferredWidth: 1440
                            maxWidth: 1440
                            horizontalAlignment: HorizontalAlignment.Fill
                            background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }

                            // Cover photo banner
                            Container {
                                minWidth: 1440
                                preferredWidth: 1440
                                preferredHeight: ui.du(24)
                                horizontalAlignment: HorizontalAlignment.Fill
                                background: Color.create((ListItemData && ListItemData.coverBg) ? ListItemData.coverBg : "#3E3A85")
                                layout: DockLayout {}
                                ImageView {
                                    visible: ListItemData ? !!ListItemData.hasCover : false
                                    imageSource: (ListItemData && ListItemData.hasCover) ? ListItemData.coverUri : ""
                                    minWidth: 1440
                                    preferredWidth: 1440
                                    preferredHeight: ui.du(24)
                                    scalingMethod: ScalingMethod.AspectFill
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    verticalAlignment: VerticalAlignment.Fill
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: {
                                        if (grpHdrRoot.ListItem.view) grpHdrRoot.ListItem.view.doOpenGroupCover()
                                    }
                                }
                            }

                            // Group identity card (name, privacy + member count, Join CTA)
                            Container {
                                horizontalAlignment: HorizontalAlignment.Fill
                                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                leftPadding: ui.du(2.4)
                                rightPadding: ui.du(2.4)
                                topPadding: ui.du(2.0)
                                bottomPadding: ui.du(2.2)
                                layout: StackLayout {
                                    orientation: LayoutOrientation.TopToBottom
                                }
                                Label {
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: ListItemData ? ListItemData.title : "Nhóm"
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Container {
                                    topMargin: ui.du(0.6)
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.LeftToRight
                                    }
                                    ImageView {
                                        imageSource: "asset:///icons/ic_globe.png"
                                        preferredWidth: ui.du(3.1)
                                        preferredHeight: ui.du(3.1)
                                        scalingMethod: ScalingMethod.AspectFit
                                        verticalAlignment: VerticalAlignment.Center
                                    }
                                    Label {
                                        leftMargin: ui.du(1.0)
                                        multiline: true
                                        verticalAlignment: VerticalAlignment.Center
                                        layoutProperties: StackLayoutProperties {
                                            spaceQuota: 1
                                        }
                                        text: ListItemData ? ListItemData.subtitleLine : "Nhóm Facebook"
                                        textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                                Container {
                                    topMargin: ui.du(2.0)
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    preferredHeight: ui.du((m10.fs && m10.fs >= 130) ? 9.0 : 7.8)
                                    minHeight: ui.du((m10.fs && m10.fs >= 130) ? 9.0 : 7.8)
                                    background: Color.create((ListItemData && ListItemData.joinBg) ? ListItemData.joinBg : "#1877F2")
                                    layout: DockLayout {}
                                    Label {
                                        text: ListItemData ? ListItemData.joinLabel : "Tham gia nhóm"
                                        horizontalAlignment: HorizontalAlignment.Center
                                        verticalAlignment: VerticalAlignment.Center
                                        textStyle.color: Color.create((ListItemData && ListItemData.joinFg) ? ListItemData.joinFg : "#FFFFFF")
                                        textStyle.fontWeight: FontWeight.Bold
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                    gestureHandlers: TapHandler {
                                        onTapped: {
                                            if (grpHdrRoot.ListItem.view) grpHdrRoot.ListItem.view.doJoinGroup()
                                        }
                                    }
                                }
                            }

                            // About this group card
                            Container {
                                visible: ListItemData ? !!ListItemData.hasAbout : false
                                topMargin: ui.du(1.1)
                                horizontalAlignment: HorizontalAlignment.Fill
                                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                leftPadding: ui.du(2.4)
                                rightPadding: ui.du(2.4)
                                topPadding: ui.du(1.9)
                                bottomPadding: ui.du(1.9)
                                layout: StackLayout {
                                    orientation: LayoutOrientation.TopToBottom
                                }
                                Label {
                                    text: "Giới thiệu về nhóm"
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Label {
                                    topMargin: ui.du(0.7)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: ListItemData ? ListItemData.aboutText : ""
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Label {
                                    visible: ListItemData ? !!ListItemData.aboutHasToggle : false
                                    topMargin: ui.du(0.6)
                                    text: ListItemData ? ListItemData.aboutToggleText : "Xem thêm"
                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: {
                                        if (ListItemData && ListItemData.aboutHasToggle && grpHdrRoot.ListItem.view) {
                                            grpHdrRoot.ListItem.view.doToggleAbout()
                                        }
                                    }
                                }
                            }

                            // Compact composer bar
                            Container {
                                topMargin: ui.du(1.1)
                                horizontalAlignment: HorizontalAlignment.Fill
                                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                leftPadding: ui.du(2.4)
                                rightPadding: ui.du(2.4)
                                topPadding: ui.du(1.6)
                                bottomPadding: ui.du(1.6)
                                layout: StackLayout {
                                    orientation: LayoutOrientation.LeftToRight
                                }
                                Container {
                                    preferredWidth: ui.du(7.0)
                                    preferredHeight: ui.du(7.0)
                                    minWidth: ui.du(7.0)
                                    minHeight: ui.du(7.0)
                                    verticalAlignment: VerticalAlignment.Center
                                    layout: DockLayout {}
                                    ImageView {
                                        visible: ListItemData ? !!ListItemData.selfHasAvatar : false
                                        imageSource: (ListItemData && ListItemData.selfHasAvatar) ? ListItemData.selfAvatarUri : ""
                                        preferredWidth: ui.du(7.0)
                                        preferredHeight: ui.du(7.0)
                                        scalingMethod: ScalingMethod.AspectFit
                                    }
                                    ImageView {
                                        visible: ListItemData ? !ListItemData.selfHasAvatar : true
                                        imageSource: "asset:///icons/av_0.png"
                                        preferredWidth: ui.du(7.0)
                                        preferredHeight: ui.du(7.0)
                                        scalingMethod: ScalingMethod.AspectFit
                                    }
                                    Label {
                                        visible: ListItemData ? !ListItemData.selfHasAvatar : true
                                        text: (ListItemData && ListItemData.selfInitial) ? ListItemData.selfInitial : "F"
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
                                    background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                                    leftPadding: ui.du(2.2)
                                    rightPadding: ui.du(2.2)
                                    topPadding: ui.du(1.6)
                                    bottomPadding: ui.du(1.6)
                                    layoutProperties: StackLayoutProperties {
                                        spaceQuota: 1
                                    }
                                    Label {
                                        text: "Bạn viết gì đi..."
                                        textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: {
                                        if (grpHdrRoot.ListItem.view) grpHdrRoot.ListItem.view.doGroupComposeHint()
                                    }
                                }
                            }

                            // Inline loading or cold-empty status strip
                            Container {
                                visible: ListItemData ? !!ListItemData.showStatusBar : false
                                topMargin: ui.du(1.1)
                                horizontalAlignment: HorizontalAlignment.Fill
                                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                                leftPadding: ui.du(2.4)
                                rightPadding: ui.du(2.4)
                                topPadding: ui.du(1.8)
                                bottomPadding: ui.du(1.8)
                                layout: StackLayout {
                                    orientation: LayoutOrientation.TopToBottom
                                }
                                Container {
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.LeftToRight
                                    }
                                    ActivityIndicator {
                                        visible: ListItemData ? !!ListItemData.showStatusSpinner : false
                                        running: ListItemData ? !!ListItemData.showStatusSpinner : false
                                        preferredWidth: ui.du(4.6)
                                        preferredHeight: ui.du(4.6)
                                        verticalAlignment: VerticalAlignment.Center
                                    }
                                    Label {
                                        leftMargin: (ListItemData && ListItemData.showStatusSpinner) ? ui.du(1.4) : 0
                                        multiline: true
                                        verticalAlignment: VerticalAlignment.Center
                                        layoutProperties: StackLayoutProperties {
                                            spaceQuota: 1
                                        }
                                        text: ListItemData ? ListItemData.statusNote : ""
                                        textStyle.color: (ListItemData && ListItemData.isError) ? (m10.dark ? Color.create("#FF6B6B") : Color.create("#C92A2A")) : (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                                Container {
                                    visible: ListItemData ? !!ListItemData.showRetryBtn : false
                                    topMargin: ui.du(1.4)
                                    horizontalAlignment: HorizontalAlignment.Center
                                    background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                                    leftPadding: ui.du(3.0)
                                    rightPadding: ui.du(3.0)
                                    topPadding: ui.du(1.2)
                                    bottomPadding: ui.du(1.2)
                                    Label {
                                        text: "Thử tải lại"
                                        textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                        textStyle.fontWeight: FontWeight.Bold
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                    gestureHandlers: TapHandler {
                                        onTapped: {
                                            if (grpHdrRoot.ListItem.view) grpHdrRoot.ListItem.view.doReloadGroup()
                                        }
                                    }
                                }
                            }

                            Container {
                                horizontalAlignment: HorizontalAlignment.Fill
                                preferredHeight: ui.du(1.1)
                                background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                            }
                        }
                    },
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

                                    // Subtle pin tag for the tapped group post shown immediately at row #0
                                    Label {
                                        visible: ListItemData ? !!ListItemData.isPinnedAnchor : false
                                        leftMargin: ui.du(2.4)
                                        rightMargin: ui.du(2.4)
                                        topMargin: 0
                                        bottomMargin: ui.du(0.6)
                                        text: "Bài viết bạn vừa chọn"
                                        textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                        textStyle.fontWeight: FontWeight.Bold
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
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
                                                text: ListItemData ? (ListItemData.headerTitle ? ListItemData.headerTitle : ListItemData.authorLine) : ""
                                                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                                textStyle.fontWeight: FontWeight.Bold
                                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                            }
                                            Container {
                                                visible: ListItemData ? !!ListItemData.hasMeta : false
                                                topMargin: ui.du(0.2)
                                                layout: StackLayout {
                                                    orientation: LayoutOrientation.LeftToRight
                                                }
                                                Label {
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
                                            }
                                        }
                                        gestureHandlers: TapHandler {
                                            onTapped: cardRoot.ListItem.view.doOpenAuthor(ListItemData)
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

        // Floating 7-reaction overlay tray
        Container {
            visible: entityPage.rxPickerOpen
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            background: Color.create("#66000000")
            layout: DockLayout {}
            gestureHandlers: TapHandler {
                onTapped: entityPage.closeRx()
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
                            text: entityPage.rxTargetAuthor.length > 0 ? ("Cảm xúc cho " + entityPage.rxTargetAuthor) : "Chọn cảm xúc"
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
                                onTapped: entityPage.closeRx()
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
                            background: entityPage.rxTargetCur === 1 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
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
                                textStyle.color: entityPage.rxTargetCur === 1 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: entityPage.rxTargetCur === 1 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: entityPage.pickRx(1)
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: entityPage.rxTargetCur === 2 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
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
                                textStyle.color: entityPage.rxTargetCur === 2 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: entityPage.rxTargetCur === 2 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: entityPage.pickRx(2)
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: entityPage.rxTargetCur === 16 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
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
                                textStyle.color: entityPage.rxTargetCur === 16 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: entityPage.rxTargetCur === 16 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: entityPage.pickRx(16)
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: entityPage.rxTargetCur === 4 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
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
                                textStyle.color: entityPage.rxTargetCur === 4 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: entityPage.rxTargetCur === 4 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: entityPage.pickRx(4)
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: entityPage.rxTargetCur === 3 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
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
                                textStyle.color: entityPage.rxTargetCur === 3 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: entityPage.rxTargetCur === 3 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: entityPage.pickRx(3)
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: entityPage.rxTargetCur === 7 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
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
                                textStyle.color: entityPage.rxTargetCur === 7 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: entityPage.rxTargetCur === 7 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: entityPage.pickRx(7)
                            }
                        }
                        Container {
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            topPadding: ui.du(1.2)
                            bottomPadding: ui.du(1.0)
                            background: entityPage.rxTargetCur === 8 ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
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
                                textStyle.color: entityPage.rxTargetCur === 8 ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: entityPage.rxTargetCur === 8 ? FontWeight.Bold : FontWeight.Normal
                                multiline: true
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: entityPage.pickRx(8)
                            }
                        }
                    }

                    Container {
                        visible: entityPage.rxTargetCur > 0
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
                            onTapped: entityPage.pickRx(0)
                        }
                    }
                }
            }
        }
    }
}
