import bb.cascades 1.0
import "../controls"
import "../../constants.js" as Constants
import "../.."

CustomContainer {
    id: root

    attachedObjects: ConstantsManager { id: conMan }

    background: isClicked ? Color.create(Constants.LIST_CELL_BACKGROUND_HIGHLIGHT) : Color.Transparent
    horizontalAlignment: HorizontalAlignment.Fill
    
    topMargin: 0
    
    signal requestSelectedFocus
    
    onRequestSelectedFocus: {
        //This is a piece of the connection going from the Composer/ShareAttachmentContainer and the
        //individual list items that make it up. 
        //
        //See src/composer/AudienceCell.cpp constructor for full explanation
        if(audienceSelectedImageView.opacity == 1.0) {
            root.requestFocus();
        }
    }

    Container {
        id: topDivider

        preferredHeight: 1
        minHeight: 1
        maxHeight: 1

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Top

        background: Color.create(Constants.LIST_DIVIDER_COLOR)
    }

    Container {
        minHeight:       conMan.source.getPropertyByName("composerItemHeight")
        preferredHeight: conMan.source.getPropertyByName("composerItemHeight")
        maxHeight:       conMan.source.getPropertyByName("composerItemHeight")

        leftPadding: 25
        rightPadding: 25
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
            
        ImageView {
            id: audience
            objectName: "audienceImageView"
            
            imageSource: "asset:///images/composer/audience_friends.png"
            verticalAlignment: VerticalAlignment.Center
        }
        
        Label {
            id: audienceNameLabel
            objectName: "audienceNameLabel"
            text: "{Audience}"
            textStyle.color: root.isClicked ? Color.White : Color.create(Constants.DARK_DESCRIPTION_TEXT_COLOR)
            textStyle.fontWeight: FontWeight.W500
            verticalAlignment: VerticalAlignment.Center
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 8
       
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
        
        ImageView { objectName: "audienceSelectedImageView"
            id: audienceSelectedImageView
            verticalAlignment: VerticalAlignment.Center
            preferredWidth: conMan.source.getPropertyByName("defaultCheckmarkSize")
            preferredHeight: conMan.source.getPropertyByName("defaultCheckmarkSize")

            imageSource: "asset:///images/checkmark.png"
        }
    }
    
    Container {
        id: bottomDivider

        preferredHeight: 1
        minHeight: 1
        maxHeight: 1

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Top

        background: Color.create(Constants.LIST_DIVIDER_COLOR)
    }
}

