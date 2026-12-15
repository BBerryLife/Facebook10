import bb.cascades 1.0
import "../../constants.js" as Constants
import "../.."

Container {
    id: root

    property alias userLikes: likesSummary.userLikes
    property alias likesDescription: likesSummary.likesDescription
    
    property bool isLast: true

    property real containerWidth: dd.screenWidth
    
    signal likeClicked(bool isLiking);

    attachedObjects: [
	    ConstantsManager { id: conMan },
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
        },
        ImagePaintDefinition {
            id: back
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Fill_angora.amd"
        },
        ImagePaintDefinition {
            id: backLast
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Grey_Bottom_angora.amd"
        },
        ImagePaintDefinition {
            id: separator
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Separator_Top_angora.png"
        }
    ]
    
    background: isLast ? backLast.imagePaint : back.imagePaint
    horizontalAlignment: HorizontalAlignment.Fill
    
    minWidth: containerWidth
    preferredWidth: containerWidth
    maxWidth: containerWidth

    minHeight:       conMan.source.getPropertyByName("likesSummaryHeight") + (isLast ? 20 : 0)
    preferredHeight: conMan.source.getPropertyByName("likesSummaryHeight") + (isLast ? 20 : 0)
    maxHeight:       conMan.source.getPropertyByName("likesSummaryHeight") + (isLast ? 20 : 0)

    leftPadding: 20
    rightPadding: 20
    bottomPadding: isLast ? 20 : 0
    
    layout: DockLayout {
    }
    
    Container {
        preferredHeight: 2
        background: separator.imagePaint
        horizontalAlignment: HorizontalAlignment.Fill
    }
    
    Container {
        id: commentBackground
        
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        
        leftPadding: 20
        rightPadding: 20
        
        layout: DockLayout {
        }
        
        LikesSummary {
            id: likesSummary
            verticalAlignment: VerticalAlignment.Center
            onLikeClicked : {
                root.likeClicked(isLiking);
            }
        }
    }
}
