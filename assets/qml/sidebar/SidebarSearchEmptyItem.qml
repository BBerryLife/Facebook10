import bb.cascades 1.0
import "../.."
import "../controls"

Container {
    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd }
    ]
    layout: DockLayout {}
    preferredWidth: dd.screenWidth
    minHeight:       conMan.source.getPropertyByName("sidebarItemHeight")
    preferredHeight: conMan.source.getPropertyByName("sidebarItemHeight")
    maxHeight:       conMan.source.getPropertyByName("sidebarItemHeight")
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    ImageView {
        id: backgroundImageView
        imageSource: "asset:///images/navCellBackground.png"
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
    }
    CustomLabel {
        id: titleView
        text: qsTrId("no_results__text_shown_in_sidebar_when_no_search_results_are_found")
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Center
        textColor: Color.create("#c4ccda")
        shadowColor: Color.create("#000000")
        shadowOffset: 1
        textStyle.fontSize: FontSize.PointValue
        textStyle.fontSizeValue: conMan.source.getPropertyByName("sidebarItemFontSizeValue")
    }
}
