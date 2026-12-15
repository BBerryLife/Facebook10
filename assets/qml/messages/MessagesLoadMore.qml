import bb.cascades 1.0
import "../controls"
import "../.."

Container {
    id: root
    property string loadText: qsTrId("load_earlier_messages")
    
    property int containerWidth: dd.screenWidth
    
    signal loadMore

    attachedObjects: [
        ConstantsManager{ id: conMan},
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
        }
    ]

    function done(noMore) {
        indicator.opacity = 0.0;
        button.opacity = 1.0;
        
        if (noMore) {
            root.visible = false;
        }
    }
    
    layout: DockLayout {
        
    }
    
    horizontalAlignment: HorizontalAlignment.Fill
    preferredWidth: containerWidth

    topPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    
    ActivityIndicator {
        id: indicator
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Fill
        running: opacity != 0.0
        opacity: 0.0
    }
    
    CustomButton {
        id: button
        textColor: Color.create("#686b71")
        shadowColor: Color.White
        shadowOffset: 1
        enabled: button.opacity == 1.0
        
        bgNormal: "asset:///images/messages/loadMoreButton.amd"
        bgPressed: "asset:///images/messages/loadMoreButtonPressed.amd"
        
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Fill
        textOffsetY: -2
        title: root.loadText

        textStyle.fontSize: FontSize.PointValue
        textStyle.fontSizeValue: 7
        textStyle.fontWeight: FontWeight.W500
        
        onClicked: {
            indicator.opacity = 1.0;
            button.opacity = 0.0;
            root.loadMore();
        }
    }
}
