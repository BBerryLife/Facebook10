import bb.cascades 1.4
import "fb10api.js" as Api

// Trang nhóm hoặc hồ sơ: phần đầu là thông tin, bên dưới là các bài viết bằng story gốc.
Sheet {
    id: sheet

    signal postRequested(variant post)
    signal authorRequested(variant post)
    signal videoRequested(variant post)

    property string pageTitle: "Trang"
    property string infoName: ""
    property string infoLine: ""
    property string infoAbout: ""

    function enc(v) { return encodeURIComponent(v ? ("" + v) : ""); }

    // info: { id, url, name, avatar, self }
    function setupProfile(info) {
        var isMe = (info.id === "me") || !!info.self;
        pageTitle = info.name ? info.name : (isMe ? "My profile" : "Profile");
        infoName = info.name ? info.name : "";
        feed.endpoint = "profile";
        feed.itemsKey = "posts";
        feed.stream = "profile";
        feed.baseQuery = "id=" + enc(isMe ? "me" : info.id) + "&url=" + enc(info.url) + "&name=" + enc(info.name) +
                         "&avatar=" + enc(info.avatar) + (isMe ? "&self=1" : "");
        fbcore.log("[entity] profile " + feed.baseQuery);
        feed.load("init");
    }

    // g: { id, url, name, subtitle }
    function setupGroup(g) {
        pageTitle = g.name ? g.name : "Group";
        infoName = g.name ? g.name : "";
        infoLine = g.subtitle ? g.subtitle : "";
        feed.endpoint = "page";
        feed.itemsKey = "posts";
        feed.stream = "page";
        feed.baseQuery = "url=" + enc(g.url) + (g.name ? ("&group_name=" + enc(g.name)) : "");
        fbcore.log("[entity] group " + feed.baseQuery);
        feed.load("init");
    }

    function applyMeta(m) {
        if (!m) return;
        if (m.name && m.name !== "Facebook" && m.name !== "Group") {
            infoName = "" + m.name;
            pageTitle = infoName;
        }
        var parts = [];
        if (m.subtitle_line) parts.push("" + m.subtitle_line);
        else {
            if (m.privacy) parts.push("" + m.privacy);
            if (m.member_count) parts.push("" + m.member_count);
        }
        if (m.meta) parts.push("" + m.meta);
        if (m.friends_label) parts.push("" + m.friends_label);
        if (m.followers_label) parts.push("" + m.followers_label);
        if (parts.length > 0) infoLine = parts.join("  ·  ");
        var about = "";
        if (m.about) about = "" + m.about;
        else if (m.bio) about = "" + m.bio;
        else if (m.intro_items && m.intro_items.length > 0) about = m.intro_items.join("\n");
        if (about.length > 0) infoAbout = about;
    }

    onClosed: sheet.destroy()

    Page {
        titleBar: TitleBar {
            title: sheet.pageTitle
            dismissAction: ActionItem {
                title: "Close"
                onTriggered: sheet.close()
            }
        }

        Container {
            background: Color.create("#e9eaed")
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill

            Container {
                visible: sheet.infoName.length > 0 || sheet.infoLine.length > 0 || sheet.infoAbout.length > 0
                background: Color.White
                horizontalAlignment: HorizontalAlignment.Fill
                leftPadding: 20
                rightPadding: 20
                topPadding: 15
                bottomPadding: 15
                Label {
                    visible: sheet.infoName.length > 0
                    text: sheet.infoName
                    multiline: true
                    textStyle.fontWeight: FontWeight.W500
                }
                Label {
                    visible: sheet.infoLine.length > 0
                    text: sheet.infoLine
                    multiline: true
                    textStyle.color: Color.Gray
                }
                Label {
                    visible: sheet.infoAbout.length > 0
                    text: sheet.infoAbout
                    multiline: true
                }
            }

            Facebook10Feed {
                id: feed
                layoutProperties: StackLayoutProperties { spaceQuota: 1.0 }
                onPostRequested: sheet.postRequested(post)
                onAuthorRequested: sheet.authorRequested(post)
                onVideoRequested: sheet.videoRequested(post)
                onMetaReceived: sheet.applyMeta(meta)
            }
        }
    }
}
