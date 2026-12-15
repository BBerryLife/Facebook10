import bb.cascades 1.4
import bb.displayInfo 1.0

import "layoutProps/layoutProperties.js" as LayoutProps

/*
 * PhotoShareMainPanel.qml
 * 
 * @copyright
 * Copyright Research In Motion Limited, 2012
 * Research In Motion Limited. All rights reserved.
 */

Container {
    
    property bool showImageCount: false
    
    attachedObjects: [
        
        DisplayInfo {
            id: display
        }
    ]
    
    property bool keyboardHidden: false
    onKeyboardHiddenChanged: {
        captionContainer.preferredHeight = getKeyboardHeight();
    }
    
    function getKeyboardHeight() {
        
        var visualKeyboardHeight = 0;
        
        visualKeyboardHeight = keyboard.getHeight();
        
        var kbh = display.pixelSize.height 
        - visualKeyboardHeight 
        - ui.du(10)     // Titlebar
        - ui.du(5.4)    // Branding bar
        - ui.du(6);      // padding
        
        return kbh;
    }
    
    id: mainPanelContainer
    objectName: "mainPanelContainer"
    
    background: LayoutProps.mainBackgroundColor
    
    preferredHeight: getKeyboardHeight()
    
    layout: StackLayout {
    }
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    ScrollView {
        
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        
        scrollViewProperties{
            scrollMode: ScrollMode.Vertical
        }
        
        Container {
            
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            
            Container {
                id: imageContainer
                objectName: "imageContainer"
                
                visible: imageList.visible
                maxHeight: ui.du(35)
                minHeight: ui.du(35)
                
                layout: DockLayout {
                }
                
                horizontalAlignment: HorizontalAlignment.Fill
                
                ListView {
                    id: imageList
                    objectName: "imageList"
                    
                    visible: false
                    
                    snapMode: SnapMode.LeadingEdge
                    flickMode: FlickMode.SingleItem
                    
                    layout: StackListLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    
                    horizontalAlignment: HorizontalAlignment.Fill
                    verticalAlignment: VerticalAlignment.Fill
                    
                    
                    onTriggered: {
                        _controller.photoSelected(dataModel.data(indexPath).image);
                    }
                    
                    navigation {
                        focusPolicy: NavigationFocusPolicy.NotFocusable
                    }
                    
                    listItemComponents: [
                        
                        ListItemComponent {
                            
                            ImagePreviewer {
                                imagePath: "file://" + ListItemData.image
                                horizontalAlignment: HorizontalAlignment.Fill
                                showDelete: ListItemData.showDelete
                            }
                        }
                    ]
                }
                
                Container {
                    minHeight: ui.du(4)
                    maxHeight: ui.du(4)
                    
                    verticalAlignment: VerticalAlignment.Bottom
                    horizontalAlignment: HorizontalAlignment.Fill
                    
                    background: Color.Black
                    opacity: .4
                    
                    visible: showImageCount
                }
                
                Container {
                    
                    layout: StackLayout {
                        orientation: LayoutOrientation.RightToLeft
                    }
                    horizontalAlignment: HorizontalAlignment.Right
                    verticalAlignment: VerticalAlignment.Bottom
                    rightPadding: ui.du(1)
                    
                    visible: showImageCount
                    
                    ImageView {
                        imageSource: "asset:///images/ic_pictures.png"
                        minHeight: ui.du(4)
                        maxHeight: ui.du(4)
                        scalingMethod: ScalingMethod.AspectFit
                    
                    }
                    
                    Label {
                        id: imageCount
                        objectName: "imageCount"
                        textStyle {
                            color: Color.White
                            fontSize: FontSize.XSmall
                            textAlign: TextAlign.Center
                        }
                        
                        translationX: ui.du(2)
                    }
                }
            }
            
            Container {
                objectName: "captionContainer"
                id: captionContainer
                topPadding: ui.du(1.0)
                leftPadding: ui.du(1.0)
                rightPadding: leftPadding
                
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                preferredHeight: getKeyboardHeight()
                
                layout: GridLayout {
                    columnCount: 1
                }
                Container {
                    verticalAlignment: VerticalAlignment.Top
                    
                    TextArea {
                        backgroundVisible: true
                        focusHighlightEnabled: true
                        
                        id: captionTextArea
                        objectName: "captionTextArea"
                        hintText: qsTr("Write something...") + Retranslate.onLanguageChanged
                        textStyle.base: SystemDefaults.TextStyles.BodyText
                        
                        horizontalAlignment: HorizontalAlignment.Fill
                    }
                }
                
                Container {
                    horizontalAlignment: HorizontalAlignment.Fill
                    verticalAlignment: VerticalAlignment.Bottom
                    bottomPadding: ui.du(5)
                    preferredHeight: ui.du(18.2)
                    SharedLinkContainer {
                        //verticalAlignment: VerticalAlignment.Bottom
                        attachedObjects: [
                            LayoutUpdateHandler {
                                id: sharedLinkLayoutHandler
                            }
                        ]
                    }
                }
            } // captionContainer
        }
    }
}