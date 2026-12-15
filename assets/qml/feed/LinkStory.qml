import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../../constants.js" as Constants
import "../.."

Container { id: root
    objectName: "linkContainer"
    property alias name: linkNameLabel.text
    property alias caption: linkCaptionLabel.text
    property alias imageSource: linkImageView.imageSource
    property string a11yName: qsTrId("linkstory_link_screenreader_name") + linkNameLabel.text + "," + linkCaptionLabel.text
    property string a11yDescription: ""
    
    property alias tapHandler: tapHandler

    signal linkClicked    
    
    function reset() {}
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        ImagePaintDefinition {
            id: back
            imageSource: "asset:///images/feed/newsfeed_Subattachment_Background_angora.amd"
        },
        A11yLoader { id: a11yLoader }
    ]
    
    onCreationCompleted: {
        if (root.accessibility !== undefined) {
            root.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11yCustomContainer.qml", root);
        }
        compatibilityManager.setFocusable(root, true)
    }

    background: back.imagePaint
    horizontalAlignment: HorizontalAlignment.Fill
    
    layout: DockLayout {
    }
    
    gestureHandlers: TapHandler {
        id: tapHandler
        onTapped: root.linkClicked();
    }
    
    leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    topPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        
    Container { id: linkOuterContainer

        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        ImageView { id: linkImageView; objectName: "linkImageView"
            horizontalAlignment: HorizontalAlignment.Left
            minWidth:        conMan.source.getPropertyByName("linkStoryPhotoSize")
            preferredWidth:  conMan.source.getPropertyByName("linkStoryPhotoSize")
            maxWidth:        conMan.source.getPropertyByName("linkStoryPhotoSize")
            minHeight:       conMan.source.getPropertyByName("linkStoryPhotoSize")
            preferredHeight: conMan.source.getPropertyByName("linkStoryPhotoSize")
            maxHeight:       conMan.source.getPropertyByName("linkStoryPhotoSize")
        
            imageSource: "asset:///images/photoSquareHuge.png"
            scalingMethod: ScalingMethod.AspectFill
            loadEffect: ImageViewLoadEffect.None        
            implicitLayoutAnimationsEnabled: false
        }
        
        Container {
            leftMargin: conMan.source.getPropertyByName("defaultMediumPadding")
            horizontalAlignment: HorizontalAlignment.Fill
        
            Label {
                id: linkNameLabel
                text: "{Name}"

				multiline: true
                autoSize.maxLineCount: 2
                
                horizontalAlignment: HorizontalAlignment.Fill
                bottomMargin: conMan.source.getPropertyByName("defaultXSmallPadding")
        
                textStyle {
                    fontSize: FontSize.PointValue
                    fontSizeValue: 6
                    color: Color.Black
                    fontWeight: FontWeight.W500
                }
            }
        
            Label {
                id: linkCaptionLabel
                text: "{Caption}"
                
                horizontalAlignment: HorizontalAlignment.Fill
                content.flags: TextContentFlag.Emoticons
                textStyle.color: Color.DarkGray
                textStyle.fontWeight: FontWeight.Normal
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 6
                
                topMargin: 0
            }
        }
    }
}
