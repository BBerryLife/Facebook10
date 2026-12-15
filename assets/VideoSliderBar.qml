import bb.cascades 1.0
import bb.cascades.multimedia 1.0
import "layoutConstants.js" as LayoutConstants

Container {
    id: sliderTimeContainer // need a handled of this container to hide it

    property alias slider: progressSlider
    property alias placeholder: loadingText

    background: loadingText.errorText == "" ? Color.create("#9f000000") : Color.create("#6fd60000") // semi transparent
    verticalAlignment: VerticalAlignment.Bottom
    horizontalAlignment: HorizontalAlignment.Fill
    //bottomPadding: OrientationSupport.orientation == UIOrientation.Landscape ? LayoutConstants.ACTION_BAR_HEIGHT_L : LayoutConstants.ACTION_BAR_HEIGHT_P
    //translationY: OrientationSupport.orientation == UIOrientation.Landscape ? -LayoutConstants.ACTION_BAR_HEIGHT_L : -LayoutConstants.ACTION_BAR_HEIGHT_P
    layout: DockLayout {
    }

    attachedObjects: [
        ImplicitAnimationController {
            propertyName: "translationY"
            enabled: false
        }
    ]

    Container {
        opacity: progressSlider.toValue > progressSlider.fromValue ? 1 : 0
        leftPadding: LayoutConstants.SLIDER_HORIZONTAL_PADDING
        rightPadding: LayoutConstants.SLIDER_HORIZONTAL_PADDING
        topPadding: OrientationSupport.orientation == UIOrientation.Landscape ? LayoutConstants.SLIDER_VERTICAL_PADDING_L : LayoutConstants.SLIDER_VERTICAL_PADDING_P
        bottomPadding: topPadding / 2
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Center
        layout: StackLayout {
        }
        
        Slider {
            id: progressSlider
            fromValue: 0
            value: 0
            toValue: 0
            horizontalAlignment: HorizontalAlignment.Fill
            bottomMargin: 0
        } // Slider
        
        Container {
            id: timeIndicators
                        
            leftPadding: LayoutConstants.SLIDER_OFFSET
            rightPadding: LayoutConstants.SLIDER_OFFSET
            //bottomPadding: (OrientationSupport.orientation == UIOrientation.Landscape ? LayoutConstants.SLIDER_VERTICAL_PADDING_L : LayoutConstants.SLIDER_VERTICAL_PADDING_P) / 2
            topMargin: 0
            
            horizontalAlignment: HorizontalAlignment.Fill
            opacity: 0.625
            layout: DockLayout {
            }
            
            function pad(x) {
                if (x < 10)
                    return "0" + x
                return x;
            }
            function formatTime(ms) {
                if (ms < 0)
                    return "-" + formatTime(- ms);
                var t = new Date(ms);
                var str = "";
                if (t.getUTCHours() > 0)
                    return t.getUTCHours() + ":" +  pad(t.getUTCMinutes()) + ":" + pad(t.getUTCSeconds());
                return t.getUTCMinutes() + ":" + pad(t.getUTCSeconds());
            }
            
            Label {
                text: timeIndicators.formatTime(progressSlider.immediateValue)
                horizontalAlignment: HorizontalAlignment.Left
                textStyle.base: positionStyle.style
            }

            Label {
                text: timeIndicators.formatTime(progressSlider.immediateValue - progressSlider.toValue)
                horizontalAlignment: HorizontalAlignment.Right
                textStyle.base: positionStyle.style
            }
            
            attachedObjects: [
                TextStyleDefinition {
                    id: positionStyle
                    color: Color.White
                    fontSize: FontSize.PointValue
                    fontSizeValue: 6
                    fontWeight: FontWeight.W100
                }
            ]
        
        } // Container for holding the two time stamp Labels (DockLayout)
        
    } // Container
    
    Container {
        id: loadingIndicator
        visible: !(progressSlider.toValue > progressSlider.fromValue)
        opacity: 0.625
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Fill
        leftPadding: LayoutConstants.SLIDER_HORIZONTAL_PADDING * 1.75
        rightPadding: LayoutConstants.SLIDER_HORIZONTAL_PADDING * 1.75
        Label {
            id: loadingText
            property string errorText : ""
            text: errorText != "" ? errorText : qsTr("loading")
            textStyle.color: Color.create("#f8f8f8")
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
        }
        ActivityIndicator {
            running: loadingIndicator.visible && loadingText.errorText == ""
        }
    }
    
    Container {
        maxHeight: 1
        minHeight: 1
        bottomPadding: 5
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Top
        background: Color.LightGray
        opacity: 0.25
    }
    
}
