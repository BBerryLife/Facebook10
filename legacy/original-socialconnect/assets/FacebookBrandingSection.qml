import bb.cascades 1.4
import "layoutProps/layoutProperties.js" as LayoutProps

Container {
    property int sectionHeight: ui.du(5.4)
    property int contentHeight: ui.du(5.0)
    property int padding: ui.du(1.0)
    property int borderHeight: ui.du(0.4)
    property alias via_label_text: lblVia.text
    
    maxHeight: sectionHeight
    minHeight: sectionHeight

    background: LayoutProps.mainBackgroundColor
    horizontalAlignment: HorizontalAlignment.Fill
    Container {
        minHeight: contentHeight
        maxHeight: contentHeight
        leftPadding: padding
        background: LayoutProps.mainBackgroundColor
        layout: StackLayout {
            orientation: (_shareTargetTextDirection == "LeftToRight" ) ? LayoutOrientation.LeftToRight : LayoutOrientation.RightToLeft 
        }
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Center

        Container {
            rightPadding: padding
            leftPadding: padding
            verticalAlignment: VerticalAlignment.Center
            Label {
                id: lblVia
                objectName:"lblVia"
                textStyle {
                    fontFamily: "Slate Pro Medium"
                    fontSize: FontSize.XSmall
                    fontWeight: FontWeight.W500
                    color: LayoutProps.primaryTextColor
                }
            }
        }
        Container {
            verticalAlignment: VerticalAlignment.Center
            ImageView {
                id: labelicon
                objectName: "brandIcon2"
                imageSource: "asset:///images/av_badge_facebook_list.png"
                scalingMethod: ScalingMethod.AspectFit
            }
        }
    }
    Container {
        background: LayoutProps.brandingBarColor
        minHeight: borderHeight
        maxHeight: borderHeight
        horizontalAlignment: HorizontalAlignment.Fill
    }
}
