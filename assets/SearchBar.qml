import bb.cascades 1.0
import "constants.js" as Constants

Container {
    id: root
    
    property alias queryHintText: searchBarQueryTextField.hintText
    property alias backgroundVisible: searchBarQueryTextField.backgroundVisible
    property alias text: searchBarQueryTextField.text
    property int textFieldInputFlags

    signal fieldFocusedChanged(bool focused);
    signal queryChanging(string query);
    signal menuKeyClicked
    
    function focusTextField() {
        searchBarQueryTextField.requestFocus();
    }
    
    attachedObjects: ConstantsManager { id: conMan }
    
    background: Color.White
    
    minHeight:       conMan.source.getPropertyByName("searchBarHeight")
    preferredHeight: conMan.source.getPropertyByName("searchBarHeight")
    maxHeight:       conMan.source.getPropertyByName("searchBarHeight")
    
    topMargin: 0
    bottomMargin: 0
    
    layout: DockLayout {
    }

    Container {
        id: topDivider

        preferredHeight: 1
        minHeight: 1
        maxHeight: 1

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Top

        background: Color.create(Constants.LIST_DIVIDER_COLOR)
    }

    Container {
	    leftPadding: 15
	    rightPadding: 15
    
        verticalAlignment: VerticalAlignment.Center
    
	    layout: StackLayout {
	        orientation: LayoutOrientation.LeftToRight
	    }
	        
	    ImageView {
	        id: searchBarMagnifyingGlassImageView
	        imageSource: "asset:///images/magnifying_glass.png"
	        
	        verticalAlignment: VerticalAlignment.Center                   
	        
	        rightMargin: 0
	        
	        minWidth: 32
	        maxWidth: 32
	        
	        minHeight: 32
	        maxHeight: 32
	    }
	    
	    TextField {
	        id: searchBarQueryTextField
	        objectName: "searchBarQueryTextField"
	        
	        verticalAlignment: VerticalAlignment.Center
	        
	        leftMargin: 10
	        
	        hintText: qsTrId("search")
	        backgroundVisible: false
	
	        onFocusedChanged: {
	            root.fieldFocusedChanged(focused);
	        }
	        
	        onTextChanging: {
	            root.queryChanging(text);
	        }
	        
	        input.flags: root.textFieldInputFlags
	        }
    }

    Container {
        id: divider

        preferredHeight: 1
        minHeight: 1
        maxHeight: 1

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Bottom
        
        background: Color.create(Constants.LIST_DIVIDER_COLOR)
    }

    onCreationCompleted: {
        // We bind the MenuTap device shortcut to the page, and it recognizes the menu key for everything on the page
        // except this TextField. So, we add an additional shortcut here for just the TextField.
        compatibilityManager.emitSignalOnMenuKey(searchBarQueryTextField, root);
    }
}
