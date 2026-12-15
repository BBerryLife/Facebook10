import bb.cascades 1.0

Container {
    id: sidebarContainer
    background: Color.create("#33384A")

    property bool topNavigationVisible: false
    property bool bottomNavigationVisible: false
    property alias searchEnabled: searchBar.searchEnabled
    property bool isDivebar: false
    property bool isOpen: false
    property bool searching: searchBar.searching

    signal searchModeChanged(bool searching)
    signal queryChanging(string query)
    signal settingsClicked()
    signal doneClicked()
    signal cancelClicked()
    signal backKeyClicked()
    signal setFocusToSettings()
    signal setFocusToDone()
    signal setNavigation();
    signal setNavigationDown();

    visible: isOpen
    function addSearchResultsList(view) {
        searchResults.removeAll();
        searchResults.add(view);
    }

    function clearSearching() {
         searchBar.searching = false;
    }

    function setNavigationFocus() {
        console.log("called sidebar::setNavigationFocus");
        isOpen =  true;
    }
    
    function resetNavigationFocus() {
        console.log("called sidebar::ResetNavigationFocus");
        isOpen = false;
    }
    
    function disableNavigation() {
        //When chat is turned off, make sure the Search bar can't be focused.
        //Also disable movement for the Settings (gear) icon as it should be the only
        //focusable thing on the Divebar
        compatibilityManager.setFocusable(searchBar, false);
        searchBar.disableChat();
    }
    
    function enableNavigation() {
        //When Chat is turned on, re-enable the disabled things above
        compatibilityManager.setFocusable(searchBar, true);
        searchBar.enableChat();
    }

    SidebarSearchBar {
        id: searchBar
        objectName: "searchbar"

        onSearchingChanged: {
            var searching = searchBar.searching;
            var mode = searching ? TouchPropagationMode.Full : TouchPropagationMode.None;
            overlay.touchPropagationMode = mode;
            overlay.opacity = searching ? 0.6 : 0.0;
            overlay.visible = searching;
            searchResults.visible = searchBar.text.trim() != "" && searching;
            if (!searching) {
                text = "";
            }
            sidebarContainer.searchModeChanged(searching)
        }

        onQueryChanging: {
            searchResults.visible = text.trim() != "" && searchBar.searching;
            sidebarContainer.queryChanging(text);
            sidebarContainer.setNavigation();
        }

        onSettingsClicked: sidebarContainer.settingsClicked();
        onDoneClicked: sidebarContainer.doneClicked();
        onCancelClicked: {
            sidebarContainer.cancelClicked();
            searchBar.setNavDown();
        }
        onCreationCompleted: {
            sidebarContainer.setNavigation();
        }
        onResetNavDown: {
            compatibilityManager.setNavigationDownAllowed(searchBar, false);
        }
        onSetNavDown: {
            compatibilityManager.setNavigationDownAllowed(searchBar, true);
        }
        
    }

    Container {
        layout : DockLayout { }
        ListView {
            inputRoute.primaryKeyTarget: false
            id: sidebarList
            objectName: "sidebarList"
            layout: StackListLayout {
                headerMode: ListHeaderMode.None
            }
            onEnabledChanged: {
                searchBar.allowFocus = enabled;
            }
            onTouch: {
                if (event.touchType == TouchType.Up) {
                    searchBar.loseFocus();
                    overlay.opacity = 0.0;
                    overlay.touchPropagationMode = TouchPropagationMode.None;
                }
            }
        }
        Container {
            attachedObjects: ImagePaintDefinition {
                property string l2r: "asset:///images/sidebar/shadow_l2r.png"
                property string r2l: "asset:///images/sidebar/shadow_r2l.png"
                id: shadow
                imageSource: isDivebar ? l2r : r2l
                repeatPattern: RepeatPattern.Y
            }
            minWidth: 3
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: isDivebar ? HorizontalAlignment.Left : HorizontalAlignment.Right
            background: shadow.imagePaint
        }

        Container {
            id: overlay
            touchPropagationMode: TouchPropagationMode.None
            opacity: 0.0
            background: Color.Black
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            visible: true
        }

        Container {
            id: searchResults
            visible: false
            onCreationCompleted: {
                compatibilityManager.setNavigationDownAllowed(searchResults,false);
            }
        }
    }
    
    onCreationCompleted: {
        setFocusToSettings.connect(searchBar.setFocusToSettings);
        setFocusToDone.connect(searchBar.setFocusToDone);
        compatibilityManager.setNavigationLeftAllowed(sidebarContainer, false)
        compatibilityManager.setNavigationRightAllowed(sidebarContainer, false)
        compatibilityManager.emitSignalOnBackKey(sidebarContainer);
    }
    
    onSetNavigation: {
        searchResults.visible = searchBar.text.trim() != "" && searchBar.searching;
        if(searchResults.visible) {
            compatibilityManager.setNavigationDownAllowed(searchBar, true);
            compatibilityManager.setNavigationDown(searchBar, searchResults);
        } else {
            compatibilityManager.setNavigationDownAllowed(searchBar, false);
        }
    }
    
    onSetNavigationDown: {
        compatibilityManager.setNavigationDownAllowed(searchBar, true);
    }
}
