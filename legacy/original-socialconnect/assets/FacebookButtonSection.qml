import bb.cascades 1.4
import "fbconstants.js" as Constants

Container {
    id: facebookButtonSection
    objectName: "facebookButtonSection"
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    
    layout: DockLayout {
    }
    
    ImageView {
        imageSource: Constants.COMPOSER_BKGRND_IMG
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
    }
    
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Top
        layout: DockLayout {
        }
        Container {
            id: shareControls
            objectName: "shareControls"
            horizontalAlignment: HorizontalAlignment.Fill
            layout: DockLayout {
            }
            Container {
                id: sharePanel
                objectName: "sharePanel"
                leftPadding: ui.du(2.0)
                topPadding: ui.du(1.0)
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Top
                clipContentToBounds: true
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                ImageButton {
                    objectName: "taggingButton"
                    defaultImageSource: Constants.FRIENDS_ICON_IMG
                    visible: false
                    horizontalAlignment: HorizontalAlignment.Left
                    accessibility {
                        name: qsTr("Tag friends") + Retranslate.onLanguageChanged
                    }
                }
                ImageButton {
                    objectName: "cameraButton"
                    defaultImageSource: Constants.PHOTO_ICON_IMG
                    visible: false
                    horizontalAlignment: HorizontalAlignment.Left
                    accessibility {
                        name: qsTr("Attach picture") + Retranslate.onLanguageChanged
                    }
                }
                ImageButton {
                    objectName: "albumButton"
                    id: albumButton
                    defaultImageSource: Constants.ALBUM_ICON_IMG
                    visible: false
                    horizontalAlignment: HorizontalAlignment.Left
                    onClicked: {
                        albumDropDown.visible = true;
                        albumDropDown.expanded = true;
                        
                        shareControls.visible = false;
                        privacyDropDown.visible = false;
                    }
                    accessibility {
                        name: qsTr("Change upload album") + Retranslate.onLanguageChanged
                    }
                }
            }
            
            A11yTapContainer {
                
                id: audiencePanel
                objectName: qsTr("Privacy Settings") + Retranslate.onLanguageChanged // accessibility description
                rightPadding: ui.du(2.5)
                topPadding: ui.du(1.0)
                horizontalAlignment: HorizontalAlignment.Right
                verticalAlignment: VerticalAlignment.Top
                
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                
                ImageButton {
                    objectName: "audienceIcon"
                    defaultImageSource: Constants.AUDIENCE_ICON_IMG
                    horizontalAlignment: HorizontalAlignment.Left
                    verticalAlignment: VerticalAlignment.Top
                    accessibilityMode: A11yMode.Collapsed
                    translationX: ui.du(2)
                    
                    navigation {
                        focusPolicy: NavigationFocusPolicy.NotFocusable
                    }
                }
                
                ImageButton {
                    id: audienceArrow
                    objectName: "audienceArrow"
                    defaultImageSource: Constants.AUDIENCE_ARROW_IMG
                    verticalAlignment: VerticalAlignment.Center
                    horizontalAlignment: HorizontalAlignment.Left
                    accessibilityMode: A11yMode.Collapsed
                    
                    navigation {
                        focusPolicy: NavigationFocusPolicy.NotFocusable
                    }
                }
                
                function onContainerTapped() {
                    privacyDropDown.visible = true;
                    privacyDropDown.expanded = true;
                    shareControls.visible = false;
                    albumDropDown.visible = false;
                }
                
                navigation {
                    focusPolicy: NavigationFocusPolicy.Focusable
                }
                
                eventHandlers: [
                    TrackpadHandler {
                        onTrackpad: {
                            switch (event.trackpadEventType) {
                                case 4: { //TrackpadEventType.Release:
                                        console.log("TrackpadEventType.Release");
                                        audiencePanel.onContainerTapped();
                                        break;
                                }
                            }
                        }
                    }
                ]
            } 
        }
        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            DropDown {
                id: privacyDropDown
                objectName: "privacyDropDown"
                title: qsTr("Privacy") + Retranslate.onLanguageChanged
                enabled: true
                visible: false
                topMargin: ui.du(2.0)
                horizontalAlignment: HorizontalAlignment.Fill
                
                onVisibleChanged: {
                    if (visible == true) {
                        requestFocus();
                    } else {
                        audiencePanel.locallyFocused = true;
                    } 
                }
            }
        }
        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            DropDown {
                id: albumDropDown
                objectName: "albumDropDown"
                title: qsTr("Album") + Retranslate.onLanguageChanged
                enabled: true
                visible: false
                topMargin: ui.du(2.0)
                horizontalAlignment: HorizontalAlignment.Fill
                
                onVisibleChanged: {
                    requestFocus();
                }
            }
        }
    }
}
