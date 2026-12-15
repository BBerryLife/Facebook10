import bb.cascades 1.0
import "../../.."
import "../../controls"

Container { id: root
    property int adminBarHeight: 100
    property int index: 1
    
    horizontalAlignment: HorizontalAlignment.Fill

    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    minHeight: adminBarHeight
    preferredHeight: adminBarHeight
    maxHeight: adminBarHeight
    
    signal clicked(int index)
    
    attachedObjects: [
        ComponentDefinition {
            id: imageButtonComponent
            
            CustomButton {
                id: button
                
                property int index: -1
                property bool active: false
                
                bgNormal:  button.active ? "asset:///images/pages/page-tab-arrow.png" 		: "asset:///images/pages/page-tab.png"
                bgPressed: button.active ? "asset:///images/pages/page-tab-arrow-active.png" 	: "asset:///images/pages/page-tab-active.png"
            
            	minHeight: 100
            
	            layoutProperties: StackLayoutProperties {
	                spaceQuota: 1.0
	            }
	            
                textColor: Color.create("#566073")
	            textFontWeight: FontWeight.W500
	            textFontSizeValue: 7
	            
	            onClicked: {
	                if(!button.active) {
	                    for(var i = 0; i < buttonContainer.count(); i=i+2) {
    	                    var component = buttonContainer.at(i);
    	                    component.active = false;
	                    }
	                    button.active = true;
	                    
	                    root.clicked(button.index);
	                }
	            }
            }
        },
        ComponentDefinition {
            id: separatorComponent
            
            ImageView {
                id: separator
                imageSource: "asset:///images/pages/page-tab-separator.png"
                leftMargin: 0
                rightMargin: 0
                
                minHeight: 102
            }
        }
    ]

    function addOption(title, active) {
        var button = imageButtonComponent.createObject(buttonContainer);
        button.index = buttonContainer.count();
        button.title = title;
        button.active = active;
        button.objectName = "buttonItem" + button.index
        buttonContainer.add(button);
    }

	function addSeparator() {
	    var separator = separatorComponent.createObject(buttonContainer);
	    buttonContainer.add(separator);
	}

	function clear() {
	 	buttonContainer.removeAll();   
	}

    Container {
        id: buttonContainer
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
    }
}
