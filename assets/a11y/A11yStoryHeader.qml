import bb.cascades 1.2

CustomA11yObject {
    id: a11yObject
    role: A11yRole.Container
    
    property variant a11yTarget
    name: a11yTarget.a11yName
    description: a11yTarget.a11yDescription
    property bool consumeEvent: (a11yTarget.a11yConsumeEvent !== undefined) ? a11yTarget.a11yConsumeEvent : true;
    
    
    ComponentA11ySpecialization {
        onActivationRequested: {
            if (event.type == A11yComponentActivationType.Tap) {
                
                if (consumeEvent) event.consume();
                
                if (a11yObject.parent.tapHandler != undefined) {
                    a11yObject.parent.tapHandler(event);
                }
            }
        }
    }
}
