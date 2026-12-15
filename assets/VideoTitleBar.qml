import bb.cascades 1.0
import "layoutConstants.js" as LayoutConstants

Container {

    property alias scaleType: scaleButton.scaleType
    
    verticalAlignment: VerticalAlignment.Top
    horizontalAlignment: HorizontalAlignment.Fill
    background: Color.create("#9f000000") // semi transparent
    layout: DockLayout {
    }

    function setDefaultFocus() {
        compatibilityManager.setFocusable(scaleButton,true);
        compatibilityManager.setLocallyFocused(scaleButton,true);
    }

    Container {
        maxHeight: 1
        minHeight: 1
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Bottom
        background: Color.LightGray
        opacity: 0.25
    }

    Container {
        topPadding: LayoutConstants.TITLE_VERTICAL_PADDING
        bottomPadding: LayoutConstants.TITLE_VERTICAL_PADDING
        leftPadding: LayoutConstants.TITLE_HORIZONTAL_PADDING
        rightPadding: LayoutConstants.TITLE_HORIZONTAL_PADDING
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill

        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        Label {
            text: mediaPlayer.metaData["title"] ? mediaPlayer.metaData["title"] : (mediaPlayer.sourceUrl + "").split("/").pop()
            verticalAlignment: VerticalAlignment.Center
            textStyle.base: SystemDefaults.TextStyles.TitleText
            textStyle.color: Color.White
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
        }
        ImageButton {
            id: scaleButton

            property int scaleType: 0
            property variant images: [ "asset:///images/video_size_full_screen-icon.png",
                "asset:///images/video_size_actual_screen-icon.png",
                "asset:///images/video_size_fit_screen-icon.png" ]
            defaultImageSource: images[scaleType]
            pressedImageSource: defaultImageSource
            onClicked: {
                if (++ scaleType > 2)
                    scaleType = 0
            }
        }
    }
}
