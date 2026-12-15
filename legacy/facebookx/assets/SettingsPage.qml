// FacebookX v0.4.36 - SettingsPage (Giao dien toi va co chu, tham khao MessengerX) - Cascades 1.4, ES5 JS only.
import bb.cascades 1.4

Page {
    id: sp
    objectName: "settingsPage"
    property bool isSubPage: true
    property bool isEntityPage: false
    property bool isProfilePage: false
    property variant shellRef: null
    property bool shellRefReady: false
    property string curVideoMode: "webview"
    property string curReelsMode: "auto_overlay"

    onShellRefReadyChanged: {
        if (sp.shellRefReady && sp.shellRef) {
            if (sp.shellRef.videoMode) {
                sp.curVideoMode = "" + sp.shellRef.videoMode
            }
            if (sp.shellRef.reelsPlayMode) {
                sp.curReelsMode = "" + sp.shellRef.reelsPlayMode
            } else {
                sp.curReelsMode = "auto_overlay"
            }
        }
    }

    function pickVideoMode(mode) {
        if (!mode || mode.length === 0) return
        sp.curVideoMode = mode
        if (sp.shellRefReady) {
            sp.shellRef.setVideoMode(mode)
        }
    }

    function pickReelsMode(mode) {
        if (!mode || mode.length === 0) return
        sp.curReelsMode = mode
        if (mode !== "tap_clean" && sp.curVideoMode !== "webview") {
            sp.curVideoMode = "webview"
        }
        if (sp.shellRefReady) {
            sp.shellRef.setReelsPlayMode(mode)
        }
    }

    function currentFs() {
        var v = (typeof m10 !== "undefined" && m10.fs) ? parseInt(m10.fs, 10) : 100
        if (v !== 85 && v !== 100 && v !== 115 && v !== 130 && v !== 150) return 100
        return v
    }

    titleBar: TitleBar {
        title: "Cài đặt"
    }

    ScrollView {
        scrollRole: ScrollRole.Main
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill

        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            background: m10.dark ? Color.create("#18191A") : Color.create("#F0F2F5")
            leftPadding: ui.du(2.2)
            rightPadding: ui.du(2.2)
            topPadding: ui.du(1.4)
            bottomPadding: ui.du(4.5)

            Label {
                text: "Giao diện"
                textStyle.base: SystemDefaults.TextStyles.SmallText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                textStyle.fontWeight: FontWeight.Bold
                textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                topMargin: ui.du(1.4)
                bottomMargin: ui.du(1.0)
            }

            // Dark theme toggle card
            Container {
                background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                horizontalAlignment: HorizontalAlignment.Fill
                leftPadding: ui.du(2.4)
                rightPadding: ui.du(2.4)
                topPadding: ui.du(2.0)
                bottomPadding: ui.du(2.0)
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                Label {
                    text: "🌙"
                    verticalAlignment: VerticalAlignment.Center
                    rightMargin: ui.du(2.0)
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 11 * (m10.fs ? m10.fs : 100) / 100
                }
                Container {
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    rightPadding: ui.du(1.4)
                    verticalAlignment: VerticalAlignment.Center
                    Label {
                        text: "Giao diện tối"
                        textStyle.base: SystemDefaults.TextStyles.BodyText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.color: m10.dark ? Color.create("#E4E6EB") : Color.create("#050505")
                        bottomMargin: 0
                    }
                    Label {
                        text: m10.dark ? "Đang bật – nền tối, dịu mắt khi trời tối" : "Đang tắt – nền sáng"
                        multiline: true
                        horizontalAlignment: HorizontalAlignment.Fill
                        textStyle.base: SystemDefaults.TextStyles.SmallText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                        topMargin: ui.du(0.3)
                    }
                }
                ToggleButton {
                    id: darkToggle
                    checked: m10.dark ? true : false
                    verticalAlignment: VerticalAlignment.Center
                    onCheckedChanged: {
                        var curDark = m10.dark ? true : false
                        if (checked !== curDark && sp.shellRefReady) {
                            sp.shellRef.setDark(checked)
                        }
                    }
                }
            }

            // Font size selector card (same 5 presets as MessengerX)
            Container {
                background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                horizontalAlignment: HorizontalAlignment.Fill
                topMargin: ui.du(1.4)
                leftPadding: ui.du(2.4)
                rightPadding: ui.du(2.4)
                topPadding: ui.du(2.0)
                bottomPadding: ui.du(2.2)

                Label {
                    text: "Cỡ chữ"
                    textStyle.base: SystemDefaults.TextStyles.BodyText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.color: m10.dark ? Color.create("#E4E6EB") : Color.create("#050505")
                    bottomMargin: 0
                }
                Label {
                    text: "Áp dụng đồng bộ cho toàn bộ 2 cỡ chữ trong app (cỡ lớn như tên tài khoản/nhóm và cỡ nhỏ bằng 2/3). Đổi ngay, không cần mở lại app."
                    multiline: true
                    horizontalAlignment: HorizontalAlignment.Fill
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                    topMargin: ui.du(0.4)
                    bottomMargin: ui.du(1.4)
                }

                SegmentedControl {
                    id: fontPick
                    horizontalAlignment: HorizontalAlignment.Fill
                    Option {
                        text: "Nhỏ"
                        value: 85
                        selected: (m10.fs ? m10.fs : 100) === 85
                    }
                    Option {
                        text: "Vừa"
                        value: 100
                        selected: (m10.fs ? m10.fs : 100) === 100
                    }
                    Option {
                        text: "Lớn"
                        value: 115
                        selected: (m10.fs ? m10.fs : 100) === 115
                    }
                    Option {
                        text: "To"
                        value: 130
                        selected: (m10.fs ? m10.fs : 100) === 130
                    }
                    Option {
                        text: "Rất to"
                        value: 150
                        selected: (m10.fs ? m10.fs : 100) === 150
                    }
                    onSelectedValueChanged: {
                        if (selectedValue && selectedValue !== sp.currentFs() && sp.shellRefReady) {
                            sp.shellRef.setFont(selectedValue)
                        }
                    }
                }

                // Live mini post + comment-count preview
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    topMargin: ui.du(1.8)
                    background: m10.dark ? Color.create("#3A3B3C") : Color.create("#F0F2F5")
                    leftPadding: ui.du(2.2)
                    rightPadding: ui.du(2.2)
                    topPadding: ui.du(1.6)
                    bottomPadding: ui.du(1.6)

                    Label {
                        text: "Xem thử bài viết: Chào anh, cỡ chữ hiển thị trên bảng tin và bình luận sẽ trông như thế này."
                        multiline: true
                        horizontalAlignment: HorizontalAlignment.Fill
                        textStyle.base: SystemDefaults.TextStyles.BodyText
                        textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                        textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                        textStyle.color: m10.dark ? Color.create("#E4E6EB") : Color.create("#050505")
                    }
                    Container {
                        topMargin: ui.du(1.2)
                        horizontalAlignment: HorizontalAlignment.Fill
                        background: m10.dark ? Color.create("#4E4F50") : Color.create("#DADDE1")
                        preferredHeight: 1
                    }
                    Container {
                        topPadding: ui.du(1.4)
                        horizontalAlignment: HorizontalAlignment.Fill
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        ImageView {
                            imageSource: "asset:///icons/rx_1.png"
                            preferredWidth: ui.du(3.8)
                            preferredHeight: ui.du(3.8)
                            rightMargin: ui.du(1.0)
                            scalingMethod: ScalingMethod.AspectFit
                            verticalAlignment: VerticalAlignment.Center
                        }
                        Label {
                            text: "24  ·  12 bình luận"
                            verticalAlignment: VerticalAlignment.Center
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                        }
                    }
                }

                Label {
                    topMargin: ui.du(1.2)
                    text: "Vùng chạm dòng số bình luận đã được tăng chiều cao và phóng chữ lớn hơn để bấm mở bình luận dễ hơn."
                    multiline: true
                    horizontalAlignment: HorizontalAlignment.Fill
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                }
            }

            Label {
                text: "Chế độ phát trên tab Reels"
                textStyle.base: SystemDefaults.TextStyles.SmallText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                textStyle.fontWeight: FontWeight.Bold
                textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                topMargin: ui.du(2.4)
                bottomMargin: ui.du(1.0)
            }

            Container {
                background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                horizontalAlignment: HorizontalAlignment.Fill
                leftPadding: ui.du(2.4)
                rightPadding: ui.du(2.4)
                topPadding: ui.du(0.8)
                bottomPadding: ui.du(0.8)
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    topPadding: ui.du(1.6)
                    bottomPadding: ui.du(1.6)
                    minHeight: ui.du(8.0)
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        rightMargin: ui.du(1.8)
                        preferredWidth: ui.du(3.2)
                        preferredHeight: ui.du(3.2)
                        background: (sp.curReelsMode === "auto_overlay") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#4E4F50") : Color.create("#CCD0D5"))
                        layout: DockLayout {}
                        Container {
                            visible: sp.curReelsMode !== "auto_overlay"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            preferredWidth: ui.du(2.2)
                            preferredHeight: ui.du(2.2)
                            background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                        }
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        Label {
                            text: "Hoàn toàn tự động (Mặc định · Passport)"
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.fontWeight: (sp.curReelsMode === "auto_overlay") ? FontWeight.Bold : FontWeight.Normal
                            textStyle.color: (sp.curReelsMode === "auto_overlay") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            bottomMargin: 0
                        }
                        Label {
                            text: "Mở tab Reels hoặc vuốt bài mới là video tự phát lặp bản SD, giữ nguyên thông tin bài và thanh tab dưới. Chạm 1 lần vào màn hình để ẩn hoặc hiện lại thông tin bài (thanh tab dưới vẫn giữ nguyên để chuyển tab ngay); vuốt bài mới giữ đúng cách hiển thị đang chọn."
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                            topMargin: ui.du(0.3)
                            bottomMargin: 0
                        }
                    }
                    gestureHandlers: TapHandler {
                        onTapped: sp.pickReelsMode("auto_overlay")
                    }
                }
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    background: m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB")
                    preferredHeight: 1
                }
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    topPadding: ui.du(1.6)
                    bottomPadding: ui.du(1.6)
                    minHeight: ui.du(8.0)
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        rightMargin: ui.du(1.8)
                        preferredWidth: ui.du(3.2)
                        preferredHeight: ui.du(3.2)
                        background: (sp.curReelsMode === "auto_clean") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#4E4F50") : Color.create("#CCD0D5"))
                        layout: DockLayout {}
                        Container {
                            visible: sp.curReelsMode !== "auto_clean"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            preferredWidth: ui.du(2.2)
                            preferredHeight: ui.du(2.2)
                            background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                        }
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        Label {
                            text: "Tự phát ẩn thông tin (Máy vừa · Q20)"
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.fontWeight: (sp.curReelsMode === "auto_clean") ? FontWeight.Bold : FontWeight.Normal
                            textStyle.color: (sp.curReelsMode === "auto_clean") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            bottomMargin: 0
                        }
                        Label {
                            text: "Dành cho máy cấu hình vừa như Q20: dừng vuốt 0,45 giây sẽ tự chạy SD toàn màn hình và ẩn hết chữ, nút bài viết và giữ thanh tab dưới (chỉ bài sẵn link MP4)."
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                            topMargin: ui.du(0.3)
                            bottomMargin: 0
                        }
                    }
                    gestureHandlers: TapHandler {
                        onTapped: sp.pickReelsMode("auto_clean")
                    }
                }
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    background: m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB")
                    preferredHeight: 1
                }
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    topPadding: ui.du(1.6)
                    bottomPadding: ui.du(1.6)
                    minHeight: ui.du(8.0)
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        rightMargin: ui.du(1.8)
                        preferredWidth: ui.du(3.2)
                        preferredHeight: ui.du(3.2)
                        background: (sp.curReelsMode === "tap_clean") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#4E4F50") : Color.create("#CCD0D5"))
                        layout: DockLayout {}
                        Container {
                            visible: sp.curReelsMode !== "tap_clean"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            preferredWidth: ui.du(2.2)
                            preferredHeight: ui.du(2.2)
                            background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                        }
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        Label {
                            text: "Chạm để chạy, ẩn thông tin (Máy yếu · Q10)"
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.fontWeight: (sp.curReelsMode === "tap_clean") ? FontWeight.Bold : FontWeight.Normal
                            textStyle.color: (sp.curReelsMode === "tap_clean") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            bottomMargin: 0
                        }
                        Label {
                            text: "Dành cho máy yếu như Q10: vuốt sang bài mới giữ ảnh bìa chưa chạy; bấm vào video mới tải và phát toàn màn hình để tiết kiệm RAM, CPU và pin."
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                            topMargin: ui.du(0.3)
                            bottomMargin: 0
                        }
                    }
                    gestureHandlers: TapHandler {
                        onTapped: sp.pickReelsMode("tap_clean")
                    }
                }
            }

            Label {
                text: "Kiểu trình phát video"
                textStyle.base: SystemDefaults.TextStyles.SmallText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                textStyle.fontWeight: FontWeight.Bold
                textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                topMargin: ui.du(2.4)
                bottomMargin: ui.du(1.0)
            }

            Container {
                background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                horizontalAlignment: HorizontalAlignment.Fill
                leftPadding: ui.du(2.4)
                rightPadding: ui.du(2.4)
                topPadding: ui.du(0.8)
                bottomPadding: ui.du(0.8)
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    topPadding: ui.du(1.6)
                    bottomPadding: ui.du(1.6)
                    minHeight: ui.du(8.0)
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        rightMargin: ui.du(1.8)
                        preferredWidth: ui.du(3.2)
                        preferredHeight: ui.du(3.2)
                        background: (sp.curVideoMode === "webview") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#4E4F50") : Color.create("#CCD0D5"))
                        layout: DockLayout {}
                        Container {
                            visible: sp.curVideoMode !== "webview"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            preferredWidth: ui.du(2.2)
                            preferredHeight: ui.du(2.2)
                            background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                        }
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        Label {
                            text: "WebView HTML5 (trực tiếp trong app)"
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.fontWeight: (sp.curVideoMode === "webview") ? FontWeight.Bold : FontWeight.Normal
                            textStyle.color: (sp.curVideoMode === "webview") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            bottomMargin: 0
                        }
                        Label {
                            text: "Mặc định: phát ngay trong ứng dụng, tự động có tiếng."
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                            topMargin: ui.du(0.3)
                            bottomMargin: 0
                        }
                    }
                    gestureHandlers: TapHandler {
                        onTapped: sp.pickVideoMode("webview")
                    }
                }
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    background: m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB")
                    preferredHeight: 1
                }
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    topPadding: ui.du(1.6)
                    bottomPadding: ui.du(1.6)
                    minHeight: ui.du(8.0)
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        rightMargin: ui.du(1.8)
                        preferredWidth: ui.du(3.2)
                        preferredHeight: ui.du(3.2)
                        background: (sp.curVideoMode === "external") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#4E4F50") : Color.create("#CCD0D5"))
                        layout: DockLayout {}
                        Container {
                            visible: sp.curVideoMode !== "external"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            preferredWidth: ui.du(2.2)
                            preferredHeight: ui.du(2.2)
                            background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                        }
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        Label {
                            text: "Media Player ngoài"
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.fontWeight: (sp.curVideoMode === "external") ? FontWeight.Bold : FontWeight.Normal
                            textStyle.color: (sp.curVideoMode === "external") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            bottomMargin: 0
                        }
                        Label {
                            text: "Mở thẳng bằng ứng dụng phát video mặc định của máy."
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                            topMargin: ui.du(0.3)
                            bottomMargin: 0
                        }
                    }
                    gestureHandlers: TapHandler {
                        onTapped: sp.pickVideoMode("external")
                    }
                }
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    background: m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB")
                    preferredHeight: 1
                }
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    topPadding: ui.du(1.6)
                    bottomPadding: ui.du(1.6)
                    minHeight: ui.du(8.0)
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        rightMargin: ui.du(1.8)
                        preferredWidth: ui.du(3.2)
                        preferredHeight: ui.du(3.2)
                        background: (sp.curVideoMode === "card_view") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#4E4F50") : Color.create("#CCD0D5"))
                        layout: DockLayout {}
                        Container {
                            visible: sp.curVideoMode !== "card_view"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            preferredWidth: ui.du(2.2)
                            preferredHeight: ui.du(2.2)
                            background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                        }
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        Label {
                            text: "Thẻ phủ BB10 (tự động VIEW)"
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.fontWeight: (sp.curVideoMode === "card_view") ? FontWeight.Bold : FontWeight.Normal
                            textStyle.color: (sp.curVideoMode === "card_view") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            bottomMargin: 0
                        }
                        Label {
                            text: "Gọi trình xem hệ thống bằng tệp tạm (OS 10.3 thường đẩy ra Videos)."
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                            topMargin: ui.du(0.3)
                            bottomMargin: 0
                        }
                    }
                    gestureHandlers: TapHandler {
                        onTapped: sp.pickVideoMode("card_view")
                    }
                }
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    background: m10.dark ? Color.create("#3E4042") : Color.create("#E4E6EB")
                    preferredHeight: 1
                }
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    topPadding: ui.du(1.6)
                    bottomPadding: ui.du(1.6)
                    minHeight: ui.du(8.0)
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        rightMargin: ui.du(1.8)
                        preferredWidth: ui.du(3.2)
                        preferredHeight: ui.du(3.2)
                        background: (sp.curVideoMode === "card_http") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#4E4F50") : Color.create("#CCD0D5"))
                        layout: DockLayout {}
                        Container {
                            visible: sp.curVideoMode !== "card_http"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            preferredWidth: ui.du(2.2)
                            preferredHeight: ui.du(2.2)
                            background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                        }
                    }
                    Container {
                        verticalAlignment: VerticalAlignment.Center
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        Label {
                            text: "Thẻ phủ BB10 (luồng HTTP nội bộ)"
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.fontWeight: (sp.curVideoMode === "card_http") ? FontWeight.Bold : FontWeight.Normal
                            textStyle.color: (sp.curVideoMode === "card_http") ? (m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")) : (m10.dark ? Color.create("#E4E6EB") : Color.create("#050505"))
                            bottomMargin: 0
                        }
                        Label {
                            text: "Gọi trình xem hệ thống bằng luồng cục bộ thay vì tệp tạm."
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                            topMargin: ui.du(0.3)
                            bottomMargin: 0
                        }
                    }
                    gestureHandlers: TapHandler {
                        onTapped: sp.pickVideoMode("card_http")
                    }
                }
            }

            Label {
                text: "Khác"
                textStyle.base: SystemDefaults.TextStyles.SmallText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                textStyle.fontWeight: FontWeight.Bold
                textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                topMargin: ui.du(2.4)
                bottomMargin: ui.du(1.0)
            }

            Container {
                background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                horizontalAlignment: HorizontalAlignment.Fill
                leftPadding: ui.du(2.4)
                rightPadding: ui.du(2.4)
                topPadding: ui.du(2.0)
                bottomPadding: ui.du(2.0)
                minHeight: ui.du(8.2)
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                Label {
                    text: "Giới thiệu FacebookX"
                    verticalAlignment: VerticalAlignment.Center
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    textStyle.base: SystemDefaults.TextStyles.BodyText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    textStyle.color: m10.dark ? Color.create("#E4E6EB") : Color.create("#050505")
                }
                Label {
                    text: "v0.4.36  ›"
                    verticalAlignment: VerticalAlignment.Center
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                }
                gestureHandlers: TapHandler {
                    onTapped: {
                        if (sp.shellRefReady) {
                            sp.shellRef.openAbout()
                        }
                    }
                }
            }
        }
    }
}
