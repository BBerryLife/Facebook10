import bb.cascades 1.0
import "../.."
import "../controls"

Container {
    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd }
    ]
    
    onCreationCompleted: {
        loadingIndicator.start();
    }
    
    layout: DockLayout {}
    layoutProperties: StackLayoutProperties {
        spaceQuota: 1.0
    }

    preferredWidth: dd.screenWidth
    minHeight:       conMan.source.getPropertyByName("sidebarItemHeight")
    preferredHeight: conMan.source.getPropertyByName("sidebarItemHeight")
    maxHeight:       conMan.source.getPropertyByName("sidebarItemHeight")
    
    verticalAlignment: VerticalAlignment.Fill

    ImageView {
        id: backgroundImageView
        imageSource: "asset:///images/navCellBackground.png"
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
    }

    Container {
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Center
        rightPadding: leftPadding
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        ActivityIndicator { id: loadingIndicator
            preferredWidth:  conMan.source.getPropertyByName("defaultSmallActivityIndicatorSize")
            preferredHeight: conMan.source.getPropertyByName("defaultSmallActivityIndicatorSize")
            overlapTouchPolicy: OverlapTouchPolicy.Allow
            opacity: 1.0
        }
        
        CustomLabel { id: titleView
            text: qsTrId("loadingu2026__text_shown_when_search_results_are_loading__ellipsis")
            verticalAlignment: VerticalAlignment.Center
            textColor: Color.create("#c4ccda")
            shadowColor: Color.create("#000000")
            shadowOffset: 1
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: conMan.source.getPropertyByName("sidebarItemFontSizeValue")
        }
    }
}
