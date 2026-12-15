import bb.cascades 1.0
import com.facebook.bb10 1.0

Container { id: root
    property variant source
    
    attachedObjects: [
        ComponentDefinition {
            id: rectangularQmlSourceDefinition
            RectangularConstants {}
        },
        ComponentDefinition {
            id: squareQmlSourceDefinition
            SquareConstants {}
        },
        ComponentDefinition {
            id: displayDimensionsDefinition
            DisplayDimensions {}
        },
        ConstantsHolderWrapper { id: cppSource }
    ]
    
    onCreationCompleted: {
        if (cppSource != null && cppSource.objectName == "constants_holder_wrapper") {
//            console.log("ConstantsManager: cppSource is found");
            source = cppSource;
        } else {
            var dd = displayDimensionsDefinition.createObject(root);
            if (dd.isSquare) {
                console.log("ConstantsManager: cannot find cppSource, using Qml instead.  Square Device.");
                source = squareQmlSourceDefinition.createObject(root);
            } else {
                console.log("ConstantsManager: cannot find cppSource, using Qml instead.  Rectangle Device.");
                source = rectangularQmlSourceDefinition.createObject(root);
            }
        }
    }
}
