import bb.cascades 1.4
import "layoutProps/layoutProperties.js" as LayoutProps

Container {

    horizontalAlignment: HorizontalAlignment.Fill

    Container {
        minHeight: ui.du(5.4)
        preferredHeight: minHeight
        background: LayoutProps.mainBackgroundColor
        horizontalAlignment: HorizontalAlignment.Fill
        Container {
            minHeight: ui.du(5.0)
            preferredHeight: minHeight
            leftPadding: ui.du(2.0)

            layout: StackLayout {
                orientation: (_shareTargetTextDirection == "LeftToRight" ) ? LayoutOrientation.LeftToRight : LayoutOrientation.RightToLeft 
            }
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Center
            Container {

                verticalAlignment: VerticalAlignment.Center
                ImageView {
                    id: brandIcon
                    objectName: "brandIcon2"
                    
                    imageSource: _shareTargetIcon
                    scalingMethod: ScalingMethod.AspectFit
                }
            }
            Container {
                leftPadding: ui.du(1.0)
                rightPadding: leftPadding
                verticalAlignment: VerticalAlignment.Center
                Label {
                    id: subjectLabel
                    objectName: "subjectLabel"
                    text: _subject
                    verticalAlignment: VerticalAlignment.Center
                    textStyle {
                        fontFamily: "Slate Pro Medium"
                        fontSize: FontSize.XSmall
                        color: LayoutProps.primaryTextColor
                        fontWeight: FontWeight.W500
                    }
                }
            }
        }
        Container {
            background: LayoutProps.brandingBarColor
            minHeight: ui.du(0.4)
            maxHeight: minHeight
            horizontalAlignment: HorizontalAlignment.Fill
        }
    }
}
