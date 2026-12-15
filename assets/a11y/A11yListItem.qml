import bb.cascades 1.2

CustomA11yObject {
    id: a11yObject
    role: A11yRole.Container
    
    property variant a11yTarget
    name: a11yTarget.a11yName
    description: a11yTarget.a11yDescription
    
    ComponentA11ySpecialization {
        onActivationRequested: {
            if (event.type == A11yComponentActivationType.Tap) {
                // Do nothing as we don't want this particular list item
                // from consuming the event. It needs to propagate back
                // to the listview.
                // This code is here since the default behavior is to consume the event.
            }
        }
    }
}
