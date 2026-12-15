import bb.cascades 1.0

import "navigation"
import "controls"
import "sidebar"
import ".."

Page {
    id: root
    
    attachedObjects: [
        DisplayDimensions {
            id: dd
        },
        ConstantsManager {
            id: conMan
        },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
        },
        ComponentDefinition {
            id: sidebarDefinition
            content: Sidebar {}
        }
    ]
    
    property alias contentBackground: content.background

    property alias allowActive: jewelBar.allowActive
    property alias active : jewelBar.active
    property alias messageCount: jewelBar.messageCount
    property alias friendCount: jewelBar.friendCount
    property alias notificationCount: jewelBar.notificationCount
    
    property variant sidebar: null
    property variant divebar: null
    property bool sidebarOpen: false
    property bool divebarOpen: false
    
    property real containerWidth: dd.screenWidth
    
    signal sidebarVisibilityChanged(bool visible)
    signal divebarVisibilityChanged(bool visible)
    
    signal sidebarButtonClicked
    signal divebarButtonClicked
    signal friendRequestButtonClicked
    signal messagesButtonClicked
    signal notificationsButtonClicked
    signal composeMessageButtonClicked;
    signal backKeyClicked

    //In general, the default focus should be on the Sidebar button
    function setDefaultFocus() {
        jewelBar.resetSidebarFocus();
    }
    
    //But when closing the divebar, it should go to the Divebar button
    function setDivebarFocus() {
        jewelBar.resetDivebarFocus();
    }
    
    function setSidebar(sidebar) {
        root.sidebar = sidebar;
        sidebarContainer.visible = false;
        sidebarContainer.removeAll();
        sidebarContainer.add(root.sidebar);
        if (root.sidebar) {
            root.sidebar.searchEnabled = false;
            setDefaultFocus();
        }
    }
    
    function setDivebar(divebar) {
        root.divebar = divebar;
        divebarContainer.visible = false;
        divebarContainer.removeAll();
        divebarContainer.add(root.divebar);
        if (root.divebar) root.divebar.searchEnabled = false;
    }
    
    function makeSidebarVisible() {
        sidebarContainer.visible = true;
    }
    
    function makeSidebarInvisible() {
        sidebarContainer.visible = false;
    }
    
    function makeDivebarVisible() {
        divebarContainer.visible = true;
        divebar.horizontalAlignment = HorizontalAlignment.Right;
    }
    
    function makeDivebarInvisible() {
        divebarContainer.visible = false;
    }

    function setSidebarVisibility(visible, full) {
        middle.tracking = false;
        sidebarOpen = visible;
        if (visible) {
            makeSidebarVisible();
            makeDivebarInvisible();
            middle.translationX = full ? dd.screenWidth : dd.screenWidth - jewelBar.minWidth;
            sidebarContainer.maxWidth = full ? dd.screenWidth : dd.screenWidth - jewelBar.minWidth;
            
            content.touchPropagationMode = TouchPropagationMode.None;
        } else {
            middle.translationX = 0;
            content.touchPropagationMode = TouchPropagationMode.Full;
            sidebarContainer.maxWidth = dd.screenWidth - jewelBar.minWidth;
        }
        if (sidebar) sidebar.searchEnabled = visible;
        root.sidebarVisibilityChanged(visible);   
    }
    
    function setDivebarVisibility(visible, full) {
        middle.tracking = false;
        divebarOpen = visible;
        if (visible) {
            makeDivebarVisible();
            makeSidebarInvisible();
            middle.translationX = full ? -dd.screenWidth : -dd.screenWidth + jewelBar.minWidth;
            divebarContainer.maxWidth = full ? dd.screenWidth : dd.screenWidth - jewelBar.minWidth;
            
            content.touchPropagationMode = TouchPropagationMode.None;
        } else {
            middle.translationX = 0;
            content.touchPropagationMode = TouchPropagationMode.Full;
            divebarContainer.maxWidth = dd.screenWidth - jewelBar.minWidth;
        }
        if (divebar) divebar.searchEnabled = visible;
        root.divebarVisibilityChanged(visible);
    }
    
    function setNestedContent(container) {
        content.removeAll();
        content.add(container);
        jewelBar.populateNavigation(container);
    }
    
    function setNavigationRight(control) {
        jewelBar.setNavigationRight(control);
    }
    
    function setNavigationLeft(control) {
        jewelBar.setNavigationLeft(control);
    }
    
    function setNavigationCenter(control) {
        jewelBar.setNavigationCenter(control);
    }
    
    function setTopNavigationVisibility(visible) {
        jewelBar.visible = visible;
    }
    
    function setBottomNavigationVisibility(visible) {
        //TODO: Implement...
    }
    function setBadgeFriendRequestsCount(friendRequestBadgeCount){
        friendCount = friendRequestBadgeCount;   
    }
    
    function setBadgeMessagesCount(messageBadgeCount){
        messageCount = messageBadgeCount;
    }
    
    function setBadgeNotificationsCount(notificationBadgeCount){
        notificationCount = notificationBadgeCount;
    }
    
    function setBubbleContainer(container){
       bubble.setContainer(container);
    }
    
    function showComposeMessageButton() {
        bubble.showComposeMessageButton(jewelBar);
    }
    
    function hideComposeMessageButton() {
        bubble.hideComposeMessageButton(jewelBar);
    }
    
    function testLookAndFeel() {
        //testSidebarLookAndFeel();
        testDivebarLookAndFeel();
    }
    
    function testSidebarLookAndFeel() {
        middle.translationX = 600;
        
        if (!sidebarDefinition.hasErrors()) {
            setSidebar(sidebarDefinition.createObject(sidebarContainer));
        } else {
            console.log("Problem loading sidebarDefinition: " + sidebarDefinition.errorMessage());
        }
        makeSidebarVisible();
    }
    
    function testDivebarLookAndFeel() {
        console.log("FBNavigationPage testDivebarLookAndFeel");
        middle.translationX = -600;
        
        if (!sidebarDefinition.hasErrors()) {
            setDivebar(sidebarDefinition.createObject(divebarContainer));
        } else {
            console.log("Problem loading sidebarDefinition: " + sidebarDefinition.errorMessage());
        }
        makeDivebarVisible();
    }
    
    function resetFriendsFocus() {
        compatibilityManager.setLocallyFocused(jewelBar.friends, true);
    }
    
    function resetThreadsFocus() {
        compatibilityManager.setLocallyFocused(jewelBar.messages, true);
    }
    
    function resetNotificationsFocus() {
        compatibilityManager.setLocallyFocused(jewelBar.notifications, true);
    }
    
    onCreationCompleted: {
        //testLookAndFeel();
    }
    
    Container {
        layout: DockLayout  {
        }
        
        background: Color.create("#33384A")
        
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        
        Container { id: sidebarContainer
            visible : false
            layout: DockLayout {}
            
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Left
            
            preferredWidth: dd.screenWidth
            maxWidth: dd.screenWidth - jewelBar.minWidth
            
            onMaxWidthChanged: {
                Qt.sideBarWidth = maxWidth
            }
            
        }
        
        Container { id: divebarContainer
        	visible: false
            layout: DockLayout {}
            
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Right
        
	        preferredWidth: dd.screenWidth
	        maxWidth: dd.screenWidth - jewelBar.minWidth
	        
            onMaxWidthChanged: {
                Qt.sideBarWidth = maxWidth
            }
        
        }
        
        ShiftContainer { id : middle
            property bool fromJewelBar: false
            
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            preferredWidth: dd.screenWidth

            maxPosition: dd.screenWidth - jewelBar.minWidth;
            minPosition: -dd.screenWidth + jewelBar.minWidth; 
            
            onSettledToCenter: {
                root.setSidebarVisibility(false);
                root.setDivebarVisibility(false);
            }
            gestureHandlers: TapHandler {
                onTapped: {
                    if ((sidebarOpen || divebarOpen) && !middle.fromJewelBar) {
                        root.setSidebarVisibility(false);
                        root.setDivebarVisibility(false);
                    }
                }
            }
            
            JewelBar { id: jewelBar
            	objectName: "jewelBar"
            	
                modal: false

                gestureHandlers: TapHandler {
                    onTapped: {
                        middle.fromJewelBar = true;
                    }
                }

                onSidebarButtonClicked: {
                    if (allowActive) {
                        root.sidebarButtonClicked();
                        jewelBar.clear();
                        popOver.visible = false;
                    }
                }
                
                onFriendRequestButtonClicked: {
                    root.friendRequestButtonClicked();
                    bubble.arrowOffset = -conMan.source.getPropertyByName("bubbleArrowOffset");
                    bubble.title = qsTrId("friend_requests__title_of_the_friend_request_popover");
                }
                
                onMessagesButtonClicked: {
                    root.messagesButtonClicked();
                    bubble.arrowOffset = 0;
                    bubble.title = qsTrId("messages__thread_list_title_title_of_inbox_screen");
                }
                
                onNotificationsButtonClicked: {
                    root.notificationsButtonClicked();
                    bubble.arrowOffset = conMan.source.getPropertyByName("bubbleArrowOffset");
                    bubble.title = qsTrId("notifications");
                }
                
                onDivebarButtonClicked: {
                    if (allowActive) {
                        root.divebarButtonClicked();
                        jewelBar.clear();
                        popOver.visible = false;
                    }
                }
                
                /*
                 * we now handle the back key for each jewel separately, just by closing/opening
                 * the bubble by causing the active to be false was missing a lot of logic in actually
                 * 'closing' the bubbles. So to go around this, the jewels now close though the same
                 * logic as when they're opened (see the on---ButtonClicked signals above). 
                 * This is determined by which jewel is currently highlighted (becuase the focused
                 * jewel may not necessarily be the jewel that is currently open. 
                 * 
                 * But,there is still some additional logic here to register that it's a BackKey press.
                 * on BackKey, if the jewel is open, close it and clear the highlight
                 * if there are no jewels open, we need to send the back key to FBNavigationController,
                 * which will minimize the app
                 */
                onBackKeyClicked: {
                    console.log("FBNavigationPage, middle.jewelBar: ", "Back hardkey pressed");
                    jewelBar.handleBackKeyPress();
                    if(active) {
                        popOver.visible = false;
                        jewelBar.clear();
                    } else {
                        root.backKeyClicked();
                    }
                }
                
                onActiveChanged: {
                    popOver.visible = active;  
                    if (!active){
                        jewelBar.clear();
                        compatibilityManager.resetNavigationDown(jewelBar);
                        compatibilityManager.resetNavigationUp(popOver);
                    } else {
                        compatibilityManager.setNavigationUp(popOver, jewelBar);
                    }
                }
                
                onHeightChanged: {
                    Qt.navigationHeight = height;
                }
                
            }

            Container { id: content
            
                clipContentToBounds: false
                
                layout: DockLayout {
                }

                background: Color.White
                
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1.0
                }
            }
        }
        
        Container { id: popOver
            
            verticalAlignment: VerticalAlignment.Fill
            translationY: conMan.source.getPropertyByName("bubbleOffsetTop")
            
            preferredWidth: root.containerWidth
            bottomPadding: conMan.source.getPropertyByName("bubbleBottomPadding")
            
            visible: false
            
            layout: DockLayout {
            }
            
            touchPropagationMode: TouchPropagationMode.PassThrough
            Bubble { id: bubble
                bottomPadding: conMan.source.getPropertyByName("bubblePadding")
                rightPadding: conMan.source.getPropertyByName("bubblePadding")
                leftPadding: conMan.source.getPropertyByName("bubblePadding")
                
                onComposeMessageButtonClicked: {
                    root.composeMessageButtonClicked();
                }
                
                /*
                 * We now also handle the back key from the bubble itself (if the focus is inside)
                 * By using the offset the arrow's at, we can 'determine' which bubble is open
                 * And so now when closing the bubble, we can reset the focus to the jewel
                 * that was opened previously (rather than having to reset it to a default location
                 * like the sidebar
                 */
                onBackKeyClicked: {
                    console.log("FBNavigationPage, popOver.bubble: ", "Back hardkey pressed");
                    if(arrowOffset < 0) {
                        root.friendRequestButtonClicked();
                        compatibilityManager.setLocallyFocused(jewelBar.friends, true);
                    } else if(arrowOffset == 0) {
                        root.messagesButtonClicked();
                        compatibilityManager.setLocallyFocused(jewelBar.messages, true);
                    } else {
                        root.notificationsButtonClicked();
                        compatibilityManager.setLocallyFocused(jewelBar.notifications, true);
                    }
                    popOver.visible = false;
                    jewelBar.clear();
                }
            }
        }
        onTouchCapture: {
            middle.fromJewelBar = false;
        }
    }
}
