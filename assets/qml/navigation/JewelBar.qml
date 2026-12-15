import bb.cascades 1.0
import "../controls"
import "../.."

NavigationBar {
    id: bar
    
    signal sidebarButtonClicked
    signal divebarButtonClicked
    signal friendRequestButtonClicked
    signal messagesButtonClicked
    signal notificationsButtonClicked
    signal backKeyClicked
    signal resetDivebarFocus
    
    property alias messageCount: messageJewel.count
    property alias friendCount: friendJewel.count
    property alias notificationCount: notificationJewel.count
    
    property alias friends: friendJewel
    property alias messages: messageJewel
    property alias notifications: notificationJewel
    
    property bool allowActive: false
    property bool active: false
                            
    function clear() {
        active = false;
        friendJewel.highlighted  = false;
        messageJewel.highlighted = false;
        notificationJewel.highlighted = false;
    }

    function resetSidebarFocus() {
        compatibilityManager.setLocallyFocused(sidebarButton, true);
    }
    
    /**
     * When the Back Key is pressed, we need to treat it the same way as a
     * touch to close the jewel properly. So, we do that by determining which
     * jewel is currently open, and then sending a clicked signal so that the
     * jewel is properly closed. Then on top of that, we handle some additional
     * functionality that comes with the back key.
     */
    function handleBackKeyPress() {
        console.log("JewelBar, handleBackKeyPress(): ", "Back hardkey pressed");
        if(active) {
            if(friendJewel.highlighted) {
                bar.friendRequestButtonClicked();
            } else if(messageJewel.highlighted) {
                bar.messagesButtonClicked();
            } else if(notificationJewel.highlighted) {
                bar.notificationsButtonClicked();
            }
        }
    }

    attachedObjects: ConstantsManager { id: conMan }
    
    navigationLeft : Jewel { id: sidebarButton
        objectName: "sidebarButton"
        a11yName: qsTrId("sidebar_button_screenreader_name")
        width: 0

        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Left

		onSource: "asset:///images/navigation/bar_button_launcher_highlighted.png"
		offSource: "asset:///images/navigation/bar_button_launcher.png"

        iconSize: conMan.source.getPropertyByName("jewelSidebarIconSize")
		
        onClicked: {
            sidebarButton.highlighted = false;
            bar.sidebarButtonClicked();
        }
        
        onBackKeyClicked: {
            bar.backKeyClicked();
        }

        attachedObjects: [
            LayoutUpdateHandler {
                onLayoutFrameChanged: {
                    if (bar.minWidth < layoutFrame.width) {
                        // bar.minWidth is used to determine sidebar width in FBNavigationPage.qml
                        // the magic numbers are just here to make sure the hamburger
                        // is not too cramped by the opened sidebar
                        bar.minWidth = conMan.source.getPropertyByName("jewelSidebarIconSize") * 1.167 + (leftPadding * 2) + (bar.leftPadding * 2);
                    }
                }
            }
        ]
    }
    
    navigationCenter : Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        clipContentToBounds: false
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Center
        
        Jewel {
            id: friendJewel
            objectName: "friendJewel"
            a11yName: qsTrId("friend_button_screenreader_name")

            onSource: "asset:///images/navigation/jewel_friends_on.png"
            offSource: "asset:///images/navigation/jewel_friends_off.png"
            
            iconSize: conMan.source.getPropertyByName("jewelIconSize")
            sidePadding: 0
            badgeTranslationY: conMan.source.getPropertyByName("jewelBadgeTranslationY")

            allowActive: bar.allowActive

            onClicked: {
                bar.active = highlighted
                messageJewel.highlighted = false;
                notificationJewel.highlighted = false;
                bar.friendRequestButtonClicked();
            }
            
            onBackKeyClicked: {
                bar.backKeyClicked();
            }
        }
        
        Jewel { id: messageJewel
            objectName: "messageJewel"
            a11yName: qsTrId("message_button_screenreader_name")

            onSource: "asset:///images/navigation/jewel_messages_on.png"
            offSource: "asset:///images/navigation/jewel_messages_off.png"
            
            iconSize: conMan.source.getPropertyByName("jewelIconSize")
            sidePadding: 0
            badgeTranslationY: conMan.source.getPropertyByName("jewelBadgeTranslationY")
            
            rightMargin: conMan.source.getPropertyByName("jewelIconsGap")
            leftMargin:  conMan.source.getPropertyByName("jewelIconsGap")

            allowActive: bar.allowActive

            onClicked: {
                bar.active = highlighted
                friendJewel.highlighted = false;
                notificationJewel.highlighted = false;
                bar.messagesButtonClicked();
            }
            
            onBackKeyClicked: {
                bar.backKeyClicked();
            }
        }
        
        Jewel {
            id: notificationJewel
            objectName: "notificationJewel"
            a11yName: qsTrId("notification_button_screenreader_name")

            onSource: "asset:///images/navigation/jewel_notifications_on.png"
            offSource: "asset:///images/navigation/jewel_notifications_off.png"

            iconSize: conMan.source.getPropertyByName("jewelIconSize")
            sidePadding: 0
            badgeTranslationY: conMan.source.getPropertyByName("jewelBadgeTranslationY")

            allowActive: bar.allowActive

            onClicked: {
                bar.active = highlighted
                friendJewel.highlighted = false;
                messageJewel.highlighted = false;
                bar.notificationsButtonClicked();   
            }
            
            onBackKeyClicked: {
                bar.backKeyClicked();
            }
        }
    }
    
    onCreationCompleted: {
        // We just do this to preview the container this
        // will just set the default items we applied above
        populateNavigation(bar);
    }
}

