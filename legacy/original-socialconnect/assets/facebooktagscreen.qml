import bb.cascades 1.4
import bb.social.util.keyboard 1.0

import "fbconstants.js" as Constants

Container {
    attachedObjects: [
        
        KeyboardView {
            id: keyboard
        }
        
    ]
    
    id: tagContainer
    
    background: Color.create(Constants.COMPOSER_BACKGROUND_COLOR)
    layout: StackLayout {
    }
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    
    FacebookBrandingSection {
        via_label_text: qsTr("Select someone to tag them") + Retranslate.onLanguageChanged
    }
    
    property int initialX: (_maxWidth - 40) / 2
    property int initialY: (_maxHeight - 40) / 2
    
    Container {
        
        id: mainContainer
        
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        
        layout: DockLayout {
        
        }
        
        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            
            layout: DockLayout {
            }
            Container {
                layout: StackLayout {
                    orientation: LayoutOrientation.TopToBottom
                }
                horizontalAlignment: HorizontalAlignment.Fill
                verticalAlignment: VerticalAlignment.Fill
                
                Container {
                    id: photoHolder
                    objectName: "photoHolder"
                    layout: DockLayout {
                    }
                    horizontalAlignment: HorizontalAlignment.Center
                    verticalAlignment: VerticalAlignment.Center
                    overlapTouchPolicy: OverlapTouchPolicy.Allow // required to propagate touch events to the delete buttons properly
                    touchPropagationMode: TouchPropagationMode.Full // required to propagate touch events to the delete buttons properly
                    ImageView {
                        id: facebookPreviewImageView
                        objectName: "photoImageView"
                        
                        // Need to set maxWidth and maxHeight
                        // otherwise, layout doesn't make sense and touch doesn't work.
                        preferredWidth: _maxWidth
                        preferredHeight: _maxHeight
                        maxWidth: _maxWidth
                        maxHeight: _maxHeight
                        
                        // maintain aspect ratio...
                        scalingMethod: ScalingMethod.AspectFit
                        horizontalAlignment: HorizontalAlignment.Center
                        verticalAlignment: VerticalAlignment.Center
                        accessibility {
                            name: qsTr("preview picture") + Retranslate.onLanguageChanged
                        }
                    
                    }
                }
            }
        }
        
        Container {
            
            id: cursorContainer
            objectName: "cursorContainer"
            
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            
            preferredHeight: _maxHeight
            
            visible: keyboard.isClassicDevice();
            
            attachedObjects: [
                LayoutUpdateHandler {
                    id: scrollViewLayoutHandler
                }
            ]
            
            overlapTouchPolicy: OverlapTouchPolicy.Allow
            touchPropagationMode: TouchPropagationMode.PassThrough
            
            ImageView {
                
                id: cursor
                objectName: "cursor"
                
                imageSource: "asset:///images/cursors_cross.png"
                
                translationX: tagContainer.initialX
                translationY: tagContainer.initialY
                
                overlapTouchPolicy: OverlapTouchPolicy.Allow
                touchPropagationMode: TouchPropagationMode.PassThrough
                
                navigation {
                    defaultHighlightEnabled: false
                    focusPolicy: NavigationFocusPolicy.Focusable
                }
                
                locallyFocused: true
                
                function getScreenGutterWidth() {
                    return ((_maxWidth - scrollViewLayoutHandler.layoutFrame.height ) / 2 );
                }
                
                function getImageWidth() {
                    var imageWidth = scrollViewLayoutHandler.layoutFrame.height - 21 + getScreenGutterWidth() ;
                    return imageWidth;
                }
                
                function getImagePadding() {
                    var imageWidth = getScreenGutterWidth() - 19;
                    
                    return imageWidth;
                }
                
                function setX(deltaX) {
                    
                    var localMaxWidth = getImageWidth();
                    var localMinWidth = getImagePadding();
                    
                    if (cursor.translationX >= localMinWidth && cursor.translationX <= (localMaxWidth)) {
                        if (deltaX < 0) {
                            if (cursor.translationX + deltaX >= localMinWidth) {
                                cursor.translationX += deltaX;
                                trackPadHand.consumeTrackpadEvents = ConsumeTrackpadEvent.Vertical;
                            } else {
                                cursor.translationX = localMinWidth
                            }
                        } else {
                            if (cursor.translationX + deltaX <= localMaxWidth) {
                                cursor.translationX += deltaX;
                                trackPadHand.consumeTrackpadEvents = ConsumeTrackpadEvent.Vertical;
                            } else {
                                cursor.translationX = localMaxWidth
                            }
                        }
                    }
                }
                
                function setY(deltaY) {
                    
                    var localMaxHeight = scrollViewLayoutHandler.layoutFrame.height - 21;
                    var localMinHeight = -19;
                    
                    if (cursor.translationY >= localMinHeight && cursor.translationY <= (localMaxHeight)) {
                        if (deltaY < 0) {
                            if (cursor.translationY + deltaY >= localMinHeight) {
                                cursor.translationY += deltaY;
                                trackPadHand.consumeTrackpadEvents = ConsumeTrackpadEvent.Vertical;
                            } else {
                                cursor.translationY = localMinHeight;
                                trackPadHand.consumeTrackpadEvents = ConsumeTrackpadEvent.None;
                            }
                        } else {
                            if (cursor.translationY + deltaY <= localMaxHeight) {
                                cursor.translationY += deltaY;
                                trackPadHand.consumeTrackpadEvents = ConsumeTrackpadEvent.Vertical;
                            } else {
                                cursor.translationY = localMaxHeight;
                                trackPadHand.consumeTrackpadEvents = ConsumeTrackpadEvent.None;
                            }
                        }
                    }
                }
                
                eventHandlers: [
                    TrackpadHandler {
                        id: trackPadHand
                        consumeTrackpadEvents: ConsumeTrackpadEvent.Vertical
                        
                        onTrackpad: {
                            
                            switch (event.trackpadEventType) {
                                
                                case 1: { //TrackpadEventType.Move:
                                        cursor.setX(event.deltaX);
                                        cursor.setY(event.deltaY);
                                        break;
                                }
                            case 4: { //TrackpadEventType.Release:
                                    _controller.onTpClicked(cursor.translationX, cursor.translationY);
                                    break;
                            }
                            }
                        }
                    }
                ]
            }
        }
    }
}
