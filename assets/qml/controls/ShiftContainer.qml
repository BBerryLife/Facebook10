import bb.cascades 1.0
import "../.."

Container {
    id: root
    
    signal settledToCenter()
    
    property bool tracking: false
    
    clipContentToBounds: false
    
    property real initialPosition: 0
    property real lastPosition: 0
    property real minPosition: 0
    property real maxPosition: 0
    
    onTouch: {
        var type = event.touchType
        if (type == TouchType.Down && root.translationX != 0) {
            root.tracking = true;
            root.lastPosition = event.windowX;
            root.initialPosition = root.translationX;
            
        } else if (type == TouchType.Up || type == TouchType.Cancel) {
            if (root.tracking) {
                root.tracking = false;
                var settle = false;
                
                if (root.initialPosition < 0   // ShiftContainer was off to the left of the screen
                    && root.translationX > -dd.screenWidth / 2) 
                {
                    settle = true;
                }
                
                if (root.initialPosition > 0  // ShiftContainer was off to the right of the screen
                    && root.translationX < dd.screenWidth / 2) 
                {
                    settle = true;
                }

				if (settle) {
				    root.translationX = 0;
					root.settledToCenter();
				} else {
				    root.translationX = root.initialPosition;
				}
            }
        } else if (type == TouchType.Move && root.tracking) {
            var diff = event.windowX - root.lastPosition;
            
            if (root.translationX + diff > root.maxPosition) {
                root.translationX = maxPosition
            } else if (root.translationX + diff < root.minPosition) {
                root.translationX = minPosition;
            } else {
                root.translationX += diff;
            }
            root.lastPosition = event.windowX;
        }
    }
    
    attachedObjects: [
        DisplayDimensions { id: dd },
        ImplicitAnimationController {
            id: translationController
            propertyName: "translationX"
            enabled: !root.tracking
        }
    ]
    
    touchBehaviors: [
        TouchBehavior {
            TouchReaction {
                eventType: TouchType.Down
                phase: PropagationPhase.AtTarget
                response: TouchResponse.StartTracking
            }
        }
    ]
}
