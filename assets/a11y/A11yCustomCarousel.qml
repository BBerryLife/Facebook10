import bb.cascades 1.2

CustomA11yObject {
    id: a11yObject
    role: A11yRole.ScrollView
    
    property variant a11yTarget
    name: a11yTarget.a11yName
    description: a11yTarget.a11yDescription

    ComponentA11ySpecialization {
        onActivationRequested: {
            if (a11yObject.parent != undefined) {
                if (event.type == A11yComponentActivationType.PageRight) {
                    event.consume();
                    a11yObject.parent.swipeLeft();
                }
                if (event.type == A11yComponentActivationType.PageLeft) {
                    event.consume();
                    a11yObject.parent.swipeRight();
                }
                if (event.type == A11yComponentActivationType.Tap) {
                    event.consume();
                    a11yObject.parent.tapped();
                }
            }
        }
    }
}
