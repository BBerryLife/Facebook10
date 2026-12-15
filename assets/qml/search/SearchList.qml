import bb.cascades 1.0
import "../navigation"
import "../.."

Container {
    id : root
    
    property alias searchBarVisible: searchBar.visible
    
    signal done
    signal cancelled
    signal queryChanging(string query)
    signal menuKeyClicked
    
    function addList(control) {
        content.add(control);
    }
    
    function focusSearchBar() {
        searchBar.focusTextField();
    }
    
    property variant navigationLeftModal : BarButton {
        title : qsTrId("cancel_title_for_generic_cancel_button_1")
        onClicked: {
            root.cancelled();
        }
    }
    
    property variant navigationRightModal : BarButton {
        title : qsTrId("done__title_for_generic_done_button_that_dismisses_a_view_this_needs_to_be_a_short_string_to_avoid_truncation")
        onClicked: {
            root.done();
        }
    }
    
    property variant navigationCenterModal: BarTitle {
        id: title
        text: qsTrId("with")
    }
    
    layout: DockLayout {
    }
    
    background: Color.White
    
    Container {
        id: content
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        background: Color.White
        
        SearchBar {
            id: searchBar
            visible: false
            queryHintText: qsTrId("search__placeholder_in_search_bar")
            textFieldInputFlags: TextInputFlag.PredictionOff | TextInputFlag.SpellCheckOff | TextInputFlag.AutoCorrectionOff | TextInputFlag.WordSubstitutionOff
            
            onQueryChanging: {
                root.queryChanging(text);
            }

            onMenuKeyClicked: {
                console.log("SearchList.searchBar: Menu hardkey pressed")
                root.menuKeyClicked();
            }
        }
    }
}
