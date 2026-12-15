import bb.cascades 1.4

/**
 * This is a superclass container which is A11y compatible
 * Add objects to this container that when tapped execute the same action
 * Make sure each object sets accessibilityMode: A11yMode.Collapsed
 * In the container, set the objectName to the container description like this:
 * 	objectName: qsTr("Privacy Settings") + Retranslate.onLanguageChanged // accessibility description
 * Implement the doWork method in the container for the action
 * 
 * See FacebookButtonSection.qml for example
 */

Container {
    
    id: a11yTapContainer
    
    onTouch: {
        a11yTapContainer.onContainerTapped();
    }
    
    gestureHandlers: [
        TapHandler {
            onTapped: {
                a11yTapContainer.onContainerTapped();
            }
        }
    ]
    
    accessibility: CustomA11yObject {
        role: A11yRole.Button
        name: a11yTapContainer.objectName
        
        ComponentA11ySpecialization {
            onActivationRequested: {
                if (event.type == A11yComponentActivationType.Tap) {
                    event.consume();
                    a11yTapContainer.onContainerTapped();
                }
            }
        }
    }
}
