// FacebookX v0.4.36 - AboutPage (Gioi thieu, phien ban, tac gia VinhPassport, ma nguon mo) - Cascades 1.4, ES5 JS only.
import bb.cascades 1.4

Page {
    id: aboutPage
    objectName: "aboutPage"
    property bool isSubPage: true
    property bool isEntityPage: false
    property bool isProfilePage: false

    titleBar: TitleBar {
        title: "Giới thiệu"
    }

    ScrollView {
        scrollRole: ScrollRole.Main
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill

        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            background: m10.dark ? Color.create("#18191A") : Color.create("#F0F2F5")
            bottomPadding: ui.du(4.5)

            // Header banner (FacebookX brand)
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                background: m10.dark ? Color.create("#144FA8") : Color.create("#0866FF")
                topPadding: ui.du(4.2)
                bottomPadding: ui.du(4.0)

                Container {
                    horizontalAlignment: HorizontalAlignment.Center
                    preferredWidth: ui.du(16.0)
                    preferredHeight: ui.du(16.0)
                    background: Color.White
                    layout: DockLayout {}
                    Label {
                        text: "f"
                        horizontalAlignment: HorizontalAlignment.Center
                        verticalAlignment: VerticalAlignment.Center
                        textStyle.fontSize: FontSize.PointValue
                        textStyle.fontSizeValue: 26
                        textStyle.fontWeight: FontWeight.Bold
                        textStyle.color: Color.create("#0866FF")
                    }
                }

                Label {
                    text: "FacebookX"
                    horizontalAlignment: HorizontalAlignment.Center
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 15 * (m10.fs ? m10.fs : 100) / 100
                    textStyle.fontWeight: FontWeight.Bold
                    textStyle.color: Color.White
                    topMargin: ui.du(1.6)
                    bottomMargin: 0
                }

                Label {
                    text: "for BlackBerry 10"
                    horizontalAlignment: HorizontalAlignment.Center
                    textStyle.base: SystemDefaults.TextStyles.SmallText
                    textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                    textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                    textStyle.color: Color.create("#E7F3FF")
                    topMargin: ui.du(0.2)
                }
            }

            // Phien ban + Tac gia
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                leftPadding: ui.du(2.2)
                rightPadding: ui.du(2.2)
                topPadding: ui.du(2.0)

                Container {
                    background: m10.dark ? Color.create("#242526") : Color.create("#FFFFFF")
                    horizontalAlignment: HorizontalAlignment.Fill
                    leftPadding: ui.du(2.6)
                    rightPadding: ui.du(2.6)
                    topPadding: ui.du(1.8)
                    bottomPadding: ui.du(1.8)
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }

                    Container {
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        Label {
                            text: "Phiên bản"
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                            bottomMargin: 0
                        }
                        Label {
                            text: "v0.4.36 · WebView"
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.color: m10.dark ? Color.create("#4599FF") : Color.create("#0866FF")
                            topMargin: 0
                            bottomMargin: 0
                        }
                        Label {
                            text: "1.0.0.45 · bản dựng 45\n14/12/2026 · fbcore-0.4.36"
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                            topMargin: ui.du(0.3)
                        }
                    }

                    Container {
                        leftPadding: ui.du(1.6)
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1
                        }
                        Label {
                            text: "Tác giả"
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                            bottomMargin: 0
                        }
                        Label {
                            text: "VinhPassport"
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.fontWeight: FontWeight.Bold
                            textStyle.color: m10.dark ? Color.create("#C084FC") : Color.create("#A033FF")
                            topMargin: 0
                            bottomMargin: 0
                        }
                        Label {
                            text: "Hà Nội, Việt Nam\nBlackBerry Passport (1440×1440)"
                            multiline: true
                            horizontalAlignment: HorizontalAlignment.Fill
                            textStyle.base: SystemDefaults.TextStyles.SmallText
                            textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                            textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                            textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                            topMargin: ui.du(0.3)
                        }
                    }
                }
            }

            AboutSection {
                accentColor: m10.dark ? "#4599FF" : "#0866FF"
                title: "Giới thiệu"
                body: "FacebookX đưa Facebook trở lại BlackBerry 10, chạy ngay trên máy, không cần máy chủ trung gian hay Android Runtime: xem bảng tin, bài viết nhóm, trang cá nhân, ảnh và video, thông báo, thích và thả 7 cảm xúc, bình luận phân tầng, đăng bài kèm ảnh và mở nhanh sang MessengerX – chạy độc lập trên BlackBerry Passport."
            }

            AboutSection {
                accentColor: m10.dark ? "#C084FC" : "#A033FF"
                title: "Cách hoạt động"
                body: "Lõi Go (fbcore) chạy cục bộ ngay trên máy, kết nối thẳng tới Facebook theo giao diện máy tính với nhịp tải nhẹ nhàng, ưu tiên an toàn tài khoản. Ảnh và bộ nhớ đệm trang được lưu tạm ngay trên thiết bị để mở lại nhanh hơn."
            }

            AboutSection {
                accentColor: m10.dark ? "#5CD685" : "#31A24C"
                title: "Riêng tư"
                body: "Phiên đăng nhập, cookie, cài đặt giao diện và tệp đệm lưu trong vùng riêng của ứng dụng; chọn Đăng xuất sẽ xoá sạch phiên. Nhật ký chẩn đoán tự động che cookie, mật khẩu và mã phiên trước khi ghi ra bộ nhớ chung."
            }

            AboutSection {
                accentColor: m10.dark ? "#FF80A4" : "#FF5C87"
                title: "Thành phần mã nguồn mở"
                body: "Go standard library (BSD-3-Clause) · golang.org/x/image (BSD-3-Clause) · brotli của Andy Balholm (MIT) · mautrix-go & mautrix-meta / messagix (MPL-2.0 / AGPL-3.0) · zerolog (MIT) · BlackBerry 10 Cascades / Qt 4.8 (LGPL-2.1) · Python 3.2 runtime (PSF). Tham khảo cấu trúc ứng dụng và trình khởi chạy từ MessengerX (VinhPassport) và Mess10. Trân trọng cảm ơn các tác giả mã nguồn mở."
            }

            AboutSection {
                accentColor: m10.dark ? "#FCD34D" : "#D99B00"
                title: "Lưu ý"
                body: "FacebookX là ứng dụng cá nhân phát triển cho BlackBerry 10, không phải sản phẩm của Meta. Facebook và Messenger là nhãn hiệu của Meta Platforms."
            }

            Label {
                text: "© 2026 VinhPassport · Làm cho BlackBerry 10 với ♥"
                multiline: true
                horizontalAlignment: HorizontalAlignment.Fill
                textStyle.textAlign: TextAlign.Center
                textStyle.base: SystemDefaults.TextStyles.SmallText
                textStyle.fontSize: ((m10.fs && m10.fs !== 100) ? FontSize.PercentageValue : FontSize.Default)
                textStyle.fontSizeValue: (m10.fs ? m10.fs : 100)
                textStyle.color: m10.dark ? Color.create("#B0B3B8") : Color.create("#65676B")
                topMargin: ui.du(3.2)
                leftMargin: ui.du(2.0)
                rightMargin: ui.du(2.0)
            }
        }
    }
}
