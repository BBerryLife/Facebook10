import bb.cascades 1.2

CustomA11yObject {
    id: a11yObject
    role: A11yRole.Button
    
    property variant a11yTarget
    name: a11yTarget.a11yName
    description: a11yTarget.a11yDescription
    property bool consumeEvent: (a11yTarget.a11yConsumeEvent !== undefined) ? a11yTarget.a11yConsumeEvent : true;
    
    ComponentA11ySpecialization {
        onActivationRequested: {
            if (event.type == A11yComponentActivationType.Tap) {

				// There may be times in which we do not want to consume the event here, and let it pass down the chain
				// One such situation is in the sidebar list header buttons. The event needs to propegate down to the listview
                // so that it can trigger the tap event with the item's indexPath which is eventually handled in the C++ code
                if (consumeEvent) event.consume();
                
                if (a11yObject.parent.tapHandler != undefined) {
                    a11yObject.parent.tapHandler.tapped(event)
                }
            }
        }
    }
}
