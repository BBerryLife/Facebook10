import bb.cascades 1.0

import "../navigation"
import "../.."
import "../divebar/"

Container {    
    attachedObjects: [
        ImagePaintDefinition {
            id: background
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/sidebar/search_background.png"
        },
        ConstantsManager { id: conMan },
        ComponentDefinition {
            id: divebarSettingButtonComponent
            DivebarChatSettingButton {
                id: settingsButton
                visible: !searchBar.searching
                verticalAlignment: VerticalAlignment.Fill
                rightPadding: 20
                
                signal setFocus();
                signal enableChat();
                signal disableChat();
                
                onSetFocus: {
                    console.log("Called SideBarSearchBar:: setfocus on settingsbutton" );
                    settingsButton.requestFocus();
                }
                
                onEnableChat: {
                    compatibilityManager.setNavigationDownAllowed(settingsButton, true);
                }
                
                onDisableChat: {
                    compatibilityManager.setNavigationDownAllowed(settingsButton, false);
                }
                
                onClicked: {
                    settingsClicked();
                }
                
                onCreationCompleted: {
                    compatibilityManager.setFocusable(settingsButton, true);
                }
            }
        },
        ComponentDefinition {
            id: doneButton
            BarButton {
                id: doneBarButton
                title: qsTrId("done")
                verticalAlignment: VerticalAlignment.Center
                visible: !searchBar.searching
                marginRight: 20

                textColor: Color.create(0.75, 0.77, 0.83)
                bgNormal: "asset:///images/sidebar/cancel_button.amd"
                bgPressed: "asset:///images/sidebar/cancel_button_pressed.amd"
                
                signal setFocus();
                
                onSetFocus: {
                    console.log("Called SideBarSearchBar:: setfocus on donebutton" );
                    doneBarButton.requestFocus();                    
                } 

                onClicked: {
                    doneClicked();
                }
                onCreationCompleted: {
                    compatibilityManager.setFocusable(doneBarButton, true);
                    compatibilityManager.setNavigationDownAllowed(doneBarButton, true);
                }
            }
        }
    ]

    function addChatSetttingButton() {
        rightSearchBarIconContainer.removeAll();
        var settingButtonComponent = divebarSettingButtonComponent.createObject();
        //Since the Settings (gear) icon is created dynamically, we need to connect
        //the various signals it needs to get after it has been created. In this case
        //it's accepting signals to request focus, and enable/disable downward movement
        //based on whether Chat is enabled or disabled
        setFocusToSettings.connect(settingButtonComponent.setFocus);
        enableChat.connect(settingButtonComponent.enableChat);
        disableChat.connect(settingButtonComponent.disableChat);
        rightSearchBarIconContainer.add(settingButtonComponent);
        searchType = 1;
    }

    function addDoneButton() {
        rightSearchBarIconContainer.removeAll();
        var doneComponent = doneButton.createObject()
        setFocusToDone.connect(doneComponent.setFocus);     
        rightSearchBarIconContainer.add(doneComponent);
        searchType = 2;
    }

    function gotoNonSearchView() {
        searchBar.searching = false;
        searchBar.cancelClicked();
    }

    id: searchBar

    property alias hintText: textField.hintText
    property alias text: textField.text
    property alias searchEnabled: textField.enabled
    property bool allowFocus: true
    property int searchType: 0 // 0=sidebar | 1=divebar | 2=favourites

    property bool searching : false

    signal queryChanging(string text)
    signal settingsClicked()
    signal doneClicked()
    signal cancelClicked()
    signal setFocusToSettings()
    signal setFocusToDone()
    signal enableChat()
    signal disableChat()
    signal resetNavDown()
    signal setNavDown()
    

    background: background.imagePaint

    minHeight:       conMan.source.getPropertyByName("navigationBarHeight")
    preferredHeight: conMan.source.getPropertyByName("navigationBarHeight")
    maxHeight:       conMan.source.getPropertyByName("navigationBarHeight")
    implicitLayoutAnimationsEnabled: false

    layout: StackLayout {
        orientation: LayoutOrientation.RightToLeft
    }
    
    onEnableChat: {
        compatibilityManager.setFocusable(textField, true);
    }
    
    onDisableChat: {
        compatibilityManager.setFocusable(textField, false);
    }

    BarButton {
        id: cancelButton
        title: qsTrId("cancel__title_for_generic_cancel_button")
        verticalAlignment: VerticalAlignment.Center
        visible: searchBar.searching

        marginLeft: 15
        marginRight: 30

        textColor: Color.create(0.75, 0.77, 0.83)
        bgNormal: "asset:///images/sidebar/cancel_button.amd"
        bgPressed: "asset:///images/sidebar/cancel_button_pressed.amd"

        onClicked: {
            searchBar.searching = false;
            searchBar.cancelClicked();
        }
    }

    Container {
        layout: DockLayout { }
        id: rightSearchBarIconContainer
        verticalAlignment: VerticalAlignment.Center
    }

    Container {
        leftPadding:  conMan.source.getPropertyByName("sidebarSearchBarTextFieldSideMargin")
        rightPadding: conMan.source.getPropertyByName("sidebarSearchBarTextFieldSideMargin")
        
        minHeight:       conMan.source.getPropertyByName("sidebarSearchBarTextFieldHeight")
        preferredHeight: conMan.source.getPropertyByName("sidebarSearchBarTextFieldHeight")
        maxHeight:       conMan.source.getPropertyByName("sidebarSearchBarTextFieldHeight")

        layout: DockLayout {}

        verticalAlignment: VerticalAlignment.Center
        implicitLayoutAnimationsEnabled: false

        ImageView { id: textFieldBackground
            imageSource: "asset:///images/sidebar/search_field_background.amd"
            verticalAlignment: VerticalAlignment.Fill
            implicitLayoutAnimationsEnabled: false
        }

        Container {
            verticalAlignment: VerticalAlignment.Center
            leftPadding: 15
            rightPadding: 15

            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }

            ImageView {
                imageSource: "asset:///images/sidebar/search_icon.png"
                verticalAlignment: VerticalAlignment.Center
                preferredWidth: conMan.source.getPropertyByName("sidebarSearchBarSearchIconWidth")
                preferredHeight: conMan.source.getPropertyByName("sidebarSearchBarSearchIconHeight")
                scalingMethod: ScalingMethod.Fill
                rightMargin: 0
            }

            TextField {
                id: textField
                leftMargin: 0

                hintText: searchType == 1 && !allowFocus ? qsTrId("tap_gear_to_turn_on_chat") : searchType == 2 ? qsTrId("search_to_add_favorites") : qsTrId("search__default_placeholder_text_for_sidebar_search_text_field")

                backgroundVisible: false
                focusHighlightEnabled: false
                focusPolicy: allowFocus ? FocusPolicy.Default : FocusPolicy.None
                enabled: false
                textStyle {
                    color : Color.LightGray
                    fontSize: FontSize.PointValue
                    fontSizeValue: conMan.source.getPropertyByName("sidebarSearchBarFontSizeValue")
                }
                onFocusedChanged: {
                    var validText = textField.text.trim().length > 0;
                    var newState = focused || validText;

                    if (searchBar.searching != newState && !searchBar.searching) {
                        searchBar.searching = newState;
                    }
                    
                    if(focused && (textField.text.trim() == "")) {
                        searchBar.resetNavDown();
                    }
                }

                onTextChanging: {
                    var validText = text.trim().length > 0;
                    var newState = textField.focused || validText;
                    if (searchBar.searching != newState) {
                        searchBar.searching = newState;
                    }

                    searchBar.queryChanging(text);
                }
            }

            attachedObjects: [
                LayoutUpdateHandler {
                    onLayoutFrameChanged: {
                        textFieldBackground.preferredWidth = layoutFrame.width;
                    }
                }
            ]
        }
    }
}
