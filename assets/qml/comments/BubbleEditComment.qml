import bb.cascades 1.0
import "../../constants.js" as Constants
import "../feed"
import "../.."
import ".."

Container {
    id: root
    
    property bool transparentBackground: true
    
    function addFriendsView(friendsView) {
        friendsContainer.removeAll();
        friendsContainer.add(friendsView)
    }
    
    Container {
        id: editCommentContainer
        topPadding: conMan.source.getPropertyByName("defaultSmallPadding")

        WriteCommentContainer {
            objectName: "writeCommentContainer"
            
            transparentBackground: root.transparentBackground
        }
        onCreationCompleted: {
            compatibilityManager.setNavigationLeftAllowed(editCommentContainer,false);
        }
    }
    
    Container {
        id: divider
        
        preferredHeight: 1
        minHeight: 1
        maxHeight: 1
        
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Bottom
        
        background: Color.create(Constants.LIST_DIVIDER_COLOR)
    }
    
    Container {
        id: friendsContainer
    }
    
    attachedObjects: [
        ConstantsManager { id: conMan }
    ]
}
