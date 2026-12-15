import bb.cascades 1.0
import "../../../constants.js" as Constants
import "timeline.js" as Timeline
import "../../.."

Container {
    id: aboutInfoContainer
    
    property alias info1String: infoLabel1.text
    property string info1Type: ""
    property alias info2String: infoLabel2.text
    property string info2Type: ""
    property alias info3String: infoLabel3.text
    property string info3Type: ""
    
    onInfo1TypeChanged: {
        info1ImageView.imageSource = Timeline.getAboutIcon(info1Type);
    }

    onInfo2TypeChanged: {
        info2ImageView.imageSource = Timeline.getAboutIcon(info2Type);
    }

    onInfo3TypeChanged: {
        info3ImageView.imageSource = Timeline.getAboutIcon(info3Type);
    }

    horizontalAlignment: HorizontalAlignment.Fill

    layout: StackLayout {
    }

    attachedObjects: [
        ConstantsManager { id: conMan },
        TextStyleDefinition {
            id: headerLabelStyle
            fontWeight: FontWeight.W100
            color: Color.create(Constants.PROFILE_HEADER_FONT_COLOR)
            fontSize: FontSize.PointValue
            fontSizeValue: Constants.PROFILE_HEADER_FONT_SIZE
        }
    ]
    
    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        ImageView {
            id: info1ImageView
            visible: infoLabel1.visible
            
            minWidth: conMan.source.getPropertyByName("defaultMediumIconSize")
            maxWidth: conMan.source.getPropertyByName("defaultMediumIconSize")
            
            minHeight: conMan.source.getPropertyByName("defaultMediumIconSize")
            maxHeight: conMan.source.getPropertyByName("defaultMediumIconSize")
        
        	verticalAlignment: VerticalAlignment.Center
        	rightMargin: 0
        }
        
        Label {
            id: infoLabel1
            objectName: "infoLabel1"

            text: ""
            leftMargin: conMan.source.getPropertyByName("defaultXSmallPadding")
            bottomMargin: 0
            textStyle.base: headerLabelStyle.style
            
            visible: text.length > 0
            implicitLayoutAnimationsEnabled: false
        }
    }
    
    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }

        topMargin: conMan.source.getPropertyByName("defaultXSmallPadding")
        bottomMargin: 0

        ImageView {
            id: info2ImageView
            visible: infoLabel2.visible

            minWidth: conMan.source.getPropertyByName("defaultMediumIconSize")
            maxWidth: conMan.source.getPropertyByName("defaultMediumIconSize")

            minHeight: conMan.source.getPropertyByName("defaultMediumIconSize")
            maxHeight: conMan.source.getPropertyByName("defaultMediumIconSize")

            verticalAlignment: VerticalAlignment.Center
            rightMargin: 0
        }

        Label {
            id: infoLabel2
            objectName: "infoLabel2"
            
            leftMargin: conMan.source.getPropertyByName("defaultXSmallPadding")

            textStyle.base: headerLabelStyle.style
            visible: text.length > 0
            implicitLayoutAnimationsEnabled: false
        }
    }
    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }

        topMargin: conMan.source.getPropertyByName("defaultXSmallPadding")
        bottomMargin: 0

        ImageView {
            id: info3ImageView
            visible: infoLabel3.visible

            minWidth: conMan.source.getPropertyByName("defaultMediumIconSize")
            maxWidth: conMan.source.getPropertyByName("defaultMediumIconSize")

            minHeight: conMan.source.getPropertyByName("defaultMediumIconSize")
            maxHeight: conMan.source.getPropertyByName("defaultMediumIconSize")

            verticalAlignment: VerticalAlignment.Center
            rightMargin: 0
        }

        Label {
            id: infoLabel3
            objectName: "infoLabel3"
            
            leftMargin: conMan.source.getPropertyByName("defaultXSmallPadding")

            textStyle.base: headerLabelStyle.style
            visible: text.length > 0
            implicitLayoutAnimationsEnabled: false
        }
    }
}
