import bb.cascades 1.4
import "fb10api.js" as Api

// Phát video qua WebView trỏ vào trình phát cục bộ của lõi fbcore (/api/video/prepare).
// Trình phát gốc dùng ThreadedMediaPlayer (C++ của facebook.so) nên chưa dùng lại được.
Sheet {
    id: sheet

    property string note: ""
    property bool busy: false
    property string playerUrl: ""
    property string title: "Video"
    property string fallbackUrl: ""

    function play(post) {
        title = post.author ? ("" + post.author) : "Video";
        fallbackUrl = post.video_permalink ? ("" + post.video_permalink) : (post.permalink ? ("" + post.permalink) : "");
        busy = true;
        note = "";
        var key = post.video_key ? ("" + post.video_key) : "";
        if (key.length > 0) {
            prepare(key);
            return;
        }
        Api.post(fbcore.port, "/api/post/hydrate", {
            "post_id": post.id ? ("" + post.id) : "",
            "permalink": post.permalink ? ("" + post.permalink) : "",
            "video_permalink": post.video_permalink ? ("" + post.video_permalink) : "",
            "video_only": true
        }, function(r, s) {
            if (r && r.ok && r.video_key && ("" + r.video_key).length > 0) {
                prepare("" + r.video_key);
            } else {
                busy = false;
                note = (r && r.error) ? r.error : "No direct stream link for this video yet.";
                fbcore.log("[video] hydrate: " + note);
            }
        });
    }

    function prepare(key) {
        Api.post(fbcore.port, "/api/video/prepare", { "id": key, "quality": "sd", "fast_stream": false }, function(r, s) {
            busy = false;
            if (!r || !r.ok) {
                note = (r && r.error) ? r.error : ("Could not open the video (HTTP " + s + ").");
                fbcore.log("[video] prepare: " + note);
                return;
            }
            var pUrl = (r.player_url && ("" + r.player_url).length > 0) ? ("" + r.player_url) : "";
            if (pUrl.length === 0) {
                note = "The core returned no player for this video.";
                fbcore.log("[video] " + note);
                return;
            }
            pUrl = pUrl + (pUrl.indexOf("?") === -1 ? "?" : "&") + "inline=1";
            fbcore.log("[video] player " + pUrl);
            playerUrl = pUrl;
            web.url = pUrl;
        });
    }

    onClosed: {
        try { web.url = "about:blank"; } catch (e) { }
        sheet.destroy();
    }

    Page {
        titleBar: TitleBar {
            title: sheet.title
            dismissAction: ActionItem {
                title: "Close"
                onTriggered: sheet.close()
            }
        }

        Container {
            layout: DockLayout {}
            background: Color.Black
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill

            ScrollView {
                scrollViewProperties.scrollMode: ScrollMode.None
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                WebView {
                    id: web
                    horizontalAlignment: HorizontalAlignment.Fill
                    verticalAlignment: VerticalAlignment.Fill
                }
            }

            ActivityIndicator {
                horizontalAlignment: HorizontalAlignment.Center
                verticalAlignment: VerticalAlignment.Center
                preferredWidth: 100
                preferredHeight: 100
                running: sheet.busy
                visible: running
            }

            Label {
                visible: sheet.note.length > 0
                text: sheet.note
                multiline: true
                textStyle.color: Color.White
                textStyle.textAlign: TextAlign.Center
                horizontalAlignment: HorizontalAlignment.Center
                verticalAlignment: VerticalAlignment.Center
            }
        }
    }
}
