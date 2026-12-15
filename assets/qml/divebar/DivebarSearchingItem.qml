import bb.cascades 1.0
import "../.."
import "../controls"

Container { id: root
    preferredWidth: dd.screenWidth
    minHeight: conMan.source.getPropertyByName("sidebarItemHeight")
    maxHeight: conMan.source.getPropertyByName("sidebarItemHeight")
    leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")

    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        ImagePaintDefinition {
            id: backgroundPaint
            imageSource: "asset:///images/navCellBackground.png"
            repeatPattern: RepeatPattern.X
        }
    ]

    layout: DockLayout {  }

    background: backgroundPaint.imagePaint
    Container {
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Center
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        ActivityIndicator {
            verticalAlignment: VerticalAlignment.Center
            minWidth:  conMan.source.getPropertyByName("defaultSmallActivityIndicatorSize")
            minHeight: conMan.source.getPropertyByName("defaultSmallActivityIndicatorSize")
            running:true
        }
        CustomLabel {
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Center
            text: qsTrId("searchingu2026")
            textColor: Color.create("#c4ccda")
            shadowColor: Color.create("#000000")
            shadowOffset: 1
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: conMan.source.getPropertyByName("sidebarItemFontSizeValue")
        }
    }
}
