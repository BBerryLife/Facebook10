// FacebookX v0.4.36 - PostDetailPage (Single-call cached comments + async avatars + group header + 7 reactions + SD/HD video)
import bb.cascades 1.4
import bb.system 1.2
import QtQuick 1.0 as QQ

Page {
    id: detailPage
    actionBarVisibility: ChromeVisibility.Hidden

    property bool isSubPage: true
    property bool isEntityPage: false
    property variant navPane: null
    property bool hostReady: false
    property string base: "http://127.0.0.1:47835"

    property string postId: ""
    property string permalink: ""
    property string initial: "F"
    property string avatarFallback: "asset:///icons/av_0.png"
    property bool hasAvatar: false
    property string avatarUri: ""
    property string authorId: ""
    property string authorUrl: ""
    property string authorAvatarUrl: ""
    property string authorName: "Facebook"
    property string authorLine: "Facebook"
    property string groupName: ""
    property string groupUrl: ""
    property bool hasGroupHeader: false
    property string headerTitle: "Facebook"
    property string headerSub: ""
    property string metaLine: ""
    property string fullText: ""
    property string videoTitle: ""
    property bool hasVideo: false
    property bool hasPlayable: false
    property bool hasHD: false
    property string videoKey: ""
    property int videoSlot: -1
    property string videoPermalink: ""
    property bool videoHydrating: false
    property bool videoHydrateDone: false
    property int videoHydrateGen: 0
    property string videoHydrateQual: ""
    property bool hasImage: false
    property string imageUri: ""
    property bool hasImage2: false
    property string image2Uri: ""
    property bool hasExtraPhotos: false
    property string extraPhotosText: ""
    property string imagesJson: "[]"
    property string imagesLocalJson: "[]"

    property string feedbackId: ""
    property bool liked: false
    property int viewerReaction: 0
    property int reactions: 0
    property int comments: 0
    property int shares: 0

    property string commentsArrJson: "[]"
    property string commentsCursor: ""
    property bool commentsHasMore: false
    property bool canRetryMore: false
    property bool commentsExhausted: false
    property bool commentsLoading: false
    property string commentsNote: ""
    property bool hydrating: false
    property double lastAutoMoreMs: 0
    property string cmAvatarKey: ""
    property int cmAvatarSeq: 0
    property int cmAvatarPending: 0
    property bool cmAvatarPolling: false
    property int cmAvatarErrors: 0
    property int cmReqGen: 0
    property bool openedFromNotif: false
    property string notifTargetUrl: ""
    property string notifPostId: ""
    property string notifRawUrl: ""
    property string notifFallbackText: ""
    property int notifReqGen: 0
    property double notifTimeUnix: 0
    property string notifActorAvatarUrl: ""
    property string notifMediaKey: ""
    property int notifMediaSeq: 0
    property int notifMediaTicks: 0
    property int notifMediaErrors: 0
    property bool notifMediaPolling: false
    property bool notifSeedApplied: false
    property bool notifFinalLoaded: false

    function stopTimers() {
        cmAvatarTimer.stop()
        videoHydrateTimer.stop()
        notifMediaTimer.stop()
        detailPage.videoHydrateGen = detailPage.videoHydrateGen + 1
        detailPage.notifReqGen = detailPage.notifReqGen + 1
        detailPage.videoHydrating = false
        detailPage.cmAvatarPending = 0
        detailPage.cmAvatarPolling = false
        detailPage.notifMediaPolling = false
        detailPage.notifMediaKey = ""
    }

    property bool reactBusy: false
    property bool showRxTray: false
    property bool showShareBox: false
    property string actionError: ""
    property bool needsProbe: false

    property string replyToId: ""
    property string replyToNodeId: ""
    property string replyToLegacyId: ""
    property string replyToFeedbackId: ""
    property string replyToAuthor: ""
    property string replyToAuthorId: ""
    property bool commentBusy: false

    function authToken() {
        return (typeof m10 !== "undefined" && m10.token) ? m10.token : (detailPage.hostReady ? detailPage.navPane.getToken() : "")
    }

    function toFileUri(p) {
        if (!p || p.length === 0) return ""
        return (p.indexOf("file://") === 0) ? p : ("file://" + p)
    }

    function parseJsonArr(raw) {
        if (!raw || raw.length === 0) return []
        try {
            var a = JSON.parse(raw)
            return (a && a.length >= 0) ? a : []
        } catch (e) {
            return []
        }
    }

    function rxIconFor(k) {
        if (detailPage.hostReady) return detailPage.navPane.rxMetaIcon(k)
        return k > 0 ? ("asset:///icons/rx_" + k + ".png") : "asset:///icons/ic_like.png"
    }

    function rxLabelFor(k) {
        if (detailPage.hostReady) return detailPage.navPane.rxMetaLabel(k)
        return k > 0 ? "Đã thích" : "Thích"
    }

    function rxColorFor(k) {
        if (detailPage.hostReady) return detailPage.navPane.rxMetaColor(k)
        return k > 0 ? "#0866FF" : "#65676B"
    }

    function pickFallbackAv(name) {
        if (detailPage.hostReady) return detailPage.navPane.pickAvatarFallback(name)
        return "asset:///icons/av_0.png"
    }

    function pickInit(name) {
        if (detailPage.hostReady) return detailPage.navPane.pickInitial(name)
        return "F"
    }

    function makeStatsLine() {
        if (detailPage.hostReady) {
            return detailPage.navPane.buildStatsLine(detailPage.reactions, detailPage.comments, detailPage.shares, detailPage.viewerReaction)
        }
        return ""
    }

    function syncBackToFeed() {
        if (!detailPage.hostReady) return
        detailPage.navPane.syncAllModels(
            detailPage.postId,
            detailPage.feedbackId,
            detailPage.viewerReaction,
            detailPage.reactions,
            detailPage.comments,
            detailPage.shares,
            detailPage.commentsArrJson
        )
    }

    function applyAlbumArrays(urls, locs) {
        var u = (urls && urls.length > 0) ? urls : detailPage.parseJsonArr(detailPage.imagesJson)
        var l = (locs && locs.length > 0) ? locs : detailPage.parseJsonArr(detailPage.imagesLocalJson)
        if (u.length === 0 && detailPage.hasImage) {
            l = [detailPage.imageUri]
        }
        detailPage.imagesJson = JSON.stringify(u)
        detailPage.imagesLocalJson = JSON.stringify(l)
        var shown = []
        for (var i = 0; i < l.length; i++) {
            if (l[i] && ("" + l[i]).length > 0) shown.push(detailPage.toFileUri("" + l[i]))
        }
        if (shown.length > 0) {
            detailPage.hasImage = true
            detailPage.imageUri = shown[0]
        }
        if (shown.length > 1) {
            detailPage.hasImage2 = true
            detailPage.image2Uri = shown[1]
        }
        var total = u.length > shown.length ? u.length : shown.length
        if (detailPage.hasImage2 && total > 2) {
            detailPage.hasExtraPhotos = true
            detailPage.extraPhotosText = "+" + (total - 2)
        } else if (!detailPage.hasImage2 && total > 1) {
            detailPage.hasExtraPhotos = true
            detailPage.extraPhotosText = "+" + (total - 1) + " ảnh"
        } else {
            detailPage.hasExtraPhotos = false
            detailPage.extraPhotosText = ""
        }
    }

    function makeHeaderRow() {
        var rk = detailPage.viewerReaction
        var st = detailPage.makeStatsLine()
        var cnt = detailPage.parseJsonArr(detailPage.commentsArrJson).length
        var cmHead = "Bình luận"
        if (detailPage.comments > cnt) cmHead = "Bình luận (" + cnt + "/" + detailPage.comments + ")"
        else if (cnt > 0) cmHead = "Bình luận (" + cnt + ")"
        return {
            "t": "header",
            "initial": detailPage.initial,
            "avatarFallback": detailPage.avatarFallback,
            "hasAvatar": detailPage.hasAvatar,
            "avatarUri": detailPage.avatarUri,
            "authorId": detailPage.authorId,
            "authorUrl": detailPage.authorUrl,
            "authorName": detailPage.authorName,
            "authorLine": detailPage.authorLine,
            "groupName": detailPage.groupName,
            "groupUrl": detailPage.groupUrl,
            "hasGroupHeader": detailPage.hasGroupHeader,
            "headerTitle": (detailPage.headerTitle && detailPage.headerTitle.length > 0) ? detailPage.headerTitle : detailPage.authorLine,
            "headerSub": (detailPage.headerSub && detailPage.headerSub.length > 0) ? detailPage.headerSub : detailPage.metaLine,
            "metaLine": detailPage.metaLine,
            "hasMeta": detailPage.metaLine.length > 0,
            "fullText": detailPage.fullText,
            "hasImage": detailPage.hasImage,
            "imageUri": detailPage.imageUri,
            "hasImage2": detailPage.hasImage2,
            "image2Uri": detailPage.image2Uri,
            "hasExtraPhotos": detailPage.hasExtraPhotos,
            "extraPhotosText": detailPage.extraPhotosText,
            "hasVideo": detailPage.hasVideo,
            "hasPlayable": detailPage.hasPlayable,
            "hasHD": detailPage.hasHD,
            "videoSlot": detailPage.videoSlot,
            "videoHydrating": detailPage.videoHydrating,
            "videoHydrateDone": detailPage.videoHydrateDone,
            "statsLine": st,
            "hasStats": st.length > 0,
            "hasStatsRx": detailPage.reactions > 0 || rk > 0,
            "statsRxIcon": rk > 0 ? detailPage.rxIconFor(rk) : "asset:///icons/rx_1.png",
            "viewerReaction": rk,
            "rxIcon": detailPage.rxIconFor(rk),
            "rxLabel": detailPage.reactBusy ? "..." : detailPage.rxLabelFor(rk),
            "rxColor": detailPage.rxColorFor(rk),
            "showRxTray": detailPage.showRxTray,
            "showShareBox": detailPage.showShareBox,
            "hasPermalink": detailPage.permalink.length > 0,
            "permalink": detailPage.permalink,
            "actionError": detailPage.actionError,
            "hasError": detailPage.actionError.length > 0,
            "needsProbe": detailPage.needsProbe,
            "cmHeader": cmHead,
            "cmBusy": detailPage.hydrating || detailPage.commentsLoading
        }
    }

    function updateHeaderOnly() {
        if (detailModel.size() > 0) {
            detailModel.replace(0, detailPage.makeHeaderRow())
        } else {
            detailPage.rebuildList()
        }
    }

    function normalizeCommentRow(cm, idx) {
        var au = (cm && cm.author && cm.author.length > 0) ? cm.author : "Người dùng"
        var avLoc = (cm && cm.author_avatar_local) ? ("" + cm.author_avatar_local) : ""
        var imgUrl = (cm && cm.image_url) ? ("" + cm.image_url) : ""
        var imgLoc = (cm && cm.image_local) ? ("" + cm.image_local) : ""
        var txt = (cm && cm.text) ? ("" + cm.text) : ""
        var likes = (cm && cm.likes > 0) ? cm.likes : 0
        var vliked = !!(cm && cm.viewer_liked)
        var tStr = (cm && cm.time_label) ? ("" + cm.time_label) : ""
        var fbId = (cm && cm.feedback_id) ? ("" + cm.feedback_id) : ""
        var nodeId = (cm && cm.id) ? ("" + cm.id) : ""
        var legId = (cm && cm.legacy_id) ? ("" + cm.legacy_id) : ""
        var cid = (legId.length > 0) ? legId : nodeId
        var likeTxt = vliked ? "Đã thích" : "Thích"
        if (likes > 0) likeTxt = likeTxt + " (" + likes + ")"
        return {
            "t": "comment",
            "cmIndex": idx,
            "cmId": cid,
            "cmNodeId": nodeId,
            "cmLegacyId": legId,
            "feedbackId": fbId,
            "author": au,
            "authorId": (cm && cm.author_id) ? ("" + cm.author_id) : "",
            "authorUrl": (cm && cm.author_url) ? ("" + cm.author_url) : "",
            "initial": detailPage.pickInit(au),
            "avatarFallback": detailPage.pickFallbackAv(au),
            "avatarUrl": (cm && cm.author_avatar_url) ? ("" + cm.author_avatar_url) : "",
            "hasAvatar": avLoc.length > 0,
            "avatarUri": avLoc.length > 0 ? detailPage.toFileUri(avLoc) : "",
            "text": txt,
            "hasText": txt.length > 0,
            "imageUrl": imgUrl,
            "imageLocal": imgLoc,
            "hasImageUrl": imgUrl.length > 0,
            "hasImage": imgLoc.length > 0,
            "imageUri": imgLoc.length > 0 ? detailPage.toFileUri(imgLoc) : "",
            "timeLabel": tStr,
            "hasTime": tStr.length > 0,
            "likes": likes,
            "viewerLiked": vliked,
            "likeText": likeTxt,
            "canLike": fbId.length > 0,
            "canReply": (cid.length > 0 || fbId.length > 0),
            "isReply": !!(cm && cm.is_reply)
        }
    }

    function makeFooterRow(arrLen, busyOverride) {
        var isBusy = (typeof busyOverride === "boolean") ? busyOverride : detailPage.commentsLoading
        var showMoreRow = (detailPage.commentsHasMore || detailPage.canRetryMore) && arrLen > 0
        if (showMoreRow) {
            var moreLbl = "Tải thêm bình luận"
            if (isBusy) {
                moreLbl = "Đang tải thêm bình luận..."
            } else if (detailPage.comments > arrLen) {
                moreLbl = "Tải thêm bình luận (" + arrLen + "/" + detailPage.comments + ")"
            }
            return {
                "t": "more_comments",
                "loading": isBusy,
                "label": moreLbl
            }
        }
        if (detailPage.commentsExhausted && arrLen > 0 && detailPage.comments > arrLen) {
            return {
                "t": "empty_comments",
                "loading": false,
                "label": "Đã hiện hết bình luận khả dụng (" + arrLen + "/" + detailPage.comments + " — phần còn lại có thể là phản hồi ẩn hoặc bị Facebook lọc). Chạm để tải lại."
            }
        }
        if (arrLen === 0) {
            var busyNow = detailPage.hydrating || isBusy
            var msg = busyNow ? ((detailPage.hydrating && detailPage.commentsNote.length > 0) ? detailPage.commentsNote : "Đang tải bình luận từ Facebook...") : (detailPage.commentsNote.length > 0 ? detailPage.commentsNote : "Chưa có bình luận hiển thị — chạm để tải lại.")
            return {
                "t": "empty_comments",
                "loading": busyNow,
                "label": msg
            }
        }
        return false
    }

    function sameCommentRow(a, b) {
        if (!a || !b) return false
        return a.t === b.t &&
            a.cmIndex === b.cmIndex &&
            a.cmId === b.cmId &&
            a.feedbackId === b.feedbackId &&
            a.author === b.author &&
            (!!a.hasAvatar) === (!!b.hasAvatar) &&
            a.avatarUri === b.avatarUri &&
            a.text === b.text &&
            (!!a.hasImage) === (!!b.hasImage) &&
            a.imageUri === b.imageUri &&
            a.timeLabel === b.timeLabel &&
            a.likes === b.likes &&
            (!!a.viewerLiked) === (!!b.viewerLiked) &&
            a.likeText === b.likeText &&
            (!!a.canLike) === (!!b.canLike) &&
            (!!a.canReply) === (!!b.canReply) &&
            (!!a.isReply) === (!!b.isReply)
    }

    function setMoreCommentsBusy(busy) {
        detailPage.updateHeaderOnly()
        var sz = detailModel.size()
        if (sz <= 1) return
        var lastIdx = sz - 1
        var lastRow = detailModel.value(lastIdx)
        if (lastRow && lastRow.t === "more_comments") {
            var arrLen = detailPage.parseJsonArr(detailPage.commentsArrJson).length
            var nextFooter = detailPage.makeFooterRow(arrLen, !!busy)
            if (nextFooter) {
                detailModel.replace(lastIdx, nextFooter)
            }
        }
    }

    function syncCommentsModel() {
        var arr = detailPage.parseJsonArr(detailPage.commentsArrJson)
        var footer = detailPage.makeFooterRow(arr.length)
        var first = detailModel.size() > 0 ? detailModel.value(0) : false
        if (!first || first.t !== "header") {
            detailModel.clear()
            detailModel.append(detailPage.makeHeaderRow())
            for (var i = 0; i < arr.length; i++) {
                detailModel.append(detailPage.normalizeCommentRow(arr[i], i))
            }
            if (footer) detailModel.append(footer)
            return
        }
        detailModel.replace(0, detailPage.makeHeaderRow())
        for (var j = 0; j < arr.length; j++) {
            var rowIdx = j + 1
            var nextRow = detailPage.normalizeCommentRow(arr[j], j)
            if (rowIdx < detailModel.size()) {
                var curRow = detailModel.value(rowIdx)
                if (!detailPage.sameCommentRow(curRow, nextRow)) {
                    detailModel.replace(rowIdx, nextRow)
                }
            } else {
                detailModel.append(nextRow)
            }
        }
        var targetLen = 1 + arr.length
        if (footer) {
            if (targetLen < detailModel.size()) {
                var curF = detailModel.value(targetLen)
                if (!curF || curF.t !== footer.t || curF.label !== footer.label || (!!curF.loading) !== (!!footer.loading)) {
                    detailModel.replace(targetLen, footer)
                }
            } else {
                detailModel.append(footer)
            }
            targetLen = targetLen + 1
        }
        while (detailModel.size() > targetLen) {
            detailModel.removeAt(detailModel.size() - 1)
        }
    }

    function rebuildList() {
        detailPage.syncCommentsModel()
    }

    function insertReplyUnderParent(parentNodeId, parentLegacyId, parentFbId, replyCm) {
        if (!replyCm) return
        var arr = detailPage.parseJsonArr(detailPage.commentsArrJson)
        var pids = {}
        if (parentNodeId && parentNodeId.length > 0) pids[parentNodeId] = true
        if (parentLegacyId && parentLegacyId.length > 0) pids[parentLegacyId] = true
        if (parentFbId && parentFbId.length > 0) pids[parentFbId] = true
        var parentIdx = -1
        var rid = replyCm.id ? ("" + replyCm.id) : ""
        var rleg = replyCm.legacy_id ? ("" + replyCm.legacy_id) : ""
        for (var i = 0; i < arr.length; i++) {
            var c = arr[i]
            if (!c) continue
            var cid = c.id ? ("" + c.id) : ""
            var cleg = c.legacy_id ? ("" + c.legacy_id) : ""
            var cfb = c.feedback_id ? ("" + c.feedback_id) : ""
            if ((rid.length > 0 && cid === rid) || (rleg.length > 0 && cleg === rleg)) {
                return
            }
            if (parentIdx < 0 && ((cid.length > 0 && pids[cid]) || (cleg.length > 0 && pids[cleg]) || (cfb.length > 0 && pids[cfb]))) {
                parentIdx = i
            }
        }
        replyCm.is_reply = true
        if (parentIdx >= 0) {
            var ins = parentIdx + 1
            while (ins < arr.length && arr[ins] && arr[ins].is_reply) {
                ins = ins + 1
            }
            arr.splice(ins, 0, replyCm)
        } else {
            arr.push(replyCm)
        }
        if (arr.length > 160) arr = arr.slice(0, 160)
        try { detailPage.commentsArrJson = JSON.stringify(arr) } catch (e) {}
    }

    function mergeComments(incoming, prepend, replaceOrder) {
        var cur = detailPage.parseJsonArr(detailPage.commentsArrJson)
        var src = (incoming && incoming.length > 0) ? incoming : []
        var out = []
        var idxByKey = {}
        function copyMissingFields(ex, cm) {
            var cimg = cm.image_url ? ("" + cm.image_url) : ""
            if ((!ex.author_avatar_local || ex.author_avatar_local.length === 0) && cm.author_avatar_local && cm.author_avatar_local.length > 0) {
                ex.author_avatar_local = cm.author_avatar_local
            }
            if ((!ex.author_avatar_url || ex.author_avatar_url.length === 0) && cm.author_avatar_url && cm.author_avatar_url.length > 0) {
                ex.author_avatar_url = cm.author_avatar_url
            }
            if ((!ex.image_local || ex.image_local.length === 0) && cm.image_local && cm.image_local.length > 0) {
                ex.image_local = cm.image_local
            }
            if ((!ex.image_url || ex.image_url.length === 0) && cimg.length > 0) {
                ex.image_url = cimg
            }
            if ((!ex.time_label || ex.time_label.length === 0) && cm.time_label && cm.time_label.length > 0) {
                ex.time_label = cm.time_label
            }
            if ((!ex.feedback_id || ex.feedback_id.length === 0) && cm.feedback_id && cm.feedback_id.length > 0) {
                ex.feedback_id = cm.feedback_id
            }
        }
        function pushUnique(cm) {
            if (!cm) return
            var ctxt = cm.text ? ("" + cm.text) : ""
            var cimg = cm.image_url ? ("" + cm.image_url) : ""
            if (ctxt.length === 0 && cimg.length === 0) return
            var key = (cm.id && cm.id.length > 0) ? ("id:" + cm.id) : ("tx:" + (cm.author ? cm.author : "") + "|" + ctxt + "|" + cimg)
            if (typeof idxByKey[key] === "number") {
                copyMissingFields(out[idxByKey[key]], cm)
                return
            }
            idxByKey[key] = out.length
            out.push(cm)
        }
        if (prepend || (replaceOrder && src.length > 0)) {
            for (var p = 0; p < src.length; p++) pushUnique(src[p])
            for (var c = 0; c < cur.length; c++) pushUnique(cur[c])
        } else {
            for (var c2 = 0; c2 < cur.length; c2++) pushUnique(cur[c2])
            for (var p2 = 0; p2 < src.length; p2++) pushUnique(src[p2])
        }
        var added = out.length - cur.length
        if (added < 0) added = 0
        detailPage.commentsArrJson = JSON.stringify(out)
        return added
    }

    function scheduleAvatarPoll(key, seq, pending) {
        if (!key || key.length === 0) return
        if (detailPage.cmAvatarKey !== key) {
            detailPage.cmAvatarKey = key
            detailPage.cmAvatarSeq = 0
        }
        detailPage.cmAvatarPending = (typeof pending === "number" && pending > 0) ? pending : 0
        detailPage.cmAvatarErrors = 0
        if (detailPage.cmAvatarPending > 0 && !detailPage.cmAvatarPolling) {
            cmAvatarTimer.start()
        } else if (typeof seq === "number" && seq > detailPage.cmAvatarSeq && !detailPage.cmAvatarPolling) {
            cmAvatarTimer.start()
        }
    }

    function applyCommentAvatarUpdates(updates) {
        if (!updates || updates.length === 0) return
        var byUrl = {}
        var byImg = {}
        var hasAny = false
        for (var i = 0; i < updates.length; i++) {
            var u = updates[i]
            if (u && u.author_avatar_url && u.author_avatar_local) {
                byUrl["" + u.author_avatar_url] = "" + u.author_avatar_local
                hasAny = true
            }
            if (u && u.image_url && u.image_local) {
                byImg["" + u.image_url] = "" + u.image_local
                hasAny = true
            }
        }
        if (!hasAny) return
        var arr = detailPage.parseJsonArr(detailPage.commentsArrJson)
        var arrChanged = false
        for (var j = 0; j < arr.length; j++) {
            var cm = arr[j]
            if (!cm) continue
            if (cm.author_avatar_url && byUrl["" + cm.author_avatar_url]) {
                var lp = byUrl["" + cm.author_avatar_url]
                if (cm.author_avatar_local !== lp) {
                    cm.author_avatar_local = lp
                    arrChanged = true
                }
            }
            if (cm.image_url && byImg["" + cm.image_url]) {
                var ilp = byImg["" + cm.image_url]
                if (cm.image_local !== ilp) {
                    cm.image_local = ilp
                    arrChanged = true
                }
            }
        }
        if (arrChanged) {
            detailPage.commentsArrJson = JSON.stringify(arr)
        }
        var mSize = detailModel.size()
        for (var m = 1; m < mSize; m++) {
            var row = detailModel.value(m)
            if (!row || row.t !== "comment") continue
            var dirty = false
            if (row.avatarUrl && byUrl["" + row.avatarUrl]) {
                var lp2 = byUrl["" + row.avatarUrl]
                var uri = detailPage.toFileUri(lp2)
                if (!row.hasAvatar || row.avatarUri !== uri) {
                    row.hasAvatar = true
                    row.avatarUri = uri
                    dirty = true
                }
            }
            if (row.imageUrl && byImg["" + row.imageUrl]) {
                var ilp2 = byImg["" + row.imageUrl]
                var iuri = detailPage.toFileUri(ilp2)
                if (!row.hasImage || row.imageUri !== iuri) {
                    row.hasImage = true
                    row.imageLocal = ilp2
                    row.imageUri = iuri
                    dirty = true
                }
            }
            if (dirty) {
                detailModel.replace(m, row)
            }
        }
    }

    function pollCommentAvatars() {
        if (detailPage.cmAvatarPolling || detailPage.cmAvatarKey.length === 0) return
        detailPage.cmAvatarPolling = true
        var myKey = detailPage.cmAvatarKey
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            detailPage.cmAvatarPolling = false
            if (detailPage.cmAvatarKey !== myKey) return
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) {
                detailPage.cmAvatarErrors = detailPage.cmAvatarErrors + 1
                if (detailPage.cmAvatarErrors < 4 && detailPage.cmAvatarPending > 0) {
                    cmAvatarTimer.start()
                }
                return
            }
            detailPage.cmAvatarErrors = 0
            if (r.updates && r.updates.length > 0) {
                detailPage.applyCommentAvatarUpdates(r.updates)
            }
            if (typeof r.seq === "number" && r.seq > detailPage.cmAvatarSeq) {
                detailPage.cmAvatarSeq = r.seq
            }
            detailPage.cmAvatarPending = (typeof r.pending === "number" && r.pending > 0) ? r.pending : 0
            if (detailPage.cmAvatarPending > 0) {
                cmAvatarTimer.start()
            }
        }
        var url = detailPage.base + "/api/comments/avatars?key=" + encodeURIComponent(myKey) + "&since=" + detailPage.cmAvatarSeq
        x.open("GET", url, true)
        var tok = detailPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function onVideoHydrateTimeout() {
        if (!detailPage.videoHydrating) return
        detailPage.videoHydrateGen = detailPage.videoHydrateGen + 1
        detailPage.videoHydrating = false
        detailPage.videoHydrateDone = true
        var q = detailPage.videoHydrateQual
        detailPage.videoHydrateQual = ""
        detailPage.updateHeaderOnly()
        if (q && q.length > 0 && detailPage.hostReady) {
            detailPage.navPane.showToast("Hết thời gian tìm link MP4 — anh bấm Mở trình duyệt để phát nhé.")
        }
    }

    function hydrateVideoStreams(autoPlayQual) {
        if (detailPage.videoHydrating) return
        if ((!detailPage.permalink || detailPage.permalink.length === 0) && (!detailPage.videoPermalink || detailPage.videoPermalink.length === 0)) {
            if (autoPlayQual && detailPage.hostReady) detailPage.navPane.showToast("Bài viết không có liên kết gốc để nạp video.")
            return
        }
        var myGen = detailPage.videoHydrateGen + 1
        detailPage.videoHydrateGen = myGen
        detailPage.videoHydrating = true
        detailPage.videoHydrateDone = false
        detailPage.videoHydrateQual = autoPlayQual ? ("" + autoPlayQual) : ""
        videoHydrateTimer.stop()
        videoHydrateTimer.start()
        detailPage.updateHeaderOnly()
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            if (detailPage.videoHydrateGen !== myGen) return
            videoHydrateTimer.stop()
            detailPage.videoHydrating = false
            detailPage.videoHydrateDone = true
            detailPage.videoHydrateQual = ""
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (r && r.ok) {
                if (r.has_video) detailPage.hasVideo = true
                if (typeof r.video_slot === "number" && r.video_slot >= 0) detailPage.videoSlot = r.video_slot
                if (r.video_permalink && r.video_permalink.length > 0) detailPage.videoPermalink = r.video_permalink
                if (r.has_playable && r.video_key && r.video_key.length > 0) {
                    detailPage.hasPlayable = true
                    detailPage.hasHD = !!r.has_hd
                    detailPage.videoKey = r.video_key
                }
                if ((r.images && r.images.length > 0) || (r.images_local && r.images_local.length > 0)) {
                    detailPage.applyAlbumArrays(r.images, r.images_local)
                }
            }
            detailPage.updateHeaderOnly()
            if (autoPlayQual && detailPage.hostReady) {
                if (detailPage.hasPlayable && detailPage.videoKey.length > 0) {
                    detailPage.navPane.playVideo(detailPage.videoKey, autoPlayQual)
                } else {
                    detailPage.navPane.showToast("Chưa lấy được link MP4 trực tiếp — anh bấm Mở trình duyệt để phát nhé.")
                }
            }
        }
        x.open("POST", detailPage.base + "/api/post/hydrate", true)
        var tok = detailPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.setRequestHeader("Content-Type", "application/json")
        x.send(JSON.stringify({
            "post_id": detailPage.postId,
            "permalink": (detailPage.permalink && detailPage.permalink.length > 0) ? detailPage.permalink : detailPage.videoPermalink,
            "video_permalink": detailPage.videoPermalink,
            "video_only": true
        }))
    }

    function applyNotifPostPayload(p, r, isSeed) {
        var aName = (p.author && ("" + p.author).length > 0) ? ("" + p.author) : "Facebook"
        detailPage.postId = p.id ? ("" + p.id) : detailPage.notifPostId
        detailPage.permalink = (p.permalink && ("" + p.permalink).length > 0) ? ("" + p.permalink) : (r.canonical_url ? ("" + r.canonical_url) : detailPage.notifTargetUrl)
        detailPage.authorName = aName
        detailPage.authorLine = aName
        detailPage.authorId = p.author_id ? ("" + p.author_id) : ""
        detailPage.authorUrl = p.author_url ? ("" + p.author_url) : ""
        var nextAvUrl = p.author_avatar_url ? ("" + p.author_avatar_url) : ""
        detailPage.authorAvatarUrl = nextAvUrl
        detailPage.initial = detailPage.pickInit(aName)
        detailPage.avatarFallback = detailPage.hostReady ? detailPage.navPane.pickAvatarFallback(aName) : "asset:///icons/av_0.png"
        var avLoc = p.author_avatar_local ? ("" + p.author_avatar_local) : ""
        if (avLoc.length > 0) {
            detailPage.hasAvatar = true
            detailPage.avatarUri = detailPage.toFileUri(avLoc)
        } else if (!(detailPage.hasAvatar && detailPage.avatarUri.length > 0 && nextAvUrl.length > 0 && nextAvUrl === detailPage.notifActorAvatarUrl)) {
            detailPage.hasAvatar = false
            detailPage.avatarUri = ""
        }
        var gName = p.context ? ("" + p.context) : ""
        var gUrl = (p.group_url && ("" + p.group_url).length > 0) ? ("" + p.group_url) : (r.group_url ? ("" + r.group_url) : (detailPage.hostReady ? detailPage.navPane.extractGroupUrlFromPerm(detailPage.permalink) : ""))
        detailPage.groupUrl = gUrl
        detailPage.hasGroupHeader = (gName.length > 0 || gUrl.length > 0)
        detailPage.groupName = (detailPage.hasGroupHeader && gName.length === 0) ? "Nhóm Facebook" : gName
        var tLbl = (p.time_label && ("" + p.time_label).length > 0) ? ("" + p.time_label) : ((p.time_unix && detailPage.hostReady) ? detailPage.navPane.fmtUnix(p.time_unix) : detailPage.metaLine)
        detailPage.metaLine = tLbl
        if (detailPage.hasGroupHeader) {
            detailPage.headerTitle = detailPage.groupName
            detailPage.headerSub = tLbl.length > 0 ? (aName + " · " + tLbl) : aName
        } else {
            detailPage.headerTitle = aName
            detailPage.headerSub = tLbl
        }
        var bodyTx = (p.full_text && ("" + p.full_text).length > 0) ? ("" + p.full_text) : ((p.text && ("" + p.text).length > 0) ? ("" + p.text) : detailPage.notifFallbackText)
        detailPage.fullText = bodyTx
        detailPage.videoTitle = p.video_title ? ("" + p.video_title) : ""
        detailPage.hasVideo = !!p.has_video
        detailPage.hasPlayable = !!p.has_playable
        detailPage.hasHD = !!p.has_hd
        detailPage.videoKey = p.video_key ? ("" + p.video_key) : ""
        detailPage.videoSlot = (typeof p.video_slot === "number") ? p.video_slot : -1
        detailPage.videoPermalink = p.video_permalink ? ("" + p.video_permalink) : ""
        detailPage.hasImage = false
        detailPage.imageUri = ""
        detailPage.hasImage2 = false
        detailPage.image2Uri = ""
        detailPage.hasExtraPhotos = false
        detailPage.extraPhotosText = ""
        detailPage.imagesJson = "[]"
        detailPage.imagesLocalJson = "[]"
        var imgs = (p.images && p.images.length > 0) ? p.images.slice(0) : (p.image_url ? [p.image_url] : [])
        var imgLoc0 = p.image_local ? ("" + p.image_local) : ""
        var locs = (p.images_local && p.images_local.length > 0) ? p.images_local.slice(0) : []
        if (imgLoc0.length > 0) {
            if (locs.length === 0) {
                locs = [imgLoc0]
            } else if (!locs[0] || ("" + locs[0]).length === 0) {
                locs[0] = imgLoc0
            }
        }
        if (imgs.length > 0 || locs.length > 0) {
            detailPage.applyAlbumArrays(imgs, locs)
        }
        if (detailPage.videoSlot < 0 && (detailPage.hasVideo || detailPage.hasPlayable) && detailPage.hasImage && !detailPage.hasImage2) {
            detailPage.videoSlot = 0
        }
        detailPage.feedbackId = p.feedback_id ? ("" + p.feedback_id) : ""
        detailPage.reactions = p.reactions ? p.reactions : 0
        detailPage.comments = p.comments ? p.comments : 0
        detailPage.shares = p.shares ? p.shares : 0
        var rk = p.viewer_reaction ? p.viewer_reaction : (p.viewer_liked ? 1 : 0)
        detailPage.viewerReaction = rk
        detailPage.liked = rk > 0
        var cms = r.comments ? r.comments : []
        if (!isSeed || cms.length > 0) {
            detailPage.commentsArrJson = JSON.stringify(cms)
            detailPage.commentsCursor = r.comments_cursor ? ("" + r.comments_cursor) : ""
            detailPage.commentsHasMore = !!r.comments_has_more && detailPage.commentsCursor.length > 0
        }
        detailPage.commentsExhausted = false
        detailPage.canRetryMore = false
        detailPage.actionError = ""
        if (cms.length > detailPage.comments) {
            detailPage.comments = cms.length
        }
        return cms.length
    }

    function scheduleNotifMediaPoll(key) {
        if (!key || key.length === 0) return
        detailPage.notifMediaKey = "" + key
        detailPage.notifMediaSeq = 0
        detailPage.notifMediaTicks = 0
        detailPage.notifMediaErrors = 0
        if (!detailPage.notifMediaPolling) {
            notifMediaTimer.start()
        }
    }

    function pollNotifMedia() {
        if (detailPage.notifMediaPolling || detailPage.notifMediaKey.length === 0) return
        detailPage.notifMediaPolling = true
        detailPage.notifMediaTicks = detailPage.notifMediaTicks + 1
        var myKey = detailPage.notifMediaKey
        var myGen = detailPage.notifReqGen
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            detailPage.notifMediaPolling = false
            if (detailPage.notifMediaKey !== myKey || detailPage.notifReqGen !== myGen) return
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) {
                detailPage.notifMediaErrors = detailPage.notifMediaErrors + 1
                if (detailPage.notifMediaErrors < 5 && detailPage.notifMediaTicks < 40) {
                    notifMediaTimer.start()
                }
                return
            }
            detailPage.notifMediaErrors = 0
            var changed = false
            if (r.author_avatar_local && ("" + r.author_avatar_local).length > 0) {
                var avU = detailPage.toFileUri("" + r.author_avatar_local)
                if (!detailPage.hasAvatar || detailPage.avatarUri !== avU) {
                    detailPage.hasAvatar = true
                    detailPage.avatarUri = avU
                    changed = true
                }
            }
            var imgs = (r.images && r.images.length > 0) ? r.images.slice(0) : []
            var locs = (r.images_local && r.images_local.length > 0) ? r.images_local.slice(0) : []
            if (r.image_local && ("" + r.image_local).length > 0) {
                if (locs.length === 0) {
                    locs = ["" + r.image_local]
                } else if (!locs[0] || ("" + locs[0]).length === 0) {
                    locs[0] = "" + r.image_local
                }
            }
            var hasNewLoc = false
            for (var i = 0; i < locs.length; i++) {
                if (locs[i] && ("" + locs[i]).length > 0) {
                    hasNewLoc = true
                    break
                }
            }
            if (hasNewLoc && (typeof r.seq !== "number" || r.seq > detailPage.notifMediaSeq || !detailPage.hasImage)) {
                detailPage.applyAlbumArrays(imgs, locs)
                if (detailPage.videoSlot < 0 && (detailPage.hasVideo || detailPage.hasPlayable) && detailPage.hasImage && !detailPage.hasImage2) {
                    detailPage.videoSlot = 0
                }
                changed = true
            }
            if (typeof r.seq === "number" && r.seq > detailPage.notifMediaSeq) {
                detailPage.notifMediaSeq = r.seq
            }
            if (changed) {
                detailPage.updateHeaderOnly()
                detailPage.syncBackToFeed()
            }
            if (r.pending && detailPage.notifMediaTicks < 40) {
                notifMediaTimer.start()
            } else if (!r.pending) {
                detailPage.notifMediaKey = ""
            }
        }
        var url = detailPage.base + "/api/notif/media?key=" + encodeURIComponent(myKey)
        x.open("GET", url, true)
        var tok = detailPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function loadNotifLocalSeed(myGen) {
        var qs = "kind=notif_post&url=" + encodeURIComponent(detailPage.notifTargetUrl)
        if (detailPage.notifPostId.length > 0) qs = qs + "&post_id=" + encodeURIComponent(detailPage.notifPostId)
        if (detailPage.notifRawUrl.length > 0 && detailPage.notifRawUrl !== detailPage.notifTargetUrl) {
            qs = qs + "&raw_url=" + encodeURIComponent(detailPage.notifRawUrl)
        }
        if (detailPage.groupUrl.length > 0) {
            qs = qs + "&group_url=" + encodeURIComponent(detailPage.groupUrl)
        }
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            if (myGen !== detailPage.notifReqGen || detailPage.notifFinalLoaded) return
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok || !r.found || !r.post) return
            detailPage.applyNotifPostPayload(r.post, r, true)
            detailPage.notifSeedApplied = true
            detailPage.commentsNote = "Đang cập nhật dữ liệu mới..."
            detailPage.syncCommentsModel()
        }
        x.open("GET", detailPage.base + "/api/local/seed?" + qs, true)
        var tok = detailPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function loadFromNotification(targetUrl, postId, rawUrl, notifText, forceRefresh) {
        detailPage.openedFromNotif = true
        detailPage.notifTargetUrl = targetUrl ? ("" + targetUrl) : ""
        detailPage.notifPostId = postId ? ("" + postId) : ""
        detailPage.notifRawUrl = rawUrl ? ("" + rawUrl) : detailPage.notifTargetUrl
        detailPage.notifFallbackText = notifText ? ("" + notifText) : detailPage.fullText
        notifMediaTimer.stop()
        detailPage.notifMediaPolling = false
        detailPage.notifMediaKey = ""
        detailPage.notifMediaSeq = 0
        detailPage.notifSeedApplied = false
        detailPage.notifFinalLoaded = false
        detailPage.notifReqGen = detailPage.notifReqGen + 1
        var myGen = detailPage.notifReqGen
        detailPage.hydrating = true
        detailPage.actionError = ""
        detailPage.commentsNote = "Đang mở bài viết từ thông báo..."
        detailPage.syncCommentsModel()

        if (!forceRefresh) {
            detailPage.loadNotifLocalSeed(myGen)
        }

        var qs = "url=" + encodeURIComponent(detailPage.notifTargetUrl)
        if (detailPage.notifPostId.length > 0) qs = qs + "&post_id=" + encodeURIComponent(detailPage.notifPostId)
        if (detailPage.notifRawUrl.length > 0 && detailPage.notifRawUrl !== detailPage.notifTargetUrl) {
            qs = qs + "&raw_url=" + encodeURIComponent(detailPage.notifRawUrl)
        }
        if (detailPage.notifFallbackText.length > 0) {
            qs = qs + "&notif_text=" + encodeURIComponent(detailPage.notifFallbackText.substring(0, 220))
        }
        if (detailPage.notifTimeUnix > 0) {
            qs = qs + "&notif_ts=" + Math.floor(detailPage.notifTimeUnix)
        }
        if (forceRefresh) qs = qs + "&refresh=1"

        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            if (myGen !== detailPage.notifReqGen) return
            detailPage.notifFinalLoaded = true
            detailPage.hydrating = false
            var r = false
            try {
                if (x.responseText && x.responseText.length > 0) {
                    r = JSON.parse(x.responseText)
                }
            } catch (e) {
                r = false
            }
            if (!r) {
                detailPage.commentsNote = ""
                if (!detailPage.notifSeedApplied) {
                    detailPage.headerTitle = "Thông báo"
                }
                detailPage.actionError = "Không nhận được phản hồi khi mở thông báo."
                detailPage.syncCommentsModel()
                return
            }
            if (r.ok && r.found && r.post) {
                var cmCount = detailPage.applyNotifPostPayload(r.post, r, false)
                detailPage.commentsNote = ""
                if (!r.auto_load_comments && cmCount === 0 && detailPage.comments > 0) {
                    detailPage.commentsNote = "Chạm Tải lại để nạp bình luận."
                }
                detailPage.syncCommentsModel()
                detailPage.syncBackToFeed()
                if (r.media_pending && r.media_key && ("" + r.media_key).length > 0) {
                    detailPage.scheduleNotifMediaPoll("" + r.media_key)
                }
                if (r.cache_key && ("" + r.cache_key).length > 0 && (r.avatar_pending > 0 || r.avatar_seq > detailPage.cmAvatarSeq)) {
                    detailPage.scheduleAvatarPoll("" + r.cache_key, r.avatar_seq, r.avatar_pending)
                }
                if (r.auto_load_comments && detailPage.feedbackId.length > 0) {
                    detailPage.fetchComments(false, !!r.auto_refresh_comments)
                }
                return
            }
            detailPage.commentsNote = ""
            if (!detailPage.notifSeedApplied) {
                detailPage.fullText = detailPage.notifFallbackText
                if (r.canonical_url && ("" + r.canonical_url).length > 0) {
                    detailPage.permalink = "" + r.canonical_url
                }
                if (r.group_url && ("" + r.group_url).length > 0) {
                    detailPage.groupUrl = "" + r.group_url
                    detailPage.groupName = "Mở nhóm chứa thông báo"
                    detailPage.hasGroupHeader = true
                    detailPage.headerTitle = detailPage.groupName
                } else {
                    detailPage.headerTitle = "Thông báo"
                }
            }
            detailPage.actionError = r.error ? ("" + r.error) : "Chưa mở thẳng được đúng bài viết từ thông báo này."
            detailPage.syncCommentsModel()
        }
        x.open("GET", detailPage.base + "/api/notif/open?" + qs, true)
        var tok = detailPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function hydrateAndLoadComments(forceRefresh) {
        if (detailPage.openedFromNotif && (detailPage.authorName === "Thông báo" || detailPage.actionError.length > 0)) {
            detailPage.loadFromNotification(detailPage.notifTargetUrl, detailPage.notifPostId, detailPage.notifRawUrl, detailPage.notifFallbackText, true)
            return
        }
        detailPage.actionError = ""
        detailPage.fetchComments(false, !!forceRefresh)
        if (detailPage.hasVideo && (!detailPage.hasPlayable || !!forceRefresh)) {
            detailPage.hydrateVideoStreams("")
        }
    }

    function fetchComments(more, forceRefresh, expandMode) {
        var isMore = !!more
        var isExpand = !!expandMode
        var isRefresh = !!forceRefresh
        if (detailPage.commentsLoading) return
        if (isMore && !isExpand && (!detailPage.commentsHasMore || detailPage.commentsCursor.length === 0)) return
        detailPage.commentsLoading = true
        if (!isMore && !isExpand) {
            detailPage.commentsNote = ""
            if (isRefresh) {
                detailPage.commentsExhausted = false
                cmAvatarTimer.stop()
                detailPage.cmAvatarSeq = 0
                detailPage.cmAvatarPending = 0
            }
        }
        var curCountBefore = detailPage.parseJsonArr(detailPage.commentsArrJson).length
        if (curCountBefore === 0) {
            detailPage.syncCommentsModel()
        } else if (isMore || isExpand) {
            detailPage.setMoreCommentsBusy(true)
        } else {
            detailPage.updateHeaderOnly()
        }
        detailPage.cmReqGen = detailPage.cmReqGen + 1
        var myGen = detailPage.cmReqGen
        var qs = "feedback_id=" + encodeURIComponent(detailPage.feedbackId) +
            "&post_id=" + encodeURIComponent(detailPage.postId) +
            "&permalink=" + encodeURIComponent(detailPage.permalink)
        if (isExpand) qs = qs + "&expand=1"
        else if (isMore) qs = qs + "&cursor=" + encodeURIComponent(detailPage.commentsCursor)
        else if (isRefresh) qs = qs + "&refresh=1"
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            if (detailPage.cmReqGen !== myGen) return
            detailPage.commentsLoading = false
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (r && r.caps && detailPage.hostReady) detailPage.navPane.applyCaps(r.caps)
            var now = (new Date()).getTime()
            if (!r || !r.ok) {
                detailPage.lastAutoMoreMs = now + 6000
                var emsg = (r && r.error) ? r.error : ("Chưa tải được bình luận (HTTP " + x.status + ").")
                if (isMore || isExpand || curCountBefore > 0) {
                    if (detailPage.hostReady) detailPage.navPane.showToast(emsg)
                } else {
                    detailPage.commentsNote = emsg + " Chạm để thử lại."
                }
                if (isMore || isExpand) {
                    detailPage.setMoreCommentsBusy(false)
                } else if (curCountBefore > 0) {
                    detailPage.updateHeaderOnly()
                } else {
                    detailPage.syncCommentsModel()
                }
                return
            }
            if (r.feedback_id && r.feedback_id.length > 0) detailPage.feedbackId = r.feedback_id
            if (typeof r.reactions === "number" && r.reactions > detailPage.reactions) detailPage.reactions = r.reactions
            if (typeof r.comments_count === "number" && r.comments_count > detailPage.comments) detailPage.comments = r.comments_count
            if (typeof r.shares === "number" && r.shares > detailPage.shares) detailPage.shares = r.shares
            if (typeof r.viewer_reaction === "number" && r.viewer_reaction > 0) {
                detailPage.viewerReaction = r.viewer_reaction
                detailPage.liked = true
            } else if (r.viewer_liked && detailPage.viewerReaction === 0) {
                detailPage.viewerReaction = 1
                detailPage.liked = true
            }
            if ((r.images && r.images.length > 0) || (r.images_local && r.images_local.length > 0)) {
                detailPage.applyAlbumArrays(r.images, r.images_local)
            }
            var localAdded = 0
            if (r.comments && r.comments.length > 0) {
                localAdded = detailPage.mergeComments(r.comments, false, !!r.replace_order)
            }
            var totalNow = detailPage.parseJsonArr(detailPage.commentsArrJson).length
            if (totalNow > detailPage.comments) detailPage.comments = totalNow
            detailPage.commentsCursor = r.cursor ? r.cursor : ""
            detailPage.commentsHasMore = !!(r.has_more && detailPage.commentsCursor.length > 0)
            if (r.exhausted && localAdded <= 0 && !detailPage.commentsHasMore) {
                detailPage.commentsExhausted = true
            } else if (localAdded > 0 || detailPage.commentsHasMore) {
                detailPage.commentsExhausted = false
            }
            detailPage.canRetryMore = !detailPage.commentsHasMore && !detailPage.commentsExhausted && (!!r.can_retry_more || (detailPage.comments > totalNow && totalNow < 120))
            detailPage.lastAutoMoreMs = now + (localAdded > 0 ? 1500 : 7000)
            if (totalNow === 0) {
                if (detailPage.comments > 0) {
                    detailPage.commentsNote = "Bài có " + detailPage.comments + " bình luận nhưng Facebook đang trả trống ở nhánh tải hiện tại" + ((r.note && r.note.length > 0) ? (" (" + r.note + ")") : "") + ". Chạm để thử tải lại."
                } else {
                    detailPage.commentsNote = (r.note && r.note.length > 0) ? ("Chưa lấy được bình luận (" + r.note + "). Chạm để thử tải lại.") : "Bài viết này chưa có bình luận nào. Chạm để tải lại."
                }
            }
            if ((isMore || isExpand) && detailPage.hostReady) {
                if (localAdded > 0) {
                    detailPage.navPane.showToast("Đã tải thêm " + localAdded + " bình luận.")
                } else if (detailPage.commentsExhausted) {
                    detailPage.navPane.showToast("Đã hiển thị hết bình luận khả dụng.")
                } else {
                    detailPage.navPane.showToast("Chưa thấy bình luận mới ở lượt này.")
                }
            }
            detailPage.syncBackToFeed()
            detailPage.syncCommentsModel()
            if (r.cache_key && r.cache_key.length > 0 && (r.avatar_pending > 0 || r.avatar_seq > detailPage.cmAvatarSeq)) {
                detailPage.scheduleAvatarPoll("" + r.cache_key, r.avatar_seq, r.avatar_pending)
            }
        }
        x.open("GET", detailPage.base + "/api/comments?" + qs, true)
        var tok = detailPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.send()
    }

    function maybeAutoLoadComments() {
        if (!detailPage.commentsHasMore || detailPage.commentsLoading || detailPage.hydrating) return
        if (detailPage.commentsCursor.length === 0) return
        var now = (new Date()).getTime()
        if (now < detailPage.lastAutoMoreMs) return
        detailPage.fetchComments(true)
    }

    function sendReaction(targetKey) {
        if (detailPage.reactBusy) return
        var prevK = detailPage.viewerReaction
        var nextK = (prevK === targetKey) ? 0 : targetKey
        var prevReacts = detailPage.reactions
        var delta = 0
        if (prevK === 0 && nextK > 0) delta = 1
        else if (prevK > 0 && nextK === 0) delta = -1
        var nextReacts = prevReacts + delta
        if (nextReacts < 0) nextReacts = 0

        detailPage.showRxTray = false
        detailPage.reactBusy = true
        detailPage.actionError = ""
        detailPage.needsProbe = false
        detailPage.viewerReaction = nextK
        detailPage.liked = nextK > 0
        detailPage.reactions = nextReacts
        detailPage.updateHeaderOnly()

        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            detailPage.reactBusy = false
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (r && r.caps && detailPage.hostReady) detailPage.navPane.applyCaps(r.caps)
            if (!r || !r.ok) {
                detailPage.viewerReaction = prevK
                detailPage.liked = prevK > 0
                detailPage.reactions = prevReacts
                detailPage.actionError = (r && r.error) ? r.error : ("Chưa gửi được cảm xúc (HTTP " + x.status + ").")
                detailPage.needsProbe = !!(r && r.needs_probe)
                detailPage.updateHeaderOnly()
                return
            }
            if (r.feedback_id && r.feedback_id.length > 0) detailPage.feedbackId = r.feedback_id
            var finalK = (typeof r.reaction_type === "number") ? r.reaction_type : (r.liked ? 1 : 0)
            detailPage.viewerReaction = finalK
            detailPage.liked = finalK > 0
            if (typeof r.reactions === "number" && r.reactions >= 0) detailPage.reactions = r.reactions
            detailPage.updateHeaderOnly()
            detailPage.syncBackToFeed()
            if (detailPage.hostReady) {
                detailPage.navPane.showToast(finalK > 0 ? ("Đã thả " + detailPage.rxLabelFor(finalK) + ".") : "Đã bỏ cảm xúc.")
            }
        }
        x.open("POST", detailPage.base + "/api/react", true)
        var tok = detailPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.setRequestHeader("Content-Type", "application/json")
        x.send(JSON.stringify({
            "post_id": detailPage.postId,
            "permalink": detailPage.permalink,
            "feedback_id": detailPage.feedbackId,
            "like": nextK > 0,
            "reaction_type": nextK
        }))
    }

    function toggleCommentLike(row) {
        if (!row || !row.feedbackId || row.feedbackId.length === 0) {
            if (detailPage.hostReady) detailPage.navPane.showToast("Bình luận này chưa có mã tương tác.")
            return
        }
        var idx = row.cmIndex
        var arr = detailPage.parseJsonArr(detailPage.commentsArrJson)
        if (idx < 0 || idx >= arr.length) return
        var prevLiked = !!arr[idx].viewer_liked
        var prevLikes = arr[idx].likes > 0 ? arr[idx].likes : 0
        var nextLiked = !prevLiked
        var nextLikes = prevLikes + (nextLiked ? 1 : -1)
        if (nextLikes < 0) nextLikes = 0
        arr[idx].viewer_liked = nextLiked
        arr[idx].likes = nextLikes
        detailPage.commentsArrJson = JSON.stringify(arr)
        detailPage.rebuildList()

        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (!r || !r.ok) {
                var cur = detailPage.parseJsonArr(detailPage.commentsArrJson)
                if (idx >= 0 && idx < cur.length) {
                    cur[idx].viewer_liked = prevLiked
                    cur[idx].likes = prevLikes
                    detailPage.commentsArrJson = JSON.stringify(cur)
                    detailPage.rebuildList()
                }
                if (detailPage.hostReady) detailPage.navPane.showToast((r && r.error) ? r.error : "Chưa thích được bình luận.")
            }
        }
        x.open("POST", detailPage.base + "/api/comment/react", true)
        var tok = detailPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.setRequestHeader("Content-Type", "application/json")
        x.send(JSON.stringify({
            "feedback_id": row.feedbackId,
            "like": nextLiked,
            "reaction_type": nextLiked ? 1 : 0
        }))
    }

    function startReply(row) {
        if (!row) return
        detailPage.replyToId = row.cmId ? ("" + row.cmId) : ""
        detailPage.replyToNodeId = row.cmNodeId ? ("" + row.cmNodeId) : ""
        detailPage.replyToLegacyId = row.cmLegacyId ? ("" + row.cmLegacyId) : ""
        detailPage.replyToFeedbackId = row.feedbackId ? ("" + row.feedbackId) : ""
        detailPage.replyToAuthor = row.author ? ("" + row.author) : ""
        detailPage.replyToAuthorId = row.authorId ? ("" + row.authorId) : ""
        commentInput.requestFocus()
    }

    function cancelReply() {
        detailPage.replyToId = ""
        detailPage.replyToNodeId = ""
        detailPage.replyToLegacyId = ""
        detailPage.replyToFeedbackId = ""
        detailPage.replyToAuthor = ""
        detailPage.replyToAuthorId = ""
    }

    function sendComment() {
        if (detailPage.commentBusy) return
        var txt = commentInput.text ? commentInput.text.replace(/^\s+|\s+$/g, "") : ""
        if (txt.length === 0) return
        detailPage.commentBusy = true
        detailPage.actionError = ""
        detailPage.needsProbe = false
        detailPage.updateHeaderOnly()
        var repId = detailPage.replyToId
        var repNodeId = detailPage.replyToNodeId
        var repLegacyId = detailPage.replyToLegacyId
        var repFbId = detailPage.replyToFeedbackId
        var repAu = detailPage.replyToAuthor
        var repAuId = detailPage.replyToAuthorId
        var isRep = (repId.length > 0 || repNodeId.length > 0 || repLegacyId.length > 0 || repFbId.length > 0)
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            detailPage.commentBusy = false
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (r && r.caps && detailPage.hostReady) detailPage.navPane.applyCaps(r.caps)
            if (!r || !r.ok) {
                detailPage.actionError = (r && r.error) ? r.error : ("Chưa gửi được bình luận (HTTP " + x.status + ").")
                detailPage.needsProbe = !!(r && r.needs_probe)
                detailPage.updateHeaderOnly()
                return
            }
            commentInput.text = ""
            detailPage.cancelReply()
            if (r.feedback_id && r.feedback_id.length > 0) detailPage.feedbackId = r.feedback_id
            detailPage.comments = detailPage.comments + 1
            var fallbackTxt = txt
            if (isRep && repAu.length > 0 && fallbackTxt.toLowerCase().indexOf(repAu.toLowerCase()) !== 0) {
                fallbackTxt = repAu + " " + fallbackTxt
            }
            var newCm = r.comment ? r.comment : {
                "author": "Bạn",
                "text": fallbackTxt,
                "time_label": "Vừa xong",
                "is_reply": isRep
            }
            var placedAsReply = isRep && !!newCm.is_reply
            if (placedAsReply) {
                detailPage.insertReplyUnderParent(repNodeId.length > 0 ? repNodeId : repId, repLegacyId.length > 0 ? repLegacyId : repId, repFbId, newCm)
            } else {
                detailPage.mergeComments([newCm], true)
            }
            detailPage.syncBackToFeed()
            detailPage.syncCommentsModel()
            if (detailPage.hostReady) {
                if (r.reply_fallback_toplevel) {
                    detailPage.navPane.showToast("Đã gửi kèm tên (Facebook đặt ở luồng bình luận chính).")
                } else {
                    detailPage.navPane.showToast(placedAsReply && repAu.length > 0 ? ("Đã trả lời " + repAu + ".") : "Đã gửi bình luận!")
                }
            }
        }
        x.open("POST", detailPage.base + "/api/comment", true)
        var tok = detailPage.authToken()
        if (tok && tok.length > 0) x.setRequestHeader("X-M10", tok)
        x.setRequestHeader("Content-Type", "application/json")
        x.send(JSON.stringify({
            "post_id": detailPage.postId,
            "permalink": detailPage.permalink,
            "feedback_id": detailPage.feedbackId,
            "text": txt,
            "reply_to_comment_id": repId,
            "reply_to_node_id": repNodeId,
            "reply_to_legacy_id": repLegacyId,
            "reply_to_feedback_id": repFbId,
            "reply_to_author": repAu,
            "reply_to_author_id": repAuId
        }))
    }

    attachedObjects: [
        ArrayDataModel {
            id: detailModel
        },
        QQ.Timer {
            id: cmAvatarTimer
            interval: 450
            repeat: false
            onTriggered: detailPage.pollCommentAvatars()
        },
        QQ.Timer {
            id: videoHydrateTimer
            interval: 22000
            repeat: false
            onTriggered: detailPage.onVideoHydrateTimeout()
        },
        QQ.Timer {
            id: notifMediaTimer
            interval: 180
            repeat: false
            onTriggered: detailPage.pollNotifMedia()
        }
    ]

    Container {
        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        layout: StackLayout {
            orientation: LayoutOrientation.TopToBottom
        }

        // White top bar
        Container {
            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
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
                    imageSource: "asset:///icons/btn_back.png"
                    preferredWidth: ui.du(5.4)
                    preferredHeight: ui.du(5.4)
                    scalingMethod: ScalingMethod.AspectFit
                    horizontalAlignment: HorizontalAlignment.Center
                    verticalAlignment: VerticalAlignment.Center
                }
                gestureHandlers: TapHandler {
                    onTapped: {
                        detailPage.stopTimers()
                        if (detailPage.hostReady) detailPage.navPane.pop()
                    }
                }
            }
            Label {
                text: (detailPage.authorName && detailPage.authorName.length > 0 && detailPage.authorName !== "Facebook") ? ("Bài viết của " + detailPage.authorName) : "Bài viết"
                verticalAlignment: VerticalAlignment.Center
                horizontalAlignment: HorizontalAlignment.Center
                textStyle.textAlign: TextAlign.Center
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
                leftPadding: ui.du(1.8)
                rightPadding: ui.du(1.8)
                topPadding: ui.du(0.9)
                bottomPadding: ui.du(0.9)
                Label {
                    text: (detailPage.hydrating || detailPage.commentsLoading) ? "..." : "Tải lại"
                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
                gestureHandlers: TapHandler {
                    onTapped: detailPage.hydrateAndLoadComments(true)
                }
            }
        }
        Container {
            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
            preferredHeight: 1
            horizontalAlignment: HorizontalAlignment.Fill
        }

        // Single virtualized ListView (header + comments + infinite loader)
        ListView {
            id: detailList
            scrollRole: ScrollRole.Main
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            horizontalAlignment: HorizontalAlignment.Fill
            dataModel: detailModel

            function itemType(data, indexPath) {
                return data ? data.t : ""
            }
            function doQuickLike() {
                var target = detailPage.viewerReaction > 0 ? detailPage.viewerReaction : 1
                detailPage.sendReaction(target)
            }
            function doToggleRxTray() {
                detailPage.showRxTray = !detailPage.showRxTray
                detailPage.updateHeaderOnly()
            }
            function doPickRx(k) {
                detailPage.sendReaction(k)
            }
            function doFocusComment() {
                commentInput.requestFocus()
            }
            function doOpenPhoto(idx) {
                if (detailPage.hostReady) detailPage.navPane.openPhotoViewerEx(detailPage.imagesJson, detailPage.imagesLocalJson, idx, !!(detailPage.hasVideo || detailPage.hasPlayable), detailPage.videoSlot)
            }
            function doPlayVideo(qual) {
                if (detailPage.hasPlayable && detailPage.videoKey.length > 0) {
                    if (detailPage.hostReady) detailPage.navPane.playVideo(detailPage.videoKey, qual)
                } else if (detailPage.hasVideo) {
                    detailPage.hydrateVideoStreams(qual ? qual : "sd")
                }
            }
            function doToggleShare() {
                detailPage.showShareBox = !detailPage.showShareBox
                detailPage.updateHeaderOnly()
            }
            function doOpenPermalink() {
                if (detailPage.permalink.length === 0) return
                try { Qt.openUrlExternally(detailPage.permalink) } catch (e) {}
            }
            function doReloadComments() {
                detailPage.hydrateAndLoadComments(true)
            }
            function doOpenGroup() {
                if (!detailPage.hostReady || !detailPage.hasGroupHeader || !detailPage.groupUrl || detailPage.groupUrl.length === 0) return
                detailPage.stopTimers()
                detailPage.navPane.openGroupFromPost({
                    "postId": detailPage.postId,
                    "permalink": detailPage.permalink,
                    "authorId": detailPage.authorId,
                    "authorUrl": detailPage.authorUrl,
                    "authorAvatarUrl": detailPage.authorAvatarUrl,
                    "authorName": detailPage.authorName,
                    "authorLine": detailPage.authorLine,
                    "groupName": detailPage.groupName,
                    "groupUrl": detailPage.groupUrl,
                    "hasGroupHeader": detailPage.hasGroupHeader,
                    "headerTitle": detailPage.headerTitle,
                    "headerSub": detailPage.headerSub,
                    "metaLine": detailPage.metaLine,
                    "hasMeta": detailPage.metaLine.length > 0,
                    "initial": detailPage.initial,
                    "avatarFallback": detailPage.avatarFallback,
                    "hasAvatar": detailPage.hasAvatar,
                    "avatarUri": detailPage.avatarUri,
                    "text": detailPage.fullText,
                    "fullText": detailPage.fullText,
                    "videoTitle": detailPage.videoTitle,
                    "hasVideo": detailPage.hasVideo,
                    "hasPlayable": detailPage.hasPlayable,
                    "hasHD": detailPage.hasHD,
                    "videoKey": detailPage.videoKey,
                    "videoSlot": detailPage.videoSlot,
                    "videoPermalink": detailPage.videoPermalink,
                    "hasImage": detailPage.hasImage,
                    "imageUri": detailPage.imageUri,
                    "hasImage2": detailPage.hasImage2,
                    "image2Uri": detailPage.image2Uri,
                    "hasExtraPhotos": detailPage.hasExtraPhotos,
                    "extraPhotosText": detailPage.extraPhotosText,
                    "imagesJson": detailPage.imagesJson,
                    "imagesLocalJson": detailPage.imagesLocalJson,
                    "feedbackId": detailPage.feedbackId,
                    "viewerLiked": detailPage.liked,
                    "viewerReaction": detailPage.viewerReaction,
                    "reactions": detailPage.reactions,
                    "comments": detailPage.comments,
                    "shares": detailPage.shares,
                    "previewCommentsJson": detailPage.commentsArrJson
                })
            }
            function doJumpProbe() {
                if (detailPage.hostReady) detailPage.navPane.jumpToProbe()
            }
            function doLikeComment(row) {
                detailPage.toggleCommentLike(row)
            }
            function doReplyComment(row) {
                detailPage.startReply(row)
            }
            function doOpenAuthor() {
                if (!detailPage.hostReady) return
                detailPage.stopTimers()
                detailPage.navPane.openAuthorProfile({
                    "authorId": detailPage.authorId,
                    "authorUrl": detailPage.authorUrl,
                    "authorAvatarUrl": detailPage.authorAvatarUrl,
                    "authorName": detailPage.authorName,
                    "hasAvatar": detailPage.hasAvatar,
                    "avatarUri": detailPage.avatarUri,
                    "avatarFallback": detailPage.avatarFallback,
                    "initial": detailPage.initial
                })
            }
            function doOpenCommentPhoto(row) {
                if (!detailPage.hostReady || !row) return
                var u = row.imageUrl ? ("" + row.imageUrl) : ""
                var lp = row.imageLocal ? ("" + row.imageLocal) : ""
                if (u.length === 0 && lp.length === 0) return
                detailPage.navPane.openPhotoViewer(JSON.stringify(u.length > 0 ? [u] : []), JSON.stringify(lp.length > 0 ? [lp] : []), 0)
            }
            function doOpenCommentAuthor(row) {
                if (!detailPage.hostReady || !row) return
                var cid = row.authorId ? ("" + row.authorId) : ""
                var curl = row.authorUrl ? ("" + row.authorUrl) : ""
                if (cid.length === 0 && curl.length === 0) return
                detailPage.stopTimers()
                detailPage.navPane.openAuthorProfile({
                    "authorId": cid,
                    "authorUrl": curl,
                    "authorAvatarUrl": row.avatarUrl ? ("" + row.avatarUrl) : "",
                    "authorName": row.author ? ("" + row.author) : "Facebook",
                    "hasAvatar": !!row.hasAvatar,
                    "avatarUri": row.avatarUri ? ("" + row.avatarUri) : "",
                    "avatarFallback": row.avatarFallback ? ("" + row.avatarFallback) : "asset:///icons/av_0.png",
                    "initial": row.initial ? ("" + row.initial) : "F"
                })
            }
            function doLoadMoreComments() {
                if (detailPage.commentsHasMore && detailPage.commentsCursor.length > 0) {
                    detailPage.fetchComments(true, false, false)
                } else {
                    detailPage.fetchComments(true, false, true)
                }
            }

            attachedObjects: [
                ListScrollStateHandler {
                    onAtEndChanged: {
                        if (atEnd) detailPage.maybeAutoLoadComments()
                    }
                }
            ]

            listItemComponents: [
                ListItemComponent {
                    type: "header"
                    Container {
                        id: hdrRoot
                        minWidth: 1440
                        preferredWidth: 1440
                        maxWidth: 1440
                        horizontalAlignment: HorizontalAlignment.Fill
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        topPadding: ui.du(2.0)

                        // Author header
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(2.4)
                            rightPadding: ui.du(2.4)
                            layout: StackLayout {
                                orientation: LayoutOrientation.LeftToRight
                            }
                            Container {
                                preferredWidth: ui.du(7.6)
                                preferredHeight: ui.du(7.6)
                                layout: DockLayout {}
                                ImageView {
                                    visible: ListItemData ? !!ListItemData.hasAvatar : false
                                    imageSource: (ListItemData && ListItemData.hasAvatar) ? ListItemData.avatarUri : ""
                                    preferredWidth: ui.du(7.6)
                                    preferredHeight: ui.du(7.6)
                                    scalingMethod: ScalingMethod.AspectFit
                                }
                                ImageView {
                                    visible: ListItemData ? !ListItemData.hasAvatar : true
                                    imageSource: (ListItemData && ListItemData.avatarFallback) ? ListItemData.avatarFallback : "asset:///icons/av_0.png"
                                    preferredWidth: ui.du(7.6)
                                    preferredHeight: ui.du(7.6)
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
                                gestureHandlers: TapHandler {
                                    onTapped: hdrRoot.ListItem.view.doOpenAuthor()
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
                                    text: ListItemData ? (ListItemData.headerTitle ? ListItemData.headerTitle : ListItemData.authorLine) : ""
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    gestureHandlers: TapHandler {
                                        onTapped: {
                                            if (ListItemData && ListItemData.hasGroupHeader && ListItemData.groupUrl && ListItemData.groupUrl.length > 0) {
                                                hdrRoot.ListItem.view.doOpenGroup()
                                            } else {
                                                hdrRoot.ListItem.view.doOpenAuthor()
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
                                        onTapped: hdrRoot.ListItem.view.doOpenAuthor()
                                    }
                                }
                            }
                        }

                        // Full body text
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(2.4)
                            rightPadding: ui.du(2.4)
                            topPadding: ui.du(1.5)
                            Label {
                                multiline: true
                                horizontalAlignment: HorizontalAlignment.Fill
                                text: ListItemData ? ListItemData.fullText : ""
                                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.base: SystemDefaults.TextStyles.BodyText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }

                        // Single photo (tap opens PhotoViewerPage)
                        Container {
                            visible: ListItemData ? (!!ListItemData.hasImage && !ListItemData.hasImage2) : false
                            topMargin: ui.du(1.6)
                            background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
                            horizontalAlignment: HorizontalAlignment.Fill
                            layout: DockLayout {}
                            ImageView {
                                imageSource: (ListItemData && ListItemData.hasImage) ? ListItemData.imageUri : ""
                                preferredWidth: 1440
                                maxWidth: 1440
                                maxHeight: ui.du(66)
                                scalingMethod: ScalingMethod.AspectFit
                                horizontalAlignment: HorizontalAlignment.Center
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
                                        hdrRoot.ListItem.view.doPlayVideo("sd")
                                    } else {
                                        hdrRoot.ListItem.view.doOpenPhoto(0)
                                    }
                                }
                            }
                        }

                        // Two-column multi-photo preview grid
                        Container {
                            visible: ListItemData ? (!!ListItemData.hasImage && !!ListItemData.hasImage2) : false
                            topMargin: ui.du(1.6)
                            preferredWidth: 1440
                            preferredHeight: ui.du(40)
                            layout: StackLayout {
                                orientation: LayoutOrientation.LeftToRight
                            }
                            Container {
                                preferredWidth: 717
                                preferredHeight: ui.du(40)
                                rightMargin: 6
                                background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
                                layout: DockLayout {}
                                ImageView {
                                    imageSource: (ListItemData && ListItemData.hasImage) ? ListItemData.imageUri : ""
                                    preferredWidth: 717
                                    preferredHeight: ui.du(40)
                                    scalingMethod: ScalingMethod.AspectFill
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
                                            hdrRoot.ListItem.view.doPlayVideo("sd")
                                        } else {
                                            hdrRoot.ListItem.view.doOpenPhoto(0)
                                        }
                                    }
                                }
                            }
                            Container {
                                preferredWidth: 717
                                preferredHeight: ui.du(40)
                                background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F2F3F5"))
                                layout: DockLayout {}
                                ImageView {
                                    imageSource: (ListItemData && ListItemData.hasImage2) ? ListItemData.image2Uri : ""
                                    preferredWidth: 717
                                    preferredHeight: ui.du(40)
                                    scalingMethod: ScalingMethod.AspectFill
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
                                            hdrRoot.ListItem.view.doPlayVideo("sd")
                                        } else {
                                            hdrRoot.ListItem.view.doOpenPhoto(1)
                                        }
                                    }
                                }
                            }
                        }

                        // Video playback buttons (SD + optional HD)
                        Container {
                            visible: ListItemData ? !!ListItemData.hasPlayable : false
                            topMargin: ui.du(1.5)
                            leftPadding: ui.du(2.4)
                            rightPadding: ui.du(2.4)
                            horizontalAlignment: HorizontalAlignment.Fill
                            layout: StackLayout {
                                orientation: LayoutOrientation.LeftToRight
                            }
                            Container {
                                layoutProperties: StackLayoutProperties {
                                    spaceQuota: 1
                                }
                                background: Color.create("#0866FF")
                                topPadding: ui.du(1.5)
                                bottomPadding: ui.du(1.5)
                                layout: DockLayout {}
                                Label {
                                    text: (ListItemData && ListItemData.hasHD) ? "▶ Phát SD (nhanh)" : "▶ Phát video"
                                    horizontalAlignment: HorizontalAlignment.Center
                                    verticalAlignment: VerticalAlignment.Center
                                    textStyle.color: Color.White
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: hdrRoot.ListItem.view.doPlayVideo("sd")
                                }
                            }
                            Container {
                                visible: ListItemData ? !!ListItemData.hasHD : false
                                leftMargin: ui.du(1.2)
                                layoutProperties: StackLayoutProperties {
                                    spaceQuota: 1
                                }
                                background: Color.create("#1877F2")
                                topPadding: ui.du(1.5)
                                bottomPadding: ui.du(1.5)
                                layout: DockLayout {}
                                Label {
                                    text: "▶ Phát HD (nét)"
                                    horizontalAlignment: HorizontalAlignment.Center
                                    verticalAlignment: VerticalAlignment.Center
                                    textStyle.color: Color.White
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: hdrRoot.ListItem.view.doPlayVideo("hd")
                                }
                            }
                        }

                        // Resolve video link strip when mixed post contains video without inline progressive URL
                        Container {
                            visible: ListItemData ? (!!ListItemData.hasVideo && !ListItemData.hasPlayable) : false
                            topMargin: ui.du(1.5)
                            leftMargin: ui.du(2.4)
                            rightMargin: ui.du(2.4)
                            background: (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF"))
                            horizontalAlignment: HorizontalAlignment.Fill
                            topPadding: ui.du(1.4)
                            bottomPadding: ui.du(1.4)
                            layout: DockLayout {}
                            Label {
                                text: (ListItemData && ListItemData.videoHydrating) ? "Đang tìm link phát video trong bài..." : ((ListItemData && ListItemData.videoHydrateDone) ? "▶ Chưa thấy MP4 — chạm thử lại hoặc Mở trình duyệt" : "▶ Tải link phát video trong bài")
                                horizontalAlignment: HorizontalAlignment.Center
                                verticalAlignment: VerticalAlignment.Center
                                textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            gestureHandlers: TapHandler {
                                onTapped: hdrRoot.ListItem.view.doPlayVideo("sd")
                            }
                        }

                        // Stats row
                        Container {
                            visible: ListItemData ? !!ListItemData.hasStats : false
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(2.4)
                            rightPadding: ui.du(2.4)
                            topPadding: ui.du(2.0)
                            bottomPadding: ui.du(1.8)
                            minHeight: ui.du(7.0)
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
                        }

                        Container {
                            topMargin: ui.du(1.3)
                            leftMargin: ui.du(2.4)
                            rightMargin: ui.du(2.4)
                            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                            preferredHeight: 1
                            horizontalAlignment: HorizontalAlignment.Fill
                        }

                        // 3-button action bar (Thich / Binh luan / Cam xuc)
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
                                        onTapped: hdrRoot.ListItem.view.doQuickLike()
                                    },
                                    LongPressHandler {
                                        onLongPressed: hdrRoot.ListItem.view.doToggleRxTray()
                                    }
                                ]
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
                                    onTapped: hdrRoot.ListItem.view.doFocusComment()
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
                                        textStyle.color: (ListItemData && ListItemData.showRxTray) ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                        textStyle.fontWeight: FontWeight.Bold
                                        textStyle.base: SystemDefaults.TextStyles.BodyText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: hdrRoot.ListItem.view.doToggleRxTray()
                                }
                            }
                        }

                        // Collapsible inline 7-reaction picker row
                        Container {
                            visible: ListItemData ? !!ListItemData.showRxTray : false
                            background: (m10.dark ? Color.create("#2C2D2E") : Color.create("#F7F8FA"))
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(1.2)
                            rightPadding: ui.du(1.2)
                            topPadding: ui.du(0.8)
                            bottomPadding: ui.du(0.8)
                            layout: StackLayout {
                                orientation: LayoutOrientation.LeftToRight
                            }
                                Container {
                                    layoutProperties: StackLayoutProperties {
                                        spaceQuota: 1
                                    }
                                    topPadding: ui.du(0.9)
                                    bottomPadding: ui.du(0.8)
                                    background: (ListItemData && ListItemData.viewerReaction === 1) ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.TopToBottom
                                    }
                                    ImageView {
                                        imageSource: "asset:///icons/rx_1.png"
                                        preferredWidth: ui.du(7.4)
                                        preferredHeight: ui.du(7.4)
                                        scalingMethod: ScalingMethod.AspectFit
                                        horizontalAlignment: HorizontalAlignment.Center
                                    }
                                    Label {
                                        topMargin: ui.du(0.4)
                                        text: "Thích"
                                        horizontalAlignment: HorizontalAlignment.Center
                                        textStyle.color: (ListItemData && ListItemData.viewerReaction === 1) ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                        multiline: true
                                        textStyle.textAlign: TextAlign.Center
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                    gestureHandlers: TapHandler {
                                        onTapped: hdrRoot.ListItem.view.doPickRx(1)
                                    }
                                }
                                Container {
                                    layoutProperties: StackLayoutProperties {
                                        spaceQuota: 1
                                    }
                                    topPadding: ui.du(0.9)
                                    bottomPadding: ui.du(0.8)
                                    background: (ListItemData && ListItemData.viewerReaction === 2) ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.TopToBottom
                                    }
                                    ImageView {
                                        imageSource: "asset:///icons/rx_2.png"
                                        preferredWidth: ui.du(7.4)
                                        preferredHeight: ui.du(7.4)
                                        scalingMethod: ScalingMethod.AspectFit
                                        horizontalAlignment: HorizontalAlignment.Center
                                    }
                                    Label {
                                        topMargin: ui.du(0.4)
                                        text: "Yêu"
                                        horizontalAlignment: HorizontalAlignment.Center
                                        textStyle.color: (ListItemData && ListItemData.viewerReaction === 2) ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                        multiline: true
                                        textStyle.textAlign: TextAlign.Center
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                    gestureHandlers: TapHandler {
                                        onTapped: hdrRoot.ListItem.view.doPickRx(2)
                                    }
                                }
                                Container {
                                    layoutProperties: StackLayoutProperties {
                                        spaceQuota: 1
                                    }
                                    topPadding: ui.du(0.9)
                                    bottomPadding: ui.du(0.8)
                                    background: (ListItemData && ListItemData.viewerReaction === 16) ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.TopToBottom
                                    }
                                    ImageView {
                                        imageSource: "asset:///icons/rx_16.png"
                                        preferredWidth: ui.du(7.4)
                                        preferredHeight: ui.du(7.4)
                                        scalingMethod: ScalingMethod.AspectFit
                                        horizontalAlignment: HorizontalAlignment.Center
                                    }
                                    Label {
                                        topMargin: ui.du(0.4)
                                        text: "Thương"
                                        horizontalAlignment: HorizontalAlignment.Center
                                        textStyle.color: (ListItemData && ListItemData.viewerReaction === 16) ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                        multiline: true
                                        textStyle.textAlign: TextAlign.Center
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                    gestureHandlers: TapHandler {
                                        onTapped: hdrRoot.ListItem.view.doPickRx(16)
                                    }
                                }
                                Container {
                                    layoutProperties: StackLayoutProperties {
                                        spaceQuota: 1
                                    }
                                    topPadding: ui.du(0.9)
                                    bottomPadding: ui.du(0.8)
                                    background: (ListItemData && ListItemData.viewerReaction === 4) ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.TopToBottom
                                    }
                                    ImageView {
                                        imageSource: "asset:///icons/rx_4.png"
                                        preferredWidth: ui.du(7.4)
                                        preferredHeight: ui.du(7.4)
                                        scalingMethod: ScalingMethod.AspectFit
                                        horizontalAlignment: HorizontalAlignment.Center
                                    }
                                    Label {
                                        topMargin: ui.du(0.4)
                                        text: "Haha"
                                        horizontalAlignment: HorizontalAlignment.Center
                                        textStyle.color: (ListItemData && ListItemData.viewerReaction === 4) ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                        multiline: true
                                        textStyle.textAlign: TextAlign.Center
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                    gestureHandlers: TapHandler {
                                        onTapped: hdrRoot.ListItem.view.doPickRx(4)
                                    }
                                }
                                Container {
                                    layoutProperties: StackLayoutProperties {
                                        spaceQuota: 1
                                    }
                                    topPadding: ui.du(0.9)
                                    bottomPadding: ui.du(0.8)
                                    background: (ListItemData && ListItemData.viewerReaction === 3) ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.TopToBottom
                                    }
                                    ImageView {
                                        imageSource: "asset:///icons/rx_3.png"
                                        preferredWidth: ui.du(7.4)
                                        preferredHeight: ui.du(7.4)
                                        scalingMethod: ScalingMethod.AspectFit
                                        horizontalAlignment: HorizontalAlignment.Center
                                    }
                                    Label {
                                        topMargin: ui.du(0.4)
                                        text: "Wow"
                                        horizontalAlignment: HorizontalAlignment.Center
                                        textStyle.color: (ListItemData && ListItemData.viewerReaction === 3) ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                        multiline: true
                                        textStyle.textAlign: TextAlign.Center
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                    gestureHandlers: TapHandler {
                                        onTapped: hdrRoot.ListItem.view.doPickRx(3)
                                    }
                                }
                                Container {
                                    layoutProperties: StackLayoutProperties {
                                        spaceQuota: 1
                                    }
                                    topPadding: ui.du(0.9)
                                    bottomPadding: ui.du(0.8)
                                    background: (ListItemData && ListItemData.viewerReaction === 7) ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.TopToBottom
                                    }
                                    ImageView {
                                        imageSource: "asset:///icons/rx_7.png"
                                        preferredWidth: ui.du(7.4)
                                        preferredHeight: ui.du(7.4)
                                        scalingMethod: ScalingMethod.AspectFit
                                        horizontalAlignment: HorizontalAlignment.Center
                                    }
                                    Label {
                                        topMargin: ui.du(0.4)
                                        text: "Buồn"
                                        horizontalAlignment: HorizontalAlignment.Center
                                        textStyle.color: (ListItemData && ListItemData.viewerReaction === 7) ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                        multiline: true
                                        textStyle.textAlign: TextAlign.Center
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                    gestureHandlers: TapHandler {
                                        onTapped: hdrRoot.ListItem.view.doPickRx(7)
                                    }
                                }
                                Container {
                                    layoutProperties: StackLayoutProperties {
                                        spaceQuota: 1
                                    }
                                    topPadding: ui.du(0.9)
                                    bottomPadding: ui.du(0.8)
                                    background: (ListItemData && ListItemData.viewerReaction === 8) ? (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF")) : Color.Transparent
                                    layout: StackLayout {
                                        orientation: LayoutOrientation.TopToBottom
                                    }
                                    ImageView {
                                        imageSource: "asset:///icons/rx_8.png"
                                        preferredWidth: ui.du(7.4)
                                        preferredHeight: ui.du(7.4)
                                        scalingMethod: ScalingMethod.AspectFit
                                        horizontalAlignment: HorizontalAlignment.Center
                                    }
                                    Label {
                                        topMargin: ui.du(0.4)
                                        text: "Phẫn nộ"
                                        horizontalAlignment: HorizontalAlignment.Center
                                        textStyle.color: (ListItemData && ListItemData.viewerReaction === 8) ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                        multiline: true
                                        textStyle.textAlign: TextAlign.Center
                                        textStyle.base: SystemDefaults.TextStyles.SmallText
                                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    }
                                    gestureHandlers: TapHandler {
                                        onTapped: hdrRoot.ListItem.view.doPickRx(8)
                                    }
                                }
                        }

                        // Share / open original link strip
                        Container {
                            visible: ListItemData ? !!ListItemData.hasPermalink : false
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(2.4)
                            rightPadding: ui.du(2.4)
                            topPadding: ui.du(0.9)
                            bottomPadding: ui.du(0.9)
                            background: (m10.dark ? Color.create("#2C2D2E") : Color.create("#F7F8FA"))
                            layout: StackLayout {
                                orientation: LayoutOrientation.LeftToRight
                            }
                            ImageView {
                                imageSource: "asset:///icons/ic_share.png"
                                preferredWidth: ui.du(3.2)
                                preferredHeight: ui.du(3.2)
                                scalingMethod: ScalingMethod.AspectFit
                                verticalAlignment: VerticalAlignment.Center
                            }
                            Label {
                                leftMargin: ui.du(0.9)
                                text: (ListItemData && ListItemData.showShareBox) ? "Ẩn liên kết bài gốc" : "Chia sẻ / xem liên kết bài gốc"
                                verticalAlignment: VerticalAlignment.Center
                                layoutProperties: StackLayoutProperties {
                                    spaceQuota: 1
                                }
                                textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                            Label {
                                text: "Mở trình duyệt ›"
                                verticalAlignment: VerticalAlignment.Center
                                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                gestureHandlers: TapHandler {
                                    onTapped: hdrRoot.ListItem.view.doOpenPermalink()
                                }
                            }
                            gestureHandlers: TapHandler {
                                onTapped: hdrRoot.ListItem.view.doToggleShare()
                            }
                        }

                        Container {
                            visible: ListItemData ? !!ListItemData.showShareBox : false
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(2.4)
                            rightPadding: ui.du(2.4)
                            bottomPadding: ui.du(1.1)
                            background: (m10.dark ? Color.create("#2C2D2E") : Color.create("#F7F8FA"))
                            TextField {
                                text: ListItemData ? ListItemData.permalink : ""
                                input.flags: TextInputFlag.SpellCheckOff
                            }
                        }

                        // Action error banner + optional probe trigger
                        Container {
                            visible: ListItemData ? !!ListItemData.hasError : false
                            topMargin: ui.du(1.0)
                            leftMargin: ui.du(2.4)
                            rightMargin: ui.du(2.4)
                            background: (m10.dark ? Color.create("#442628") : Color.create("#FCECEC"))
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(2.0)
                            rightPadding: ui.du(2.0)
                            topPadding: ui.du(1.1)
                            bottomPadding: ui.du(1.1)
                            Label {
                                multiline: true
                                horizontalAlignment: HorizontalAlignment.Fill
                                text: ListItemData ? ListItemData.actionError : ""
                                textStyle.color: (m10.dark ? Color.create("#FF6B6B") : Color.create("#C92A2A"))
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                        Container {
                            visible: ListItemData ? !!ListItemData.needsProbe : false
                            topMargin: ui.du(0.9)
                            leftPadding: ui.du(2.4)
                            rightPadding: ui.du(2.4)
                            horizontalAlignment: HorizontalAlignment.Fill
                            Button {
                                text: "Chạy khảo sát chi tiết ngay"
                                horizontalAlignment: HorizontalAlignment.Fill
                                onClicked: hdrRoot.ListItem.view.doJumpProbe()
                            }
                        }

                        Container {
                            topMargin: ui.du(1.4)
                            background: (m10.dark ? Color.create("#18191A") : Color.create("#DCE0E5"))
                            preferredHeight: ui.du(0.9)
                            horizontalAlignment: HorizontalAlignment.Fill
                        }

                        // Comments section title
                        Container {
                            horizontalAlignment: HorizontalAlignment.Fill
                            leftPadding: ui.du(2.4)
                            rightPadding: ui.du(2.4)
                            topPadding: ui.du(1.6)
                            bottomPadding: ui.du(1.1)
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
                                    text: ListItemData ? ListItemData.cmHeader : "Bình luận"
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Label {
                                    topMargin: ui.du(0.2)
                                    text: "Phù hợp nhất"
                                    textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                            }
                            Label {
                                text: (ListItemData && ListItemData.cmBusy) ? "Đang tải..." : "Làm mới"
                                verticalAlignment: VerticalAlignment.Center
                                textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                gestureHandlers: TapHandler {
                                    onTapped: hdrRoot.ListItem.view.doReloadComments()
                                }
                            }
                        }
                    }
                },

                ListItemComponent {
                    type: "comment"
                    Container {
                        id: cmRoot
                        minWidth: 1440
                        preferredWidth: 1440
                        maxWidth: 1440
                        horizontalAlignment: HorizontalAlignment.Fill
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        leftPadding: (ListItemData && ListItemData.isReply) ? ui.du(9.2) : ui.du(2.2)
                        rightPadding: ui.du(2.2)
                        topPadding: ui.du(0.6)
                        bottomPadding: ui.du(0.9)
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }

                        Container {
                            preferredWidth: (ListItemData && ListItemData.isReply) ? ui.du(5.2) : ui.du(6.2)
                            preferredHeight: (ListItemData && ListItemData.isReply) ? ui.du(5.2) : ui.du(6.2)
                            verticalAlignment: VerticalAlignment.Top
                            layout: DockLayout {}
                            ImageView {
                                visible: ListItemData ? !!ListItemData.hasAvatar : false
                                imageSource: (ListItemData && ListItemData.hasAvatar) ? ListItemData.avatarUri : ""
                                preferredWidth: (ListItemData && ListItemData.isReply) ? ui.du(5.2) : ui.du(6.2)
                                preferredHeight: (ListItemData && ListItemData.isReply) ? ui.du(5.2) : ui.du(6.2)
                                scalingMethod: ScalingMethod.AspectFit
                            }
                            ImageView {
                                visible: ListItemData ? !ListItemData.hasAvatar : true
                                imageSource: (ListItemData && ListItemData.avatarFallback) ? ListItemData.avatarFallback : "asset:///icons/av_0.png"
                                preferredWidth: (ListItemData && ListItemData.isReply) ? ui.du(5.2) : ui.du(6.2)
                                preferredHeight: (ListItemData && ListItemData.isReply) ? ui.du(5.2) : ui.du(6.2)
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
                            gestureHandlers: TapHandler {
                                onTapped: cmRoot.ListItem.view.doOpenCommentAuthor(ListItemData)
                            }
                        }

                        Container {
                            leftMargin: ui.du(1.3)
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1
                            }
                            layout: StackLayout {
                                orientation: LayoutOrientation.TopToBottom
                            }

                            Container {
                                background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                                horizontalAlignment: HorizontalAlignment.Fill
                                leftPadding: ui.du(1.8)
                                rightPadding: ui.du(1.8)
                                topPadding: ui.du(1.1)
                                bottomPadding: ui.du(1.2)
                                Label {
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: ListItemData ? ListItemData.author : ""
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    gestureHandlers: TapHandler {
                                        onTapped: cmRoot.ListItem.view.doOpenCommentAuthor(ListItemData)
                                    }
                                }
                                Label {
                                    visible: ListItemData ? !!ListItemData.hasText : false
                                    topMargin: ui.du(0.3)
                                    multiline: true
                                    horizontalAlignment: HorizontalAlignment.Fill
                                    text: ListItemData ? ListItemData.text : ""
                                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                                    textStyle.base: SystemDefaults.TextStyles.BodyText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                            }

                            Container {
                                visible: ListItemData ? !!ListItemData.hasImage : false
                                topMargin: ui.du(0.8)
                                background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                                preferredWidth: ui.du(28)
                                preferredHeight: ui.du(22)
                                layout: DockLayout {}
                                ImageView {
                                    imageSource: (ListItemData && ListItemData.hasImage) ? ListItemData.imageUri : ""
                                    preferredWidth: ui.du(28)
                                    preferredHeight: ui.du(22)
                                    scalingMethod: ScalingMethod.AspectFit
                                    horizontalAlignment: HorizontalAlignment.Center
                                    verticalAlignment: VerticalAlignment.Center
                                }
                                gestureHandlers: TapHandler {
                                    onTapped: cmRoot.ListItem.view.doOpenCommentPhoto(ListItemData)
                                }
                            }
                            Label {
                                visible: ListItemData ? (!ListItemData.hasImage && !!ListItemData.hasImageUrl) : false
                                topMargin: ui.du(0.6)
                                leftMargin: ui.du(1.0)
                                text: "Đang tải ảnh bình luận..."
                                textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }

                            Container {
                                topMargin: ui.du(0.5)
                                topPadding: ui.du(1.0)
                                bottomPadding: ui.du(1.0)
                                leftPadding: ui.du(1.4)
                                layout: StackLayout {
                                    orientation: LayoutOrientation.LeftToRight
                                }
                                Label {
                                    visible: ListItemData ? !!ListItemData.hasTime : false
                                    rightMargin: ui.du(2.8)
                                    text: ListItemData ? ListItemData.timeLabel : ""
                                    textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                                Label {
                                    visible: ListItemData ? !!ListItemData.canLike : false
                                    rightMargin: ui.du(3.2)
                                    text: ListItemData ? ListItemData.likeText : "Thích"
                                    textStyle.color: (ListItemData && ListItemData.viewerLiked) ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    gestureHandlers: TapHandler {
                                        onTapped: cmRoot.ListItem.view.doLikeComment(ListItemData)
                                    }
                                }
                                Label {
                                    text: "Trả lời"
                                    textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                    gestureHandlers: TapHandler {
                                        onTapped: cmRoot.ListItem.view.doReplyComment(ListItemData)
                                    }
                                }
                            }
                        }
                    }
                },

                ListItemComponent {
                    type: "more_comments"
                    Container {
                        id: moreCmRoot
                        minWidth: 1440
                        preferredWidth: 1440
                        maxWidth: 1440
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(3.0)
                        rightPadding: ui.du(3.0)
                        topPadding: ui.du(1.4)
                        bottomPadding: ui.du(2.2)
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        layout: DockLayout {}
                        Container {
                            minWidth: 1320
                            preferredWidth: 1360
                            background: (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                            topPadding: ui.du(2.2)
                            bottomPadding: ui.du(2.2)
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
                                    preferredWidth: ui.du(4.0)
                                    preferredHeight: ui.du(4.0)
                                    rightMargin: ui.du(1.1)
                                    verticalAlignment: VerticalAlignment.Center
                                }
                                Label {
                                    text: (ListItemData && ListItemData.label) ? ListItemData.label : "Tải thêm bình luận"
                                    verticalAlignment: VerticalAlignment.Center
                                    textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                                    textStyle.fontWeight: FontWeight.Bold
                                    textStyle.base: SystemDefaults.TextStyles.SmallText
                                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                                }
                            }
                            gestureHandlers: TapHandler {
                                onTapped: moreCmRoot.ListItem.view.doLoadMoreComments()
                            }
                        }
                    }
                },

                ListItemComponent {
                    type: "empty_comments"
                    Container {
                        id: emptyCmRoot
                        minWidth: 1440
                        preferredWidth: 1440
                        maxWidth: 1440
                        horizontalAlignment: HorizontalAlignment.Fill
                        leftPadding: ui.du(3.2)
                        rightPadding: ui.du(3.2)
                        topPadding: ui.du(2.4)
                        bottomPadding: ui.du(3.6)
                        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                        layout: StackLayout {
                            orientation: LayoutOrientation.TopToBottom
                        }
                        ActivityIndicator {
                            visible: ListItemData ? !!ListItemData.loading : false
                            running: ListItemData ? !!ListItemData.loading : false
                            preferredWidth: ui.du(5.6)
                            preferredHeight: ui.du(5.6)
                            bottomMargin: ui.du(1.2)
                            horizontalAlignment: HorizontalAlignment.Center
                        }
                        Label {
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.textAlign: TextAlign.Center
                            text: (ListItemData && ListItemData.label) ? ListItemData.label : "Chưa có bình luận hiển thị."
                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        gestureHandlers: TapHandler {
                            onTapped: emptyCmRoot.ListItem.view.doReloadComments()
                        }
                    }
                }
            ]
        }

        // Pinned reply-target notice strip
        Container {
            visible: detailPage.replyToAuthor.length > 0
            background: (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF"))
            horizontalAlignment: HorizontalAlignment.Fill
            leftPadding: ui.du(2.4)
            rightPadding: ui.du(2.4)
            topPadding: ui.du(0.8)
            bottomPadding: ui.du(0.8)
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            Label {
                text: "Đang trả lời " + detailPage.replyToAuthor
                verticalAlignment: VerticalAlignment.Center
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                textStyle.fontWeight: FontWeight.Bold
                textStyle.base: SystemDefaults.TextStyles.SmallText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
            }
            Label {
                text: "Huỷ"
                verticalAlignment: VerticalAlignment.Center
                textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                textStyle.fontWeight: FontWeight.Bold
                textStyle.base: SystemDefaults.TextStyles.SmallText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                gestureHandlers: TapHandler {
                    onTapped: detailPage.cancelReply()
                }
            }
        }

        Container {
            background: (m10.dark ? Color.create("#3E4042") : Color.create("#DADDE1"))
            preferredHeight: 1
            horizontalAlignment: HorizontalAlignment.Fill
        }

        // Pinned comment input bar
        Container {
            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
            horizontalAlignment: HorizontalAlignment.Fill
            leftPadding: ui.du(1.8)
            rightPadding: ui.du(1.8)
            topPadding: ui.du(1.2)
            bottomPadding: ui.du(1.3)
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            TextField {
                id: commentInput
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                hintText: detailPage.replyToAuthor.length > 0 ? ("Trả lời " + detailPage.replyToAuthor + "...") : "Viết bình luận..."
                enabled: !detailPage.commentBusy
                input.submitKey: SubmitKey.Send
                input.onSubmitted: detailPage.sendComment()
            }
            Container {
                leftMargin: ui.du(1.2)
                verticalAlignment: VerticalAlignment.Center
                background: detailPage.commentBusy ? (m10.dark ? Color.create("#4E4F50") : Color.create("#BCC0C4")) : Color.create("#0866FF")
                leftPadding: ui.du(2.4)
                rightPadding: ui.du(2.4)
                topPadding: ui.du(1.5)
                bottomPadding: ui.du(1.5)
                layout: DockLayout {}
                Label {
                    text: detailPage.commentBusy ? "..." : "Gửi"
                    textStyle.color: Color.White
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
                gestureHandlers: TapHandler {
                    onTapped: detailPage.sendComment()
                }
            }
        }
    }
}
