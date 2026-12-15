import bb.cascades 1.2

CustomA11yObject {
    id: a11yObject
    role: A11yRole.Label
    
    property variant a11yTarget
    name: a11yTarget.a11yName
    description: a11yTarget.a11yDescription
    
    ComponentA11ySpecialization {
        onActivationRequested: {
            if (event.type == A11yComponentActivationType.Tap) {
                // We don't consume the event here because the event needs to propegate back
                // to the listview so that it can trigger the tap event with the item's indexPath
                // which is eventually handled in the C++ code
                if (a11yObject.parent.tapHandler != undefined) {
                    a11yObject.parent.tapHandler.tapped(event)
                }
            }
        }
    }
}
