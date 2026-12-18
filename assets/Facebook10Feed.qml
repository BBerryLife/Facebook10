import bb.cascades 1.4
import bb.system 1.2
import "fb10api.js" as Api

// Trang News Feed: lấy dữ liệu từ lõi fbcore (/api/feed) và hiển thị bằng các thành phần story gốc.
Container {
    id: root
    signal sessionLost()
    signal postRequested(variant post)
    signal authorRequested(variant post)
    signal videoRequested(variant post)
    signal metaReceived(variant meta)

    property bool loading: false
    property bool loadingMore: false
    property bool loaded: false
    property bool hasMore: false
    property bool pulling: false
    property string errorMsg: ""
    property int gen: 0
    property int mediaSeq: 0
    property int mediaPending: 0
    property int pollBudget: 0
    property bool mediaPolling: false
    property int batchSize: 8
    property bool scrolling: false
    property variant queued: []
    // Trang dùng chung cho Bảng tin / Video / Nhóm
    property string endpoint: "feed"      // feed | videos | groups
    property string itemsKey: "items"     // groups trả bài trong "posts"
    property string stream: "feed"        // tên luồng cho /api/media/status
    property string query: ""             // chỉ dùng khi endpoint = search
    property string baseQuery: ""         // chuỗi truy vấn cho endpoint page / profile
    property variant idxMap: ({})         // postId -> vị trí trong danh sách
    property variant rawMap: ({})         // postId -> bài viết gốc (JSON của lõi)

    layout: DockLayout {}
    background: Color.create("#e9eaed")
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill

    // ---------- Tiện ích ----------
    function toUri(p) {
        if (!p) return "";
        p = "" + p;
        if (p.length === 0) return "";
        return (p.indexOf("file://") === 0) ? p : ("file://" + p);
    }
    function two(n) { return (n < 10 ? "0" : "") + n; }
    function fmtUnix(ts) {
        if (!ts || ts <= 0) return "";
        var d = new Date(ts * 1000);
        return two(d.getDate()) + "/" + two(d.getMonth() + 1) + " " + two(d.getHours()) + ":" + two(d.getMinutes());
    }
    function fmtCount(n) {
        if (!n || n <= 0) return "0";
        if (n < 1000) return "" + n;
        if (n < 1000000) return (Math.round(n / 100) / 10) + "K";
        return (Math.round(n / 100000) / 10) + "M";
    }
    function statsLine(r, c, s, rx) {
        var parts = [];
        if (r > 0) parts.push(fmtCount(r) + " likes");
        else if (rx > 0) parts.push("1 like");
        if (c > 0) parts.push(fmtCount(c) + " comments");
        if (s > 0) parts.push(fmtCount(s) + " shares");
        return parts.join("  ·  ");
    }

    // Chuyển một bài viết của lõi thành một dòng dữ liệu cho danh sách
    function normalize(it) {
        var author = (it && it.author && it.author.length > 0) ? it.author : "Facebook";
        var ctx = (it && it.context && it.context.length > 0) ? it.context : "";
        var hasVideo = !!(it && (it.has_video || it.has_playable));
        var timeStr = (it && it.time_label && it.time_label.length > 0) ? it.time_label : fmtUnix(it ? it.time_unix : 0);
        if (hasVideo) timeStr = timeStr.length > 0 ? (timeStr + "  ·  Video") : "Video";

        var text = "";
        if (it && it.text && it.text.length > 0) text = it.text;
        else if (it && it.video_title && it.video_title.length > 0) text = it.video_title;

        var avatar = (it && it.author_avatar_local) ? toUri(it.author_avatar_local) : "";
        if (avatar.length === 0) avatar = "asset:///images/FBPersonSquare@2x.png";

        var imgs = (it && it.images && it.images.length > 0) ? it.images : [];
        var locs = (it && it.images_local && it.images_local.length > 0) ? it.images_local : [];
        var first = (it && it.image_local) ? ("" + it.image_local) : "";
        if (first.length === 0) {
            for (var i = 0; i < locs.length; i++) {
                if (locs[i]) { first = "" + locs[i]; break; }
            }
        }
        var total = imgs.length > locs.length ? imgs.length : locs.length;
        if (total === 0 && (first.length > 0 || (it && it.image_url))) total = 1;
        var hasImage = (first.length > 0) || total > 0 || hasVideo;
        var imageUri = first.length > 0 ? toUri(first) : "asset:///images/albumPlaceholder.png";
        var extra = (total > 1) ? ("+" + (total - 1) + " photos") : "";

        var reacts = (it && it.reactions > 0) ? it.reactions : 0;
        var comms = (it && it.comments > 0) ? it.comments : 0;
        var shares = (it && it.shares > 0) ? it.shares : 0;
        var rx = (it && typeof it.viewer_reaction === "number" && it.viewer_reaction > 0) ? it.viewer_reaction : ((it && it.viewer_liked) ? 1 : 0);

        // Chữ quá dài làm Label dựng chậm: cắt trên bảng tin, chi tiết bài vẫn đủ
        if (text.length > 400) text = text.substr(0, 400) + "… See more";

        var pid = (it && it.id) ? ("" + it.id) : "";
        if (pid.length > 0) rawMap[pid] = it;
        return {
            "postId": pid,
            "authorLine": ctx.length > 0 ? (author + " › " + ctx) : author,
            "timeLabel": timeStr,
            "avatarUri": avatar,
            "text": text,
            "statsLine": statsLine(reacts, comms, shares, rx),
            "viewerLiked": rx > 0,
            "hasImage": hasImage,
            "hasVideo": hasVideo,
            "imageUri": imageUri,
            "extraText": extra
        };
    }

    function indexOfPost(id) {
        var v = idxMap[id];
        return (typeof v === "number") ? v : -1;
    }

    function fillAll(items) {
        feedModel.clear();
        idxMap = ({});
        rawMap = ({});
        var list = items ? items : [];
        var rows = [];
        for (var i = 0; i < list.length; i++) {
            if (!list[i]) continue;
            var row = normalize(list[i]);
            if (row.postId.length > 0) idxMap[row.postId] = rows.length;
            rows.push(row);
        }
        if (rows.length > 0) feedModel.append(rows);
    }

    function appendNew(items) {
        var list = items ? items : [];
        var rows = [];
        var base = feedModel.size();
        for (var i = 0; i < list.length; i++) {
            var it = list[i];
            if (!it) continue;
            var id = it.id ? ("" + it.id) : "";
            if (id.length > 0 && typeof idxMap[id] === "number") continue;
            var row = normalize(it);
            if (id.length > 0) idxMap[id] = base + rows.length;
            rows.push(row);
        }
        if (rows.length > 0) feedModel.append(rows);
        return rows.length;
    }

    // ---------- Nạp dữ liệu ----------
    function reset() {
        gen = gen + 1;
        queued = [];
        feedModel.clear();
        idxMap = ({});
        rawMap = ({});
        loaded = false; loading = false; loadingMore = false; hasMore = false;
        errorMsg = ""; mediaSeq = 0; mediaPending = 0;
    }

    function load(mode) {
        var isMore = (mode === "more");
        if (isMore) {
            if (loading || !hasMore || !loaded) return;
        } else {
            if (loading && !loadingMore) return;
            gen = gen + 1;
            mediaSeq = 0; mediaPending = 0;
        }
        var myGen = gen;
        loading = true; loadingMore = isMore; errorMsg = "";

        var fq = (endpoint === "feed" ? "filter=all&" : "") + "batch=" + batchSize;
        var base = "/api/" + endpoint;
        var path = base + "?fast=1&" + fq + ((!loaded && mode !== "refresh" && endpoint === "feed") ? "&init=1" : "");
        if (isMore) path = base + "?more=1&delta_only=1&" + fq;
        else if (mode === "refresh") path = base + "?refresh=1&fast=1&" + fq;
        if (endpoint === "search") {
            if (isMore) path = "/api/search?more=1";
            else path = "/api/search?q=" + encodeURIComponent(query);
        } else if (endpoint === "page" || endpoint === "profile") {
            var tail = (endpoint === "page") ? "&fast=1&batch=" + batchSize : "&batch=" + batchSize;
            if (isMore) path = "/api/" + endpoint + "?" + baseQuery + "&more=1&delta_only=1&batch=" + batchSize;
            else path = "/api/" + endpoint + "?" + baseQuery + tail + (mode === "refresh" ? "&refresh=1" : "");
        }

        Api.get(fbcore.port, path, function(r, s) {
            if (myGen !== gen) return;
            loading = false; loadingMore = false;
            if (pulling) { pulling = false; list.updateFinished(); }
            if (!isMore) loaded = true;
            if (!r) {
                errorMsg = "No response from the core (HTTP " + s + ").";
                return;
            }
            if (!r.ok) {
                errorMsg = r.error ? r.error : "Could not load News Feed.";
                if (r.error === "Not signed in.") root.sessionLost();
                return;
            }
            hasMore = !!r.has_more;
            if (r.profile) root.metaReceived(r.profile);
            else if (r.group) root.metaReceived(r.group);
            var arr = r[itemsKey] ? r[itemsKey] : r.items;
            if (isMore && r.delta_mode) {
                appendNew(r.delta);
            } else if (isMore) {
                appendNew(arr);
            } else {
                fillAll(arr);
                diagImages();
            }
            mediaPending = (typeof r.media_pending === "number" && r.media_pending > 0) ? r.media_pending : 0;
            // fbcore có thể báo 0 khi ảnh vẫn đang tải nền: vẫn hỏi thăm một lúc (~80 giây)
            pollBudget = 40;
            if (!isMore && feedModel.size() === 0) {
                errorMsg = "Facebook returned no posts. Pull down to retry, or sign out and in again.";
                Api.get(fbcore.port, "/api/status", function(st) {
                    if (st) fbcore.log("[feed] empty; cookies=" + (st.cookie_keys ? st.cookie_keys.join(",") : "?") +
                                       " dtsg=" + (st.caps ? st.caps.has_dtsg : "?") + " docids=" + (st.caps ? st.caps.total_doc_ids : "?"));
                });
            }
        });
    }

    // Chẩn đoán ảnh: file lõi đã tải có đọc và giải mã được không
    function diagImages() {
        var n = Math.min(3, feedModel.size());
        for (var i = 0; i < n; i++) {
            var row = feedModel.value(i);
            var uris = [row.avatarUri, row.imageUri];
            for (var k = 0; k < 2; k++) {
                var u = "" + uris[k];
                if (u.indexOf("file://") !== 0) { fbcore.log("[img] row " + i + (k ? " photo" : " avatar") + " placeholder"); continue; }
                fbcore.log("[img] row " + i + (k ? " photo " : " avatar ") + fbcore.fileInfo(u));
                if (i === 0 && k === 0) tracker.imageSource = u;
            }
        }
    }

    // Ảnh được lõi tải về dần: hỏi trạng thái và cập nhật các bài tương ứng
    function pollMedia() {
        if (!loaded || (mediaPending <= 0 && pollBudget <= 0) || mediaPolling || !root.visible) return;
        if (pollBudget > 0) pollBudget = pollBudget - 1;
        mediaPolling = true;
        var myGen = gen;
        Api.get(fbcore.port, "/api/media/status?stream=" + stream + "&since=" + mediaSeq, function(r, s) {
            mediaPolling = false;
            if (myGen !== gen) return;
            if (!r || !r.ok) {
                mediaPending = 0;
                pollBudget = 0;
                return;
            }
            if (typeof r.seq === "number" && r.seq > mediaSeq) mediaSeq = r.seq;
            mediaPending = (typeof r.pending === "number" && r.pending > 0) ? r.pending : 0;
            if (r.updates && r.updates.length > 0) {
                fbcore.log("[media] " + stream + " updates=" + r.updates.length + " seq=" + mediaSeq + " pending=" + mediaPending);
                pollBudget = 40;
                queued = queued.concat(r.updates);
                flushMedia();
            }
        });
    }

    // Không thay dòng trong lúc đang cuộn (nguyên nhân gây khựng)
    function flushMedia() {
        if (scrolling || queued.length === 0) return;
        var q = queued;
        queued = [];
        patchMedia(q);
    }

    function patchMedia(updates) {
        for (var k = 0; k < updates.length; k++) {
            var u = updates[k];
            if (!u || !u.id) continue;
            var id = "" + u.id;
            var idx = indexOfPost(id);
            var raw = rawMap[id];
            if (idx < 0 || !raw) continue;
            if (u.author_avatar_local) raw.author_avatar_local = u.author_avatar_local;
            if (u.image_local) raw.image_local = u.image_local;
            if (u.images_local && u.images_local.length > 0) {
                var old = raw.images_local ? raw.images_local : [];
                var merged = [];
                var n = u.images_local.length > old.length ? u.images_local.length : old.length;
                for (var m = 0; m < n; m++) {
                    var nv = (m < u.images_local.length && u.images_local[m]) ? u.images_local[m] : "";
                    var ov = (m < old.length && old[m]) ? old[m] : "";
                    merged.push(nv.length > 0 ? nv : ov);
                }
                raw.images_local = merged;
            }
            var row = normalize(raw);
            var cur = feedModel.value(idx);
            if (cur && cur.imageUri === row.imageUri && cur.avatarUri === row.avatarUri && cur.extraText === row.extraText) continue;
            feedModel.replace(idx, row);
        }
    }

    function openPost(postId) {
        var raw = rawMap[postId];
        if (raw) root.postRequested(raw);
    }

    function openAuthor(postId) {
        var raw = rawMap[postId];
        if (raw) root.authorRequested(raw);
    }

    // Chạm vào ảnh: video thì mở trình phát, ảnh thì mở chi tiết bài
    function openMedia(postId) {
        var raw = rawMap[postId];
        if (!raw) return;
        if (raw.has_video || raw.has_playable) root.videoRequested(raw);
        else root.postRequested(raw);
    }

    // ---------- Thích / bỏ thích ----------
    function toggleLike(postId) {
        var idx = indexOfPost(postId);
        if (idx < 0) return;
        var raw = rawMap[postId];
        if (!raw) return;
        var cur = (raw.viewer_reaction > 0) || !!raw.viewer_liked;
        var next = !cur;
        var oldRaw = JSON.parse(JSON.stringify(raw));
        raw.viewer_liked = next;
        raw.viewer_reaction = next ? 1 : 0;
        var rc = raw.reactions > 0 ? raw.reactions : 0;
        rc = rc + (next ? 1 : -1);
        raw.reactions = rc < 0 ? 0 : rc;
        feedModel.replace(idx, normalize(raw));

        Api.post(fbcore.port, "/api/react", {
            "post_id": postId,
            "permalink": raw.permalink ? raw.permalink : "",
            "feedback_id": raw.feedback_id ? raw.feedback_id : "",
            "like": next,
            "reaction_type": next ? 1 : 0
        }, function(r, s) {
            if (r && r.ok) {
                var i2 = indexOfPost(postId);
                if (i2 >= 0 && typeof r.reactions === "number" && r.reactions >= 0) {
                    var cur2 = rawMap[postId] ? rawMap[postId] : raw;
                    cur2.reactions = r.reactions;
                    if (r.feedback_id) cur2.feedback_id = r.feedback_id;
                    feedModel.replace(i2, normalize(cur2));
                }
                return;
            }
            var i3 = indexOfPost(postId);
            if (i3 >= 0) feedModel.replace(i3, normalize(oldRaw));
            toast.body = (r && r.error) ? r.error : ("Like was not sent (HTTP " + s + ").");
            fbcore.log("[toast] " + toast.body);
            toast.show();
        });
    }

    // ---------- Giao diện ----------
    Facebook10FeedList {
        id: list
        dataModel: feedModel
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        onUpdateTriggered: {
            root.pulling = true;
            root.load("refresh");
        }
        onMoreRequested: root.load("more")
        onScrollingStateChanged: {
            root.scrolling = active;
            if (!active) root.flushMedia();
        }
        onNearEnd: {
            if (index >= feedModel.size() - 4) root.load("more");
        }
        onStoryOpened: root.openPost(postId)
        onAuthorOpened: root.openAuthor(postId)
        onMediaOpened: root.openMedia(postId)
        onLikeRequested: root.toggleLike(postId)
    }

    ActivityIndicator {
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
        preferredWidth: 120
        preferredHeight: 120
        running: root.loading && !root.loaded
        visible: running
    }

    Container {
        visible: root.errorMsg.length > 0 && !root.loading
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
        leftPadding: 40
        rightPadding: 40
        Label {
            text: root.errorMsg
            multiline: true
            textStyle.textAlign: TextAlign.Center
            horizontalAlignment: HorizontalAlignment.Center
        }
        Button {
            text: "Retry"
            horizontalAlignment: HorizontalAlignment.Center
            onClicked: root.load(root.loaded ? "refresh" : "init")
        }
    }

    attachedObjects: [
        ArrayDataModel { id: feedModel },
        ImageTracker {
            id: tracker
            onStateChanged: {
                fbcore.log("[img] decode state=" + state + " size=" + width + "x" + height + " (Loaded=" + ResourceState.Loaded + ")");
            }
        },
        SystemToast { id: toast }
    ]

    onErrorMsgChanged: {
        if (errorMsg.length > 0) fbcore.log("[feed:" + endpoint + "] " + errorMsg);
    }

    onCreationCompleted: {
        fbcore.tick.connect(root.pollMedia);
    }
}
