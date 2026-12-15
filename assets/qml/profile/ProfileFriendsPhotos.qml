import bb.cascades 1.0

Container {
    id: root
    objectName: "friendsPhotos"
    
    property int photoSize: 60
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }

    function addFriend(item) {
        root.add(item);
    }
}
