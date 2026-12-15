/**
 * facebookvideoshare.qml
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
                videoShareMain.keyboardHidden = true;
            }
            
            onKeyboardShown: {
                videoShareMain.keyboardHidden = false;
            }
        }
    ]
    
    id: outerContainer
    objectName: "outerContainer"
    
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
                
                
                VideoShareMainPanel2 {
                    id: videoShareMain
                }
                
                Container {
                    objectName: "taggingPanel"
                    visible: false
                    topPadding: ui.du(1.5)
                    layout: StackLayout {
                    }
                }
            }
        }
        FacebookButtonSection {
            objectName: "videoPrivacyDropDown"
        }
    }
}
