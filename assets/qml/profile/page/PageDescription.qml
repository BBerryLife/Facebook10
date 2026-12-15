import bb.cascades 1.0
import "../../../constants.js" as Constants

Container {
    id: pageDescription

    horizontalAlignment: HorizontalAlignment.Fill
    property alias description: descriptionText.text
    
//    onCreationCompleted: {
//        description = "This is some kind of description for this page description. ASHSKDf ASKJHF SKDJHF sDKFJ HSKDJFh kajshf "
//    }
    
    attachedObjects: [
        ImagePaintDefinition {
            id: top
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Top_angora.amd"
        },
        ImagePaintDefinition {
            id: bottom
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Grey_Bottom_angora.amd"
        },
        ImagePaintDefinition {
            id: separator
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Separator_Top_angora.png"
        }
    ]
    
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        
        topPadding: 30
        background: top.imagePaint
        
        Container {
        	background: bottom.imagePaint
            horizontalAlignment: HorizontalAlignment.Fill
            layout: DockLayout {
            }
            leftPadding: 40
            rightPadding: 40
            bottomPadding: 35
    
            Container {
                Label {
                    id: descriptionText
                    textStyle {
                        fontSize: FontSize.PointValue
                        fontSizeValue: 7
                        color: Color.create(Constants.PAGE_DESCRIPTION_TEXT_COLOR)
                    }
                    multiline: true
                    topMargin: 2
                }
            }
        }
    }
}
