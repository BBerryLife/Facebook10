import bb.cascades 1.4
import "layoutProps/layoutProperties.js" as LayoutProps

/**
 * VideoShareMainPanel.qml
 * 
 * @copyright
 * Copyright Research In Motion Limited, 2012
 * Research In Motion Limited. All rights reserved.
 */

Container {
    property bool keyboardHidden: false
    onKeyboardHiddenChanged: {
        mainPanelContainer.minHeight = getKeyboardHeight();
    }
        
    function getKeyboardHeight() {
        return _maxHeight 
            - keyboard.getHeight() 
            - ui.du(10)  // Titlebar
            - ui.du(5.4) // Branding bar
            - ui.du(10)  // button bar
            - ui.du(5)   // padding
    }
    
    id: mainPanelContainer
    objectName: "mainPanelContainer"
    layout: StackLayout {
    }
    
    minHeight: getKeyboardHeight();

    Container {
        maxHeight: ui.du(40.0)
        minHeight: maxHeight
        background: Color.Black
        layout: DockLayout {
        }
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill

        // item image
        ImageView {
            id: videoThumbImageView
            objectName: "videoThumbImageView"
            imageSource: "asset:///images/cs_nc_video.png"
            scalingMethod: ScalingMethod.AspectFit
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill

			accessibility {
                name: qsTr("Video thumbnail") + Retranslate.onLanguageChanged
            }

        }
        //Container that contains the two rows of text for the transparent label
        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Bottom
            layout: StackLayout {
                orientation: LayoutOrientation.TopToBottom
            }

            // A horizontal rule
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Top

                background: LayoutProps.mainBackgroundColor
                opacity: 0.20

                minHeight: ui.du(0.1)
                maxHeight: minHeight
            }

            Container {
                minHeight: ui.du(8.0)
                horizontalAlignment: HorizontalAlignment.Fill

                layout: DockLayout {
                }

                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    verticalAlignment: VerticalAlignment.Fill
                    background: Color.Black
                    opacity: 0.60
                }

                Container {
                    verticalAlignment: VerticalAlignment.Center
                    horizontalAlignment: HorizontalAlignment.Fill

                    layout: DockLayout {
                    }

                    Container {
                        
                        leftPadding: ui.du(2.0)
                        background: Color.Transparent
                        verticalAlignment: VerticalAlignment.Center
                        horizontalAlignment: HorizontalAlignment.Fill
                        Label {
                            id:_metaDataLine2
                            objectName:"_metaDataLine2"
                            textStyle.base: SystemDefaults.TextStyles.BodyText
                            textStyle.color: Color.create("#E3E3E3") //LayoutProps.primaryTextColor
                        }
                    }
                    
                    Container {
                        id: videoEditCont
                        objectName: "videoEditCont"
                        rightPadding: ui.du(2.0)
                        leftPadding: rightPadding
                        horizontalAlignment: HorizontalAlignment.Right
                        verticalAlignment: VerticalAlignment.Center
                        enabled: videoEditButton.enabled
                        visible: videoEditButton.visible
                        ImageButton {
                            id: videoEditButton
                            objectName: "videoEditButton"
                            visible: false
                            enabled: false
                            minHeight: ui.du(5.0)
                            minWidth: minHeight

                            defaultImageSource: "asset:///images/ic_edit.png"
                            horizontalAlignment: HorizontalAlignment.Center
                            verticalAlignment: VerticalAlignment.Center
                            accessibility {
                                name: qsTr("Edit video") + Retranslate.onLanguageChanged
                            }
                       }
                    }
                }
            }
        }
    }

    Container {
        objectName: "captionContainer"
        id: captionContainer
        topPadding: ui.du(2.5)
        leftPadding: ui.du(1.8)
        rightPadding: ui.du(1.9)
        bottomPadding:ui.du(2.0)
        layout: StackLayout {
            //orientation: LayoutOrientation.LeftToRight
        }
        TextArea {
            objectName: "captionTextArea"
            //hintText: qsTr("Say 1 something about this video...") + Retranslate.onLanguageChanged
            text: ""
            textStyle.base: SystemDefaults.TextStyles.BodyText
            content.flags: TextContentFlag.ActiveTextOff
        }
        TextArea {
            objectName: "videoDescriptionTextArea"
            hintText: qsTr("Say something about this video...") + Retranslate.onLanguageChanged
            text: ""
            textStyle.base: SystemDefaults.TextStyles.BodyText
            content.flags: TextContentFlag.ActiveTextOff
        }
    }
}
