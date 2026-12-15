import bb.cascades 1.0
import "../../.."

Container {
    id: root
    
    property int goingCount: 1
    property int maybeCount: 1
    property int invitedCount: 1
    
    signal sectionClicked(int index)
    
    attachedObjects: [
        ImagePaintDefinition {
            id: top
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Top_angora.amd"
        },
        ImagePaintDefinition {
            id: bottom
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Grey_Bottom_angora.amd"
        },
        ImagePaintDefinition {
            id: separator
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Separator_Top_angora.png"
        },
        ConstantsManager { id: conMan }
    ]
    
    Container {
        horizontalAlignment: HorizontalAlignment.Fill

        topPadding: conMan.source.getPropertyByName("defaultLargePadding")
        background: top.imagePaint

        Container {
            background: bottom.imagePaint
            horizontalAlignment: HorizontalAlignment.Fill
            layout: DockLayout {}
            leftPadding: conMan.source.getPropertyByName("defaultXLargePadding")
            rightPadding: conMan.source.getPropertyByName("defaultXLargePadding")
            bottomPadding: conMan.source.getPropertyByName("defaultXLargePadding")

            Container {
                EventGuestListSection {
                    id: goingContainer
                    
                    count: root.goingCount
                    visible: count > 0
                    header: qsTrId("going")
                    friendListObjectName: "goingFriendList"
                    
                    onSectionClicked: {
                        root.sectionClicked(0);
                    }
                }
                Container {
                    background: separator.imagePaint
                    horizontalAlignment: HorizontalAlignment.Fill
                    minHeight: 2
                    preferredHeight: 2
                    maxHeight: 2
                    topMargin: conMan.source.getPropertyByName("defaultMediumPadding")
                    bottomMargin: conMan.source.getPropertyByName("defaultSmallPadding")
                    visible: goingContainer.visible && maybeContainer.visible
                }
                EventGuestListSection {
                    id: maybeContainer
                    
                    count: root.maybeCount
                    visible: count > 0
                    header: qsTrId("maybe")
                    friendListObjectName: "maybeFriendList"
                    
                    onSectionClicked: {
                        root.sectionClicked(1);
                    }
                }
                Container {
                    background: separator.imagePaint
                    horizontalAlignment: HorizontalAlignment.Fill
                    minHeight: 2
                    preferredHeight: 2
                    maxHeight: 2
                    topMargin: conMan.source.getPropertyByName("defaultMediumPadding")
                    bottomMargin: conMan.source.getPropertyByName("defaultSmallPadding")
                    visible: invitedContainer.visible
                }
                EventGuestListSection {
                    id: invitedContainer
                    
                    count: root.invitedCount
                    visible: count > 0
                    header: qsTrId("invited")
                    friendListObjectName: "invitedFriendList"
                    
                    onSectionClicked: {
                        root.sectionClicked(2);
                    }
                }
            }
            onCreationCompleted: {
                compatibilityManager.setFocusable(goingContainer, true);
                compatibilityManager.setFocusable(maybeContainer, true);
                compatibilityManager.setFocusable(invitedContainer, true);
            }
        }
    }
}
