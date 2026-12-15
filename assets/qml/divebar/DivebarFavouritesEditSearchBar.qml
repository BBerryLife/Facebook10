import bb.cascades 1.0

import "../navigation"
import "../.."


Container {
    attachedObjects: [
        ImagePaintDefinition {
            id: background
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/sidebar/search_background.png"
        },
        ConstantsManager { id: conMan }
    ]
    
    id: searchBar
    
    property alias hintText: textField.hintText
    property alias text: textField.text
    property alias searchEnabled: textField.enabled
    property bool settingsIconVisible: settingsButton.visible
    property bool allowFocus: true
    
    property bool searching : false
    
    signal queryChanging(string text)
    signal settingsClicked()
    
    background: background.imagePaint
    
    minHeight: conMan.source.getPropertyByName("sidebarItemHeight")
    maxHeight: conMan.source.getPropertyByName("sidebarItemHeight")
    
    layout: StackLayout {
        orientation: LayoutOrientation.RightToLeft
    }
    
    BarButton {
        id: cancelButton
        title: qsTrId("cancel");//cancel__title_for_generic_cancel_button")
        verticalAlignment: VerticalAlignment.Center
        visible: true //searchBar.searching
        marginLeft: 15
        marginRight: 20
        
        textColor: Color.create(0.75, 0.77, 0.83)
        bgNormal: "asset:///images/sidebar/cancel_button.amd"
        bgPressed: "asset:///images/sidebar/cancel_button_pressed.amd"
        
        onClicked: {
            searchBar.searching = false;
        }
    }
    
    
    
    Container {
        leftPadding: 15
        rightPadding: 15
        maxHeight: 110
        
        layout: DockLayout {
        }
        
        verticalAlignment: VerticalAlignment.Center
        
        ImageView {
            id: textFieldBackground
            imageSource: "asset:///images/sidebar/search_field_background.amd"
            verticalAlignment: VerticalAlignment.Center
        }
        
        Container {
            leftPadding: 15
            rightPadding: 15
            
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            
            ImageView {
                imageSource: "asset:///images/sidebar/search_icon.png"
                verticalAlignment: VerticalAlignment.Center
                rightMargin: 0
            }
            
            TextField {
                id: textField
                leftMargin: 0
                
                hintText: settingsIconVisible && !allowFocus ? qsTrId("tap_gear_to_turn_on_chat") : qsTrId("search__default_placeholder_text_for_sidebar_search_text_field")
                
                backgroundVisible: false
                focusHighlightEnabled: false
                focusPolicy: allowFocus ? FocusPolicy.Default : FocusPolicy.None
                enabled: false
                textStyle {
                    color : Color.LightGray
                    fontSize: FontSize.PointValue
                    fontSizeValue: 7
                }
                onFocusedChanged: {
                    var validText = textField.text.trim().length > 0;
                    var newState = focused || validText;
                    
                    if (searchBar.searching != newState) {
                        searchBar.searching = newState;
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
                        textFieldBackground.preferredHeight = 70;
                    }
                }
            ]
        }
    }
}


