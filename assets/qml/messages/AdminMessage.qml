import bb.cascades 1.0
import "../controls"
import "../.."

Container { id: root
    property alias icon: icon.imageSource
    property alias body: adminText.text
    property alias imageVisible: imageContainer.visible
    property bool topVisible: true
    property bool bottomVisible: true
    
    bottomPadding: bottomVisible ? conMan.source.getPropertyByName("defaultSmallPadding") : 0

    property int containerWidth: dd.screenWidth

    attachedObjects: [
        DisplayDimensions { id: dd },
        ConstantsManager { id: conMan },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
        }
    ]

    Container {
        background: Color.create("#d9dde2")
        preferredWidth: containerWidth
        Container {
            visible: ! root.topVisible
            horizontalAlignment: HorizontalAlignment.Fill
            bottomMargin: 0
            Container {
                minHeight: 1
                horizontalAlignment: HorizontalAlignment.Fill
                background: Color.create("#b5b8bd")
            }
            Container {
                minHeight: 1
                horizontalAlignment: HorizontalAlignment.Fill
                background: Color.create("#f0f1f3")
            }
        }
        ImageView { id: topEdge
            visible: root.topVisible
            topMargin: 0
            imageSource: "asset:///images/messages/admin_bordertop.png"
            scalingMethod: ScalingMethod.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            bottomMargin: 0
        }
        Container { id: iconAndTextContainer
            topMargin: 0
            bottomMargin: 0
            topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
            leftPadding: conMan.source.getPropertyByName("threadAdminMessageLeftPadding")
            rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            
            Container { id: iconContainer
                topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                bottomPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                rightMargin: conMan.source.getPropertyByName("defaultMediumPadding")
                
                ImageView { id: icon
                    minWidth:        conMan.source.getPropertyByName("threadAdminMessageIconSize")
                    preferredWidth:  conMan.source.getPropertyByName("threadAdminMessageIconSize")
                    maxWidth:        conMan.source.getPropertyByName("threadAdminMessageIconSize")
                    minHeight:       conMan.source.getPropertyByName("threadAdminMessageIconSize")
                    preferredHeight: conMan.source.getPropertyByName("threadAdminMessageIconSize")
                    maxHeight:       conMan.source.getPropertyByName("threadAdminMessageIconSize")
                    
                    imageSource: "asset:///images/messages/admin_leaveconversation.png"
                    scalingMethod: ScalingMethod.AspectFit
                }
            }
            
            Container {
                CustomLabel { id: adminText
                    multiline: true
                    textColor: Color.DarkGray
                    shadowColor: Color.White
                    shadowOffset: 1
                    textStyle.fontSize: FontSize.PointValue
                    textStyle.fontSizeValue: 6.5
                    verticalAlignment: VerticalAlignment.Center
                }
                Container { id: imageContainer
                    visible: false
                    background: Color.DarkGray
                    topMargin: conMan.source.getPropertyByName("defaultMediumPadding")
                    topPadding: 1
                    leftPadding: 1
                    rightPadding: 1
                    bottomPadding: 1
                    Container {
                        background: Color.White
                        topPadding: 2
                        leftPadding: 2
                        bottomPadding: 2
                        rightPadding: 2
                        ImageView { objectName: "imageView"
                            imageSource: "asset:///images/photoSquareHuge.png"
                            preferredWidth:  conMan.source.getPropertyByName("defaultMediumImageSize")
                            preferredHeight: conMan.source.getPropertyByName("defaultMediumImageSize")
                            
                            scalingMethod: ScalingMethod.AspectFit
                        }
                    }
                }
            }
        }
        
        ImageView { id: bottomEdge
            visible: root.bottomVisible
            topMargin: 0
            imageSource: "asset:///images/messages/admin_borderbottom.png"
            scalingMethod: ScalingMethod.Fill
            horizontalAlignment: HorizontalAlignment.Fill
        }
    }
}
