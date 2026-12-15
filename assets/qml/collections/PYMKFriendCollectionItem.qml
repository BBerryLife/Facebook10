import bb.cascades 1.0
import "../controls"
import "../.."

Container { id: root
    property alias name: nameLabel.text
    property alias headline: headlineLabel.text 
    
    property bool isFriend: false
    
    signal friendClicked
    
    attachedObjects: ConstantsManager { id: conMan }
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    topPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
    
    minHeight:       conMan.source.getPropertyByName("defaultElaborateItemHeight")
    preferredHeight: conMan.source.getPropertyByName("defaultElaborateItemHeight")
    maxHeight:       conMan.source.getPropertyByName("defaultElaborateItemHeight")
    
    Container {
        leftPadding: 1
        rightPadding: 1
        topPadding: 1
        bottomPadding: 1
        
        background: Color.LightGray
        verticalAlignment: VerticalAlignment.Center
        rightMargin: 15
        
	    ImageView { id: aboutType
	        objectName: "friendImageView"
	        
	        verticalAlignment: VerticalAlignment.Center
	        
            minWidth:        conMan.source.getPropertyByName("defaultProfilePicSize")
            preferredWidth:  conMan.source.getPropertyByName("defaultProfilePicSize")
            maxWidth:        conMan.source.getPropertyByName("defaultProfilePicSize")
            minHeight:       conMan.source.getPropertyByName("defaultProfilePicSize")
            preferredHeight: conMan.source.getPropertyByName("defaultProfilePicSize")
            maxHeight:       conMan.source.getPropertyByName("defaultProfilePicSize")
	    }
    }
    
    Container {
        verticalAlignment: VerticalAlignment.Center
        
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1.0
        }
        
        Label {
            id: nameLabel
            
            text: "{name}"
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 7
            textStyle.fontWeight: FontWeight.W500
            
            bottomMargin: 0
        }
        
        Label {
            id: headlineLabel
            text: "{headline}"
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 6
            textStyle.color: Color.Gray
            textStyle.fontWeight: FontWeight.Normal
            
            visible: text.length > 0
            topMargin: 0
        }
    }
    
    CustomButton {
        verticalAlignment: VerticalAlignment.Center
        paddingLeft: 17
        paddingRight: 12
        
        visible: false
        
		bgNormal: "asset:///images/friends/FriendableCellFriendingButton.amd"
        bgPressed: "asset:///images/friends/FriendableCellFriendingButtonPressed.amd"
        
        imageSource: root.isFriend ? "asset:///images/friends/pymkFriendsIcon.png" : "asset:///images/friends/pymkAddFriendIcon.png"
	       
	    imageWidth: 55
	    imageHeight: 55
	    
	    onClicked: {
	        root.friendClicked();
	    }
	}
    
}
