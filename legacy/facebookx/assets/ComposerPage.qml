// FacebookX v0.4.36 - ComposerPage (Dang bai & anh) - Cascades 1.4, ES5 JS only.
import bb.cascades 1.4
import bb.system 1.2
import bb.cascades.pickers 1.0
import QtQuick 1.0 as QQ

Page {
    id: compPage
    actionBarVisibility: ChromeVisibility.Hidden

    property bool isSubPage: true
    property bool isEntityPage: false
    property variant navPane: null
    property bool hostReady: false
    property string base: "http://127.0.0.1:47835"
    property string authorName: "Facebook"
    property string initial: "F"
    property string selfAvatarUri: ""
    property bool capCanPost: false
    property string postAudience: "SELF"
    property string postImagePath: ""
    property bool postBusy: false
    property string postError: ""
    property bool postNeedsProbe: false

    function triggerAutoPick() {
        autoPickTimer.start()
    }

    function setPostImage(path) {
        if (!path) return
        var clean = path
        if (clean.indexOf("file://") === 0) clean = clean.substring(7)
        compPage.postImagePath = clean
    }

    function submitPost() {
        if (compPage.postBusy) return
        var txt = postTextArea.text ? postTextArea.text.replace(/^\s+|\s+$/g, "") : ""
        if (txt.length === 0 && compPage.postImagePath.length === 0) {
            compPage.postError = "Anh nhập nội dung hoặc chọn ảnh trước khi đăng nhé."
            return
        }
        compPage.postBusy = true
        compPage.postError = ""
        compPage.postNeedsProbe = false
        var x = new XMLHttpRequest()
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return
            compPage.postBusy = false
            var r = null
            try { r = JSON.parse(x.responseText) } catch (e) { r = null }
            if (r && r.caps && compPage.hostReady) compPage.navPane.applyCaps(r.caps)
            if (!r || !r.ok) {
                compPage.postError = (r && r.error) ? r.error : ("Chưa đăng được bài (HTTP " + x.status + ").")
                compPage.postNeedsProbe = !!(r && r.needs_probe)
                return
            }
            if (compPage.hostReady) {
                compPage.navPane.handlePostPublished()
            }
        }
        x.open("POST", compPage.base + "/api/post", true)
        var tok = (typeof m10 !== "undefined" && m10.token) ? m10.token : (compPage.hostReady ? compPage.navPane.getToken() : "")
        if (tok && tok.length > 0) {
            x.setRequestHeader("X-M10", tok)
        }
        x.setRequestHeader("Content-Type", "application/json")
        x.send(JSON.stringify({
            "text": txt,
            "image_path": compPage.postImagePath,
            "audience": compPage.postAudience
        }))
    }

    attachedObjects: [
        QQ.Timer {
            id: autoPickTimer
            interval: 160
            repeat: false
            onTriggered: {
                if (!compPage.postBusy) postPicPicker.open()
            }
        },
        FilePicker {
            id: postPicPicker
            title: "Chọn ảnh để đăng"
            mode: FilePickerMode.Picker
            type: FileType.Picture
            onFileSelected: {
                if (selectedFiles.length > 0) compPage.setPostImage(selectedFiles[0])
            }
        }
    ]

    Container {
        background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        layout: StackLayout {
            orientation: LayoutOrientation.TopToBottom
        }

        // White iPhone-style header
        Container {
            background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
            horizontalAlignment: HorizontalAlignment.Fill
            preferredHeight: ui.du((m10.fs && m10.fs >= 145) ? 10.8 : ((m10.fs && m10.fs >= 130) ? 10.0 : 9.2))
            minHeight: ui.du((m10.fs && m10.fs >= 145) ? 10.8 : ((m10.fs && m10.fs >= 130) ? 10.0 : 9.2))
            leftPadding: ui.du(1.8)
            rightPadding: ui.du(2.2)
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }

            Container {
                verticalAlignment: VerticalAlignment.Fill
                leftPadding: ui.du(1.0)
                rightPadding: ui.du(2.0)
                layout: DockLayout {}
                Label {
                    text: "Huỷ"
                    verticalAlignment: VerticalAlignment.Center
                    textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
                gestureHandlers: TapHandler {
                    onTapped: {
                        if (!compPage.postBusy && compPage.hostReady) compPage.navPane.pop()
                    }
                }
            }
            Label {
                text: "Tạo bài viết"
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
                background: Color.create("#0866FF")
                leftPadding: ui.du(2.4)
                rightPadding: ui.du(2.4)
                topPadding: ui.du(1.0)
                bottomPadding: ui.du(1.0)
                Label {
                    text: compPage.postBusy ? "..." : "Đăng"
                    textStyle.color: Color.White
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                }
                gestureHandlers: TapHandler {
                    onTapped: compPage.submitPost()
                }
            }
        }
        Container {
            background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
            preferredHeight: 1
            horizontalAlignment: HorizontalAlignment.Fill
        }

        ScrollView {
            scrollRole: ScrollRole.Main
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            horizontalAlignment: HorizontalAlignment.Fill
            Container {
                background: (m10.dark ? Color.create("#242526") : Color.create("#FFFFFF"))
                leftPadding: ui.du(2.5)
                rightPadding: ui.du(2.5)
                topPadding: ui.du(2.2)
                bottomPadding: ui.du(4)
                horizontalAlignment: HorizontalAlignment.Fill

                // Author strip with circular avatar
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    Container {
                        preferredWidth: ui.du(7.4)
                        preferredHeight: ui.du(7.4)
                        verticalAlignment: VerticalAlignment.Center
                        layout: DockLayout {}
                        ImageView {
                            visible: compPage.selfAvatarUri.length > 0
                            imageSource: compPage.selfAvatarUri
                            preferredWidth: ui.du(7.4)
                            preferredHeight: ui.du(7.4)
                            scalingMethod: ScalingMethod.AspectFit
                        }
                        ImageView {
                            visible: compPage.selfAvatarUri.length === 0
                            imageSource: "asset:///icons/av_0.png"
                            preferredWidth: ui.du(7.4)
                            preferredHeight: ui.du(7.4)
                            scalingMethod: ScalingMethod.AspectFit
                        }
                        Label {
                            visible: compPage.selfAvatarUri.length === 0
                            text: compPage.initial.length > 0 ? compPage.initial : "F"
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
                        leftMargin: ui.du(1.8)
                        verticalAlignment: VerticalAlignment.Center
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        Label {
                            text: compPage.authorName.length > 0 ? compPage.authorName : "Facebook"
                            textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        Label {
                            topMargin: ui.du(0.2)
                            text: "Chọn đối tượng xem bài bên dưới"
                            textStyle.color: (m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B"))
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                    }
                }

                // Audience selector
                Container {
                    topMargin: ui.du(1.6)
                    background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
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
                        background: compPage.postAudience === "SELF" ? Color.create("#0866FF") : (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                        topPadding: ui.du(1.2)
                        bottomPadding: ui.du(1.2)
                        layout: DockLayout {}
                        Label {
                            text: "Chỉ mình tôi"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            textStyle.color: compPage.postAudience === "SELF" ? Color.White : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        gestureHandlers: TapHandler {
                            onTapped: compPage.postAudience = "SELF"
                        }
                    }
                    Container {
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        background: compPage.postAudience === "FRIENDS" ? Color.create("#0866FF") : (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                        topPadding: ui.du(1.2)
                        bottomPadding: ui.du(1.2)
                        layout: DockLayout {}
                        Label {
                            text: "Bạn bè"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            textStyle.color: compPage.postAudience === "FRIENDS" ? Color.White : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        gestureHandlers: TapHandler {
                            onTapped: compPage.postAudience = "FRIENDS"
                        }
                    }
                    Container {
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        background: compPage.postAudience === "EVERYONE" ? Color.create("#0866FF") : (m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5"))
                        topPadding: ui.du(1.2)
                        bottomPadding: ui.du(1.2)
                        layout: DockLayout {}
                        Label {
                            text: "Công khai"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            textStyle.color: compPage.postAudience === "EVERYONE" ? Color.White : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        gestureHandlers: TapHandler {
                            onTapped: compPage.postAudience = "EVERYONE"
                        }
                    }
                }

                TextArea {
                    id: postTextArea
                    topMargin: ui.du(2.0)
                    hintText: "Anh đang nghĩ gì?"
                    preferredHeight: ui.du(24)
                    enabled: !compPage.postBusy
                }

                Container {
                    topMargin: ui.du(1.8)
                    horizontalAlignment: HorizontalAlignment.Fill
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    Container {
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        background: (m10.dark ? Color.create("#1F3A2A") : Color.create("#E7F7EC"))
                        topPadding: ui.du(1.5)
                        bottomPadding: ui.du(1.5)
                        layout: DockLayout {}
                        Container {
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            layout: StackLayout {
                                orientation: LayoutOrientation.LeftToRight
                            }
                            ImageView {
                                imageSource: "asset:///icons/ic_photo_green.png"
                                preferredWidth: ui.du(4.4)
                                preferredHeight: ui.du(4.4)
                                scalingMethod: ScalingMethod.AspectFit
                                verticalAlignment: VerticalAlignment.Center
                            }
                            Label {
                                leftMargin: ui.du(1.0)
                                text: compPage.postImagePath.length > 0 ? "Đổi ảnh khác" : "Chọn ảnh từ máy"
                                verticalAlignment: VerticalAlignment.Center
                                textStyle.color: (m10.dark ? Color.create("#5CD685") : Color.create("#1E8E3E"))
                                textStyle.fontWeight: FontWeight.Bold
                                textStyle.base: SystemDefaults.TextStyles.SmallText
                                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            }
                        }
                        gestureHandlers: TapHandler {
                            onTapped: {
                                if (!compPage.postBusy) postPicPicker.open()
                            }
                        }
                    }
                    Container {
                        visible: compPage.postImagePath.length > 0
                        leftMargin: ui.du(1.2)
                        background: (m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB"))
                        leftPadding: ui.du(2.2)
                        rightPadding: ui.du(2.2)
                        topPadding: ui.du(1.5)
                        bottomPadding: ui.du(1.5)
                        layout: DockLayout {}
                        Label {
                            text: "Bỏ ảnh"
                            verticalAlignment: VerticalAlignment.Center
                            textStyle.color: (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        }
                        gestureHandlers: TapHandler {
                            onTapped: {
                                if (!compPage.postBusy) compPage.postImagePath = ""
                            }
                        }
                    }
                }

                ImageView {
                    visible: compPage.postImagePath.length > 0
                    imageSource: compPage.postImagePath.length > 0 ? ("file://" + compPage.postImagePath) : ""
                    topMargin: ui.du(1.6)
                    horizontalAlignment: HorizontalAlignment.Fill
                    scalingMethod: ScalingMethod.AspectFit
                    maxHeight: ui.du(36)
                }

                Container {
                    visible: !compPage.capCanPost
                    topMargin: ui.du(1.8)
                    background: (m10.dark ? Color.create("#263951") : Color.create("#E7F3FF"))
                    horizontalAlignment: HorizontalAlignment.Fill
                    leftPadding: ui.du(2.0)
                    rightPadding: ui.du(2.0)
                    topPadding: ui.du(1.2)
                    bottomPadding: ui.du(1.2)
                    Label {
                        multiline: true
                        horizontalAlignment: HorizontalAlignment.Fill
                        text: "Mặc định là Chỉ mình tôi để anh thử an toàn. Nếu chưa có sẵn mã Đăng bài, bấm Đăng sẽ tự dò lại từ gói script Facebook."
                        textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                }

                Container {
                    visible: compPage.postBusy
                    topMargin: ui.du(1.8)
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    ActivityIndicator {
                        running: compPage.postBusy
                        preferredWidth: ui.du(4.5)
                        preferredHeight: ui.du(4.5)
                        verticalAlignment: VerticalAlignment.Center
                    }
                    Label {
                        leftMargin: ui.du(1.4)
                        text: "Đang tải ảnh và đăng bài lên Facebook..."
                        verticalAlignment: VerticalAlignment.Center
                        textStyle.color: (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF"))
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                }

                Container {
                    visible: compPage.postError.length > 0
                    topMargin: ui.du(1.6)
                    background: (m10.dark ? Color.create("#442628") : Color.create("#FCECEC"))
                    horizontalAlignment: HorizontalAlignment.Fill
                    leftPadding: ui.du(2.0)
                    rightPadding: ui.du(2.0)
                    topPadding: ui.du(1.2)
                    bottomPadding: ui.du(1.2)
                    Label {
                        multiline: true
                        horizontalAlignment: HorizontalAlignment.Fill
                        text: compPage.postError
                        textStyle.color: (m10.dark ? Color.create("#FF6B6B") : Color.create("#C92A2A"))
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    }
                }
                Button {
                    visible: compPage.postNeedsProbe
                    topMargin: ui.du(1.2)
                    text: "Chạy khảo sát chi tiết ngay"
                    horizontalAlignment: HorizontalAlignment.Fill
                    onClicked: {
                        if (compPage.hostReady) compPage.navPane.jumpToProbe()
                    }
                }
            }
        }
    }
}
