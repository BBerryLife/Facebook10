import bb.cascades 1.0
import ".."
import "../constants.js" as Constants

Page {
    titleBar: TitleBar {
        kind: TitleBarKind.FreeForm
        kindProperties: [
            FreeFormTitleBarKindProperties {
                Container {
                    background: background.imagePaint
                }
            }
        ]
    }
    
    Container {
        attachedObjects: ConstantsManager { id: conMan }
        
        layout: DockLayout {}
        
        ActivityIndicator {
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Center
            
            preferredHeight: conMan.source.getPropertyByName("defaultMediumActivityIndicatorSize")
            preferredWidth:  conMan.source.getPropertyByName("defaultMediumActivityIndicatorSize")
            
            running: true
        }
    }
    
    attachedObjects: [
        ImagePaintDefinition {
            id: background
            repeatPattern: RepeatPattern.Fill
            imageSource: "asset:///images/navigation/nav_background.amd"
        }
    ]
}
