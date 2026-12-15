// Navigation pane project template
import bb.cascades 1.0
import bb.multimedia 1.0
import bb.system 1.0
import extensions 1.0
import com.facebook.bb10 1.0
import "layoutConstants.js" as LayoutConstants

Container {
    id: rootPage
    
    property bool topNavigationVisible: false

    property bool autoPlay: true
    property alias mediaPlayer: mediaPlayer
    
    signal mediaStateChanged(int mediaState)
    signal backKeyClicked()
    signal backButtonClicked()
    signal actionBarVisibilityChanged(int visibility)
    
    function setActionBarVisible() {
        sliderBar.visible = true;
        rootPage.actionBarVisibilityChanged(ChromeVisibility.Overlay);
    }

    function setDefaultFocus() {
        titleBar.setDefaultFocus();
    }

    function setMediaSource(sourceUrl) {
        mediaPlayer.sourceUrl = sourceUrl;
    }
    
    function playButtonClicked() {
        fullscreenTimer.stop();
        if (mediaPlayer.mediaState != MediaState.Started) {
            mediaPlayer.callMethod("play");
        } else {
            mediaPlayer.callMethod("pause");
        }
    }
    
    function setFullScreenWindow(window) {
        mediaPlayer.fullScreenWindow(window);
    }

    onCreationCompleted: {
        compatibilityManager.emitSignalOnBackKey(rootPage);
    }

    onBackKeyClicked: {
        console.log("Back hardkey pressed from Video player screen");
        setActionBarVisible();
        backButtonClicked();
    }

    Container {
        // This is the main root container
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        background: Color.Black

        layout: DockLayout {
        }

        attachedObjects: [
            // This handler is tracking the layout frame of the root container
            // The height & width of this container is required to compute the new dimensions of the video ( while still maintaining the aspect ratio)
            LayoutUpdateHandler {
                id: layoutHandler

                onLayoutFrameChanged: {
                    // this should be invoked whenever the orientation changes as well
                    resizeVideoSurface(getAspectRatioVideoDimensions(mediaPlayer.videoDimensions));
                } // onLayoutFrameChanged
            } // LayoutUpdateHandler

        ] // attachedObjects - rootContainer

        Container {
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            preferredHeight: Infinity
            preferredWidth: Infinity
            layout: DockLayout {
            }

            ForeignWindowControl {
                id: videoSurface

                windowId: mediaPlayer.windowId
                updatedProperties: WindowProperty.Size | WindowProperty.Position | WindowProperty.Visible
                visible: boundToWindow

                horizontalAlignment: HorizontalAlignment.Center
                verticalAlignment: VerticalAlignment.Center

                attachedObjects: [
                    ImplicitAnimationController {
                        enabled: false
                    }
                ]
            }

            gestureHandlers: [
                TapHandler {
                    onTapped: {
                        if (sliderBar.visible == true) {
                            sliderBar.visible = false;
                            rootPage.actionBarVisibilityChanged(ChromeVisibility.Hidden);
                        } else {
                            sliderBar.visible = true;
                            rootPage.actionBarVisibilityChanged(ChromeVisibility.Overlay);
                        }
                    }
                }
            ] // gestureHandlers - rootContainer
        }

        VideoTitleBar {
            id: titleBar
            visible: sliderBar.visible
            onScaleTypeChanged: {
                var newVideoDimensions = getAspectRatioVideoDimensions(mediaPlayer.videoDimensions);
                resizeVideoSurface(newVideoDimensions);
            }

        }

        VideoSliderBar {
            id: sliderBar

            slider.toValue: mediaPlayer.duration
            slider.enabled: mediaPlayer.seekable
            slider.onTouch: {
                if (event.isDown()) {
                    mediaPlayer.initSeeking();
                } else if (event.isUp() || event.isCancel()) {
                    mediaPlayer.endSeeking();
                } // else if
            } // onTouch
            slider.onTouchExit: {
                mediaPlayer.endSeeking();
            }
            slider.onImmediateValueChanged: {
                mediaPlayer.customSeek(immediateValue)
            }

            placeholder.text: qsTrId("loading_")

            translationY: OrientationSupport.orientation == UIOrientation.Landscape ? -LayoutConstants.ACTION_BAR_HEIGHT_L : -LayoutConstants.ACTION_BAR_HEIGHT_P
            //translationY: -160
        }

    }

    function showError(code) {
        var res = undefined;
        switch (code) {
            case MediaError.None:
                return;

            case MediaError.Write:
            case MediaError.UnsupportedValue:
            case MediaError.UnsupportedMediaType:
            case MediaError.UnsupportedOperation:
                res = qsTrId("unable_to_play_media");
                break;

            case MediaError.DrmProtected:
            case MediaError.DrmNoRights:
            case MediaError.DrmCorruptedDataStore:
            case MediaError.DrmOutputRestricted:
            case MediaError.DrmHdmiOutputRestricted:
            case MediaError.DrmDviOutputRestricted:
            case MediaError.DrmDisplayPortOutputRestricted:
            case MediaError.DrmAnalogVideoOutputRestricted:
            case MediaError.DrmAnalogAudioOutputRestricted:
            case MediaError.DrmToslinkOutputRestricted:
            case MediaError.DrmSpdifOutputRestricted:
            case MediaError.DrmBluetoothOutputRestricted:
            case MediaError.DrmWirelessHdOutputRestricted:
            //case MediaError.DrmExpiredLicense:
                res = qsTrId("media_playback_prohibited_by_drm")
                break;

            case MediaError.Internal:
            case MediaError.SourceUnavailable:
            case MediaError.ResourceCorrupted:
            case MediaError.InvalidParameter:
            //case MediaError.Permission:
            case MediaError.Read:
                res = qsTrId("unable_to_open_media");
                break;

            case MediaError.InvalidState:
            default:
                res = qsTrId("unknown_error");
                break;
        }

        sliderBar.placeholder.errorText = res;
    }

    function getAspectRatioVideoDimensions(videoDimensions) {

        var newWidth = 0;
        var newHeight = 0;

        var wRatio = 0;
        var hRatio = 0;

        var currScreenHeight = layoutHandler.layoutFrame.height;
        var currScreenWidth = layoutHandler.layoutFrame.width;

        wRatio = currScreenWidth / videoDimensions.width;
        hRatio = currScreenHeight / videoDimensions.height;

        // hRatio and wRatio now have the scaling factors for height and width.
        // You want the smallest of the two to ensure that the resulting dimensions
        // fits in the desired frame and maintains the aspect ratio.
        var resizeRatio;
        if (titleBar.scaleType == 0) { /* aspect fit */
            // Min function
            resizeRatio = wRatio < hRatio ? wRatio : hRatio
        } else if (titleBar.scaleType == 1) { /* aspect fill */
            // Max function
            resizeRatio = wRatio > hRatio ? wRatio : hRatio
        } else { /* none */
            resizeRatio = 1
        }

        newHeight = videoDimensions.height * resizeRatio;
        newWidth = videoDimensions.width * resizeRatio;

        // Now call function to resize original image to [newWidth, newHeight]
        // and return the result.
        var newVideoDimensions = {
            "width": newWidth,
            "height": newHeight
        };
        return newVideoDimensions;
    }

    function resizeVideoSurface(newVideoDimensions) {
        videoSurface.preferredWidth = newVideoDimensions.width;
        videoSurface.minWidth = newVideoDimensions.width;
        videoSurface.maxWidth = newVideoDimensions.width;

        videoSurface.preferredHeight = newVideoDimensions.height;
        videoSurface.minHeight = newVideoDimensions.height;
        videoSurface.maxHeight = newVideoDimensions.height;
    }

    attachedObjects: [

        SystemDialog {
            id: errorDialog
            title: qsTrId("media_playback_error")
            cancelButton.enabled: false
            confirmButton.enabled: true
        },
        
        QTimer {
            id: fullscreenTimer
            singleShot: true
            interval: 3000
            onTimeout: {
                console.log("----\tTIMEOUT TIMEOUT")
                if (sliderBar.visible == true) {
                    sliderBar.visible = false;
                    actionBarVisibilityChanged(ChromeVisibility.Hidden);
                }
            }
        },

        ThreadedMediaPlayer {
            id: mediaPlayer

            property int seekState: 0

            statusInterval: 1000
            fullScreenWindow: !sliderBar.visible

            function initSeeking() {
                seekState = 1;
                statusInterval = 0; // reducing the status update to 0; meaning no other updates unless really necessary
            } // initSeeking
            function endSeeking() {
                if (seekState >= 2) {
                    var res = mediaPlayer.seekTime(sliderBar.slider.immediateValue);
                    if (res == MediaError.None || seekState >= 3) {
                        seekState = 4;
                        return; // wait until we get a position update for pending request
                    }
                }
                _endSeeking();
            } // initSeeking
            function _endSeeking() {
                seekState = 0;
                statusInterval = 1000; // setting the status update time to be the default            }
            }
            function customSeek(value) {
                if (seekState == 1 || seekState == 2) {
                    var res = mediaPlayer.seekTime(value);
                    if (res == MediaError.None) {
                        seekState = 4;
                    }
                }
            }

            onSourceUrlChanged: {
                if (sourceUrl !== undefined && sourceUrl != "file://") {
                    mediaPlayer.callMethod(rootPage.autoPlay ? "play" : "prepare");
                } else {
                    callMethod("reset");
                    sliderBar.placeholder.errorText = ""
                }
            }

            onError: {
                rootPage.showError(mediaError)
            }

            onCallFinished: {
                rootPage.showError(mediaError);
            }

            onVideoDimensionsChanged: {
                var newVideoDimensions = getAspectRatioVideoDimensions(videoDimensions);
                resizeVideoSurface(newVideoDimensions);
            }

            onPositionChanged: {
                // Note: If seeking is in progress, the progress slider value is already being changed
                //       So update the slider value, on position updates, only when *not* seeking
                if (seekState != 0) {
                    if (seekState > 4) {
                        seekState --;
                    } else if (seekState == 4) {
                        _endSeeking();
                    } else {
                        seekState = 2;
                    }
                    return; // don't need to update anything
                }
                sliderBar.slider.value = position;
            } // onPositionChanged
            
            onMediaStateChanged: {
                if (mediaState == MediaState.Started && sliderBar.visible) {
                    fullscreenTimer.start();
                } else {
                    fullscreenTimer.stop();
                }
                if (mediaState == MediaState.Stopped) {
                    mediaPlayer.fullScreenWindow = false;
                }
                rootPage.mediaStateChanged(mediaState);
            }

            /*onMetaDataChanged: {
             * console.log("---------------------------------MetaData: " + JSON.stringify(metaData))
             * }
             * 
             * onMediaStateChanged: {
             * if (mediaState == MediaState.Started) {
             * console.log("--------------- mediaPlayer Started");
             * } else if (mediaState == MediaState.Paused) {
             * console.log("--------------- mediaPlayer Paused");
             * } else if (mediaState == MediaState.Stopped) {
             * console.log("--------------- mediaPlayer Stopped");
             * } else if (mediaState == MediaState.Unprepared) {
             * console.log("--------------- mediaPlayer Unprepared");
             * } else if (mediaState == MediaState.Prepared) {
             * console.log("--------------- mediaPlayer Prepared");
             * }
             * } // onMediaStateChanged*/

        } // MediaPlayer

    ] // attachedObjects

}
