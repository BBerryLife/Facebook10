import bb.cascades 1.0
import "../.."
import "../../constants.js" as Constants
import "../controls"

Container { id: root
    property bool userLikes: false
    property alias likesDescription: likesDescriptionLabel.text
    property bool canUserLike: false
    
    signal likeClicked(bool isLiking);
    
    attachedObjects: [
        TextStyleDefinition {
            id: likesTextStyle
            color: Color.Black
            fontWeight: FontWeight.Normal
            fontSize: FontSize.PointValue
            fontSizeValue: Constants.LIKES_DETAIL_FONT_SIZE
        },
        ConstantsManager { id: conMan }
    ]
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }

    minHeight: conMan.source.getPropertyByName("commentsBubbleLikeSummaryMinHeight")
    
    CustomButton { id: commentsSummaryLikeButton; objectName: "commentsSummaryLikeButton"
        visible: canUserLike
        
        verticalAlignment: VerticalAlignment.Center
        leftPadding:   conMan.source.getPropertyByName("defaultMediumPadding")
        rightPadding:  conMan.source.getPropertyByName("defaultMediumPadding")        
        topPadding:    conMan.source.getPropertyByName("defaultSmallPadding")
        bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
        rightMargin:   conMan.source.getPropertyByName("defaultSmallPadding")
        
        bgNormal: userLikes ? "asset:///images/comment/ufiservices_flyout_like_icon_pressed.png" :
                              "asset:///images/comment/ufiservices_flyout_like_icon.png"
        bgPressed: userLikes ? "asset:///images/comment/ufiservices_flyout_like_icon.png" :
                               "asset:///images/comment/ufiservices_flyout_like_icon_pressed.png"
                              
        imageWidth: conMan.source.getPropertyByName("commentsBubbleIconSize")
        imageHeight: conMan.source.getPropertyByName("commentsBubbleIconSize")
        
        onClicked: {
            userLikes = !userLikes;
            root.likeClicked(userLikes);
        }
    }
    
    Label {
        id: likesDescriptionLabel    
        objectName: "likesDescriptionLabel"        
        textStyle.base: likesTextStyle.style
        text: "32 people like this."
        multiline: true
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Fill
        leftMargin: conMan.source.getPropertyByName("defaultSmallPadding")
    }
}
