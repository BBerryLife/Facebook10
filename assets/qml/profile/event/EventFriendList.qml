import bb.cascades 1.0
import "../../.."

Container {
    id: root
    
    property int count: 0
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }

	signal friendClicked(string uid)

	function clearFriends() {
	    root.count = 0;
	    root.removeAll();
	}

	function addFriend(uid) {
	    root.count++;
	    var friendImageView = friendComponent.createObject(root);
	    
	    friendImageView.uid = uid;
        friendImageView.friendClicked.connect(root.friendClicked);

        root.add(friendImageView);
	    return friendImageView;
	}

	attachedObjects: [
	    ComponentDefinition {
	        id: friendComponent
	        
	        EventFriendPicture {
                rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
	        }
	    },
        ConstantsManager { id: conMan }
	]
}