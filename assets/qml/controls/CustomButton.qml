import bb.cascades 1.0
import com.facebook.bb10 1.0

import "../.."

Container {
    id: button
    implicitLayoutAnimationsEnabled: false
    layout: DockLayout {}

    signal clicked
    signal textChanged(string text)

    property alias paddingLeft   : paddingContainer.leftPadding
    property alias paddingRight  : paddingContainer.rightPadding
    property alias paddingTop    : paddingContainer.topPadding
    property alias paddingBottom : paddingContainer.bottomPadding

    property alias marginLeft   : button.leftPadding
    property alias marginRight  : button.rightPadding
    property alias marginTop    : button.topPadding
    property alias marginBottom : button.bottomPadding

    property alias title : mainLabel.text
    property alias textStyle : mainLabel.textStyle

    property alias textOffsetY: mainLabel.translationY
    property alias textOffsetX: mainLabel.translationX

    property variant textColor : Color.White
    property variant shadowColor : Color.Black
    property variant textFontWeight: FontWeight.Default
    property real textFontSizeValue: conMan.source.getPropertyByName("defaultButtonFontSizeValue")

    property string bgNormal: ""
    property string bgPressed: ""
    property alias shadowOffset : shadowLabel.translationY
    property bool forceShadow: false

    property alias imageSource : buttonImage.imageSource
    property alias imageWidth: buttonImage.minWidth
    property alias imageHeight: buttonImage.minHeight
    property alias imageTextPadding : buttonImage.rightMargin
    property alias imageScalingMethod: buttonImage.scalingMethod
    property alias imageVisible: buttonImage.visible
    
    property alias tapHandler: tapHandler
    property string a11yName: ""
    property string a11yDescription: ""

    property bool touched : false

	property bool vertical: false
	
	property alias imageRotation: buttonImage.rotationZ

    opacity: enabled ? 1.0 : 0.7

    onCreationCompleted: {
        backgroundImage.imageSource = bgNormal;
        if (button.accessibility !== undefined) {
            button.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/a11yCustomButton.qml", button);
        }
        compatibilityManager.setFocusable(button, true)
    }
    
    onBgNormalChanged: {
        backgroundImage.imageSource = bgNormal;
    }
    
    Container {
        id: paddingContainer
        implicitLayoutAnimationsEnabled: false
        layout: DockLayout {}

        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill

        leftPadding:   conMan.source.getPropertyByName("defaultButtonPadding")
        rightPadding:  conMan.source.getPropertyByName("defaultButtonPadding")
        topPadding:    conMan.source.getPropertyByName("defaultButtonPadding")
        bottomPadding: conMan.source.getPropertyByName("defaultButtonPadding")
        
        background: backgroundImage.imagePaint
        attachedObjects: [
            ImagePaintDefinition {
                id: backgroundImage
                // Don't set "imageSource" here. Wait until creation of this CustomButton is complete.
                // If "imageSource" is set to null or an empty string (which can be the intermediate value of a binding), 
                // Cascades loads a whole bunch of image codecs (presumably a bug), which causes a noticable delay.
            }
        ]

        Container {
            id: contentarea
            implicitLayoutAnimationsEnabled: false
            
            layout: StackLayout {
            	orientation: vertical ? LayoutOrientation.TopToBottom : LayoutOrientation.LeftToRight
            }

            horizontalAlignment: HorizontalAlignment.Center
            verticalAlignment: VerticalAlignment.Fill

			clipContentToBounds: false

            Container {
                layout: DockLayout {}
                
                topPadding: vertical ? 0 : imageTextPadding / 4
                rightMargin: vertical ? 0 : imageTextPadding / 2
                verticalAlignment: VerticalAlignment.Center
                horizontalAlignment: HorizontalAlignment.Center
				clipContentToBounds: false
                implicitLayoutAnimationsEnabled: false

                ImageView { id: buttonImage; objectName: "imageView"
                    translationY: mainLabel.translationY
                    translationX: mainLabel.translationX
                    scalingMethod: ScalingMethod.Fill
                    implicitLayoutAnimationsEnabled: false
                    
                    minWidth: 0
                    minHeight: 0
                    rightMargin: 0
                    
                    preferredHeight: minHeight
                    preferredWidth: minWidth
                    
                    animations: [
                        ScaleTransition {
                            id: scaleUp
                            fromX: 1.0
                            toX: 2.0
                            fromY: 1.0
                            toY: 2.0
                            duration: 300
                            easingCurve: StockCurve.SineIn
                        },
                        ScaleTransition {
                            id: scaleDown
                            fromX: 2.0
                            toX: 1.0
                            fromY: 2.0
                            toY: 1.0
                            duration: 300
                            easingCurve: StockCurve.QuadraticIn
                        }
                    ]
                }
            }

            Container {
                id: textContainer
                implicitLayoutAnimationsEnabled: false
                layout: DockLayout {}
                verticalAlignment: VerticalAlignment.Center

                Label {
                    implicitLayoutAnimationsEnabled: false
                    id: shadowLabel
                    visible : translationY != 0 || forceShadow
                    
                    textStyle {
                        color: button.shadowColor
                        fontFamily: mainLabel.textStyle.fontFamily
                        fontSize: mainLabel.textStyle.fontSize
                        fontSizeValue: mainLabel.textStyle.fontSizeValue
                        fontStyle: mainLabel.textStyle.fontStyle
                        fontWeight: mainLabel.textStyle.fontWeight
                    }
                }

                Label {
                    implicitLayoutAnimationsEnabled: false
                    id: mainLabel
                    textStyle {
                    	color: button.textColor
                        fontSize: FontSize.PointValue
                        fontSizeValue: button.textFontSizeValue
                        fontWeight: button.textFontWeight
                    }
                    onTextChanged: {
                        shadowLabel.text = text;
                        if (button.a11yName.length < 1) {
                        	button.a11yName = text;
                        }
                    }
                }
            }
        }
    }

	gestureHandlers: [
	    TapHandler {
	        id: tapHandler
            onTapped: {
                if (button.enabled) {
                    button.clicked();
                }
            }
	    }
	]

    onTouch: {
        if (!button.enabled)
            return;
        
        if (event.touchType == TouchType.Down) {
            backgroundImage.imageSource = bgPressed
            touched = true;
        } else if (event.touchType == TouchType.Up && touched == true) {
            backgroundImage.imageSource = bgNormal;
            touched = false;
        } else if (event.touchType == TouchType.Cancel) {
            backgroundImage.imageSource = bgNormal;
            touched = false;
        }
    }
    
    function addLeft(view) {
        itemsView.insert(0, view);
    }
    
    function animateImage() {
        scaleUp.play();
        scaleDown.play();
    }
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        A11yLoader { id: a11yLoader }
    ]
}
