/*
 * facebookpost.qml
 * 
 * @copyright
 * Copyright Research In Motion Limited, 2012
 * Research In Motion Limited. All rights reserved.
 */
import bb.cascades 1.4
import bb.social.util.keyboard 1.0
import "fbconstants.js" as Constants
import "layoutProps/layoutProperties.js" as LayoutProps

Container {

    attachedObjects: [
        KeyboardView {
            id: keyboard
            
            onKeyboardHidden: {
                photoShareMain.keyboardHidden = true;
            }
            
            onKeyboardShown: {
                photoShareMain.keyboardHidden = false;
            }
        }
    ]

    id: outerContainer

    verticalAlignment: VerticalAlignment.Fill
    background: Color.create(Constants.BUTTON_BACKGROUND_COLOR)

    layout: DockLayout {
    }

    Container {

        objectName: "mainPanel"
        horizontalAlignment: HorizontalAlignment.Fill

        ScrollView {
            id: scrollView

            scrollViewProperties {
                scrollMode: ScrollMode.Vertical
            }

            Container {

                background: LayoutProps.mainBackgroundColor

                PhotoShareMainPanel {
                    id: photoShareMain
                    showImageCount: true
                }

                Container {
                    objectName: "taggingPanel"
                    visible: false
                    topPadding: ui.du(1.5)
                    layout: StackLayout {
                    }
                    onControlAdded: {
                        scrollView.scrollToPoint(0, Infinity)
                    }
                }
            }
        } // scroll view
        FacebookButtonSection {
        }

    } // mainPanel
}
