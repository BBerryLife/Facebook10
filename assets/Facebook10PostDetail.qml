import bb.cascades 1.4
import "qml/feed"
import "fb10api.js" as Api

// Chi tiết bài viết: StoryContainer/PhotoStory gốc cho nội dung, BubbleCommentItem gốc cho bình luận.
Sheet {
    id: sheet

    property variant post: null
    property variant imgUris: []
    property bool commentsLoading: false
    property bool hasMore: false
    property string cursor: ""
    property string commentsNote: ""
    property variant seenIds: ({})
    property int commentCount: 0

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

    function authorLine() {
        if (!post) return "";
        var a = post.author ? post.author : "Facebook";
        return (post.context && post.context.length > 0) ? (a + " › " + post.context) : a;
    }
    function timeLine() {
        if (!post) return "";
        var t = (post.time_label && post.time_label.length > 0) ? post.time_label : fmtUnix(post.time_unix);
        return t;
    }
    function avatarUri() {
        if (post && post.author_avatar_local) return toUri(post.author_avatar_local);
        return "asset:///images/FBPersonSquare@2x.png";
    }
    function bodyText() {
        if (!post) return "";
        if (post.full_text && post.full_text.length > 0) return post.full_text;
        if (post.text && post.text.length > 0) return post.text;
        return post.video_title ? post.video_title : "";
    }
    function statsLine() {
        if (!post) return "";
        var parts = [];
        if (post.reactions > 0) parts.push(fmtCount(post.reactions) + " lượt thích");
        if (post.comments > 0) parts.push(fmtCount(post.comments) + " bình luận");
        if (post.shares > 0) parts.push(fmtCount(post.shares) + " chia sẻ");
        return parts.join("  ·  ");
    }
    function photoUri(n) {
        return n < imgUris.length ? imgUris[n] : "";
    }

    function setup(p) {
        post = p;
        var uris = [];
        var locs = (p.images_local && p.images_local.length > 0) ? p.images_local : [];
        for (var i = 0; i < locs.length && uris.length < 6; i++) {
            if (locs[i]) uris.push(toUri(locs[i]));
        }
        if (uris.length === 0 && p.image_local) uris.push(toUri(p.image_local));
        if (uris.length === 0 && ((p.images && p.images.length > 0) || p.image_url || p.has_video)) {
            uris.push("asset:///images/albumPlaceholder.png");
        }
        imgUris = uris;
        addComments(p.preview_comments);
        loadComments(false);
    }

    function addComments(list) {
        var arr = list ? list : [];
        var added = 0;
        for (var i = 0; i < arr.length; i++) {
            var c = arr[i];
            if (!c) continue;
            var key = c.id ? ("" + c.id) : ("" + (c.author ? c.author : "") + "|" + (c.text ? c.text : ""));
            if (seenIds[key]) continue;
            seenIds[key] = true;
            var item = commentDef.createObject();
            if (!item) {
                fbcore.log("[detail] khong tao duoc BubbleCommentItem: " + (commentDef.hasErrors() ? commentDef.errorMessage() : "?"));
                return added;
            }
            item.commentIndex = commentCount;
            item.name = c.author ? c.author : "";
            item.message = c.text ? c.text : "";
            item.time = c.time_label ? c.time_label : fmtUnix(c.time_unix);
            var lc = c.reactions ? c.reactions : (c.like_count ? c.like_count : (c.likes ? c.likes : 0));
            item.likeCount = lc;
            item.canLike = false;
            item.showCommentFunction = false;
            commentsBox.add(item);
            commentCount++;
            added++;
        }
        return added;
    }

    function loadComments(more) {
        if (!post || commentsLoading) return;
        if (more && (!hasMore || cursor.length === 0)) return;
        commentsLoading = true;
        commentsNote = "";
        var qs = "feedback_id=" + encodeURIComponent(post.feedback_id ? post.feedback_id : "") +
                 "&post_id=" + encodeURIComponent(post.id ? post.id : "") +
                 "&permalink=" + encodeURIComponent(post.permalink ? post.permalink : "");
        if (more) qs += "&cursor=" + encodeURIComponent(cursor);
        Api.get(fbcore.port, "/api/comments?" + qs, function(r, s) {
            commentsLoading = false;
            if (!r || !r.ok) {
                commentsNote = (r && r.error) ? r.error : ("Chưa tải được bình luận (HTTP " + s + ").");
                fbcore.log("[detail] " + commentsNote);
                return;
            }
            var n = addComments(r.comments);
            cursor = r.cursor ? r.cursor : "";
            hasMore = !!(r.has_more && cursor.length > 0);
            if (commentCount === 0) {
                commentsNote = (r.note && r.note.length > 0) ? ("Chưa lấy được bình luận (" + r.note + ").") : "Bài viết này chưa có bình luận nào.";
            }
            if (commentsNote.length > 0) fbcore.log("[detail] " + commentsNote);
        });
    }

    onClosed: sheet.destroy()

    Page {
        titleBar: TitleBar {
            title: "Bài viết"
            dismissAction: ActionItem {
                title: "Đóng"
                onTriggered: sheet.close()
            }
        }

        ScrollView {
            scrollViewProperties.scrollMode: ScrollMode.Vertical

            Container {
                background: Color.create("#e9eaed")
                horizontalAlignment: HorizontalAlignment.Fill

                StoryContainer {
                    story: sheet.authorLine()
                    time: sheet.timeLine()
                    authorImageSource: sheet.avatarUri()
                    message: sheet.bodyText()
                    likesComments: sheet.statsLine()
                    isLiked: sheet.post ? (sheet.post.viewer_reaction > 0 || !!sheet.post.viewer_liked) : false
                    canLike: false
                    canComment: false
                    canShare: false

                    PhotoStory { visible: sheet.imgUris.length > 0; isVideo: sheet.post ? !!sheet.post.has_video : false; imageSource: sheet.photoUri(0) }
                    PhotoStory { visible: sheet.imgUris.length > 1; imageSource: sheet.photoUri(1) }
                    PhotoStory { visible: sheet.imgUris.length > 2; imageSource: sheet.photoUri(2) }
                    PhotoStory { visible: sheet.imgUris.length > 3; imageSource: sheet.photoUri(3) }
                    PhotoStory { visible: sheet.imgUris.length > 4; imageSource: sheet.photoUri(4) }
                    PhotoStory { visible: sheet.imgUris.length > 5; imageSource: sheet.photoUri(5) }
                }

                Container {
                    id: commentsBox
                    horizontalAlignment: HorizontalAlignment.Fill
                    background: Color.White
                }

                ActivityIndicator {
                    horizontalAlignment: HorizontalAlignment.Center
                    preferredWidth: 90
                    preferredHeight: 90
                    running: sheet.commentsLoading
                    visible: running
                }

                Label {
                    visible: sheet.commentsNote.length > 0
                    text: sheet.commentsNote
                    multiline: true
                    textStyle.textAlign: TextAlign.Center
                    horizontalAlignment: HorizontalAlignment.Center
                }

                Button {
                    visible: sheet.hasMore && !sheet.commentsLoading
                    text: "Tải thêm bình luận"
                    horizontalAlignment: HorizontalAlignment.Center
                    onClicked: sheet.loadComments(true)
                }

                Button {
                    visible: !sheet.hasMore && !sheet.commentsLoading && sheet.commentsNote.length > 0
                    text: "Thử tải lại"
                    horizontalAlignment: HorizontalAlignment.Center
                    onClicked: sheet.loadComments(false)
                }
            }
        }
    }

    attachedObjects: ComponentDefinition {
        id: commentDef
        source: "asset:///qml/comments/BubbleCommentItem.qml"
    }
}
