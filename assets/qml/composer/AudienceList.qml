import bb.cascades 1.0

Container {
    id: root
    
    signal backKeyClicked();
    
    onCreationCompleted: {
        compatibilityManager.emitSignalOnBackKey(root);
    }
    ListView {
        id: listView
        objectName: "listView"
        
        function listOpened() {
            //In this audience list the items go as follows:
            //Audience [Header] - index 0
            //Public [Item] - index 1
            //Friends [Item] - index 2, etc
            //The way the scroll works is that scrollToItem
            //attempts to put the selected index at the top of your screen.
            //As a result, without this check, every time you open the Audience
            //List the 'Audience' header will be scrolled out of view. This
            //check causes the list not to scroll down if one of 'Public'
            //or 'Friends' is selected so that the Audience header can be shown
            //at least some of the time.
            
            //reset the list view position to the top to allow for the two cases mentioned above
            listView.scrollToPosition(ScrollPosition.Beginning, ScrollAnimation.None);
            if(selected() != 1 && selected() != 2) {
                listView.scrollToItem(selected(), ScrollAnimation.None);
            }
        }
    }
}
