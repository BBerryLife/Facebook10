import bb.cascades 1.0

Container {
    id: pageHolder

    signal statusClicked
    signal photoClicked
    signal checkinClicked

	implicitLayoutAnimationsEnabled: false

    function addStandardPage() {
        var user = userComponent.createObject(pageHolder);

        user.statusClicked.connect(pageHolder.statusClicked);
        user.photoClicked.connect(pageHolder.photoClicked);
        user.checkinClicked.connect(pageHolder.checkinClicked);

        pageHolder.removeAll();
        pageHolder.add(user);
    }
    
    function addCommunityPage() {
        var page = pageComponent.createObject(pageHolder);
        
        pageHolder.removeAll();
        pageHolder.add(page);
    }
    
    attachedObjects: [
        ComponentDefinition {
            id: userComponent
            content: PageStandard {
                objectName: "page"
            }
        },
        ComponentDefinition {
            id: pageComponent
            content: PageCommunity {
                objectName: "page"
            }
        }
    ]
}
