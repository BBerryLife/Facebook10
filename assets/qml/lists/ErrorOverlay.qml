import bb.cascades 1.0
import "../controls"
import "errors.js" as Errors

Container {
    id: overlay

    property int textMargin: 50

    attachedObjects: [
        OrientationHandler {
            id: handler
            
            onCreationCompleted: {
                changedOrientation();
            }
            onOrientationAboutToChange: {
                changedOrientation();
            }
            onOrientationChanged: {
                changedOrientation();
            }
            
            function changedOrientation() {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    overlay.textMargin = 50;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    overlay.textMargin = 5;
                }
            }
        }
    ]
    
    implicitLayoutAnimationsEnabled: false
    
    function setError(errorType) {
        console.log("ErrorOverlay.qml setError errorType: " + errorType);
        var bundle = Errors.getBundle(errorType);
        text = bundle.text; 
        imageSource = bundle.imageSource;
        retryText  = bundle.retryText;
        retryVisible = bundle.retryVisible;
        overlay.errorType = errorType;
        console.log("ErrorOverlay.qml setError overlay.errorType: " + overlay.errorType);
    }
    
    signal retry(string errorType)

    property string errorType : ""
    
    property alias text : mainText.text
    property alias imageSource : image.imageSource
    
    property alias retryText : button.title
    property alias retryVisible : button.visible
    
    background: Color.create("#eceef7")
    
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    

    Container {
        leftPadding: 10
        rightPadding: 10
        
        horizontalAlignment: HorizontalAlignment.Fill
        implicitLayoutAnimationsEnabled: false
        layout: DockLayout {}

        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }
        
        Container {
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Center
            ImageView {
                id: image
                horizontalAlignment: HorizontalAlignment.Center
                implicitLayoutAnimationsEnabled: false

                scalingMethod: ScalingMethod.AspectFit
            }
            
            CustomLabel {
                id: mainText
                topMargin: overlay.textMargin
                horizontalAlignment: HorizontalAlignment.Center

                textColor: Color.create("#c8ccda")
                shadowColor: Color.White
                shadowOffset: 2

                multiline: true
            
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 10
                textStyle.fontWeight: FontWeight.W500
                textStyle.textAlign: TextAlign.Center
            }
            
            
            CustomButton {
                id: button
                topMargin: 50

                horizontalAlignment: HorizontalAlignment.Center
                bgNormal: "asset:///images/error/retry_button.amd"
                bgPressed: "asset:///images/error/retry_button_pressed.amd"
                imageSource: "asset:///images/error/retry_icon.png"
                shadowOffset: -1
                textOffsetY: -2

                paddingLeft: 25
                paddingRight: 25

                paddingTop: 20
                paddingBottom: 20

                shadowColor: Color.DarkGray
                visible: false

                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 7
                textStyle.fontWeight: FontWeight.W500

                onClicked: {
                    overlay.retry(overlay.errorType);
                }
            }
        }
    }
    
    onCreationCompleted: {
        setError("network")
    }
}
