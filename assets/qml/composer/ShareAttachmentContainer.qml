import bb.cascades 1.0
import "../.."
import "../controls"

Container { id: root
    
    property bool isCard: false
    
    property alias audienceLoaded: bar.audienceLoaded
    property alias audienceSource: bar.audienceSource
    property alias mode: bar.mode
    property alias title: bar.title
    
    property alias audienceContainerOpen: audienceContainer.visible;
    
    minHeight: conMan.source.getPropertyByName("composerAttachmentBarHeight")
    background: bgPaint.imagePaint
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    
    layout: DockLayout {
    }
    
    signal audienceClicked
    signal targetChangeClicked(int type)
    
    signal audienceContainerOpened
    
    signal barVisibilityChanged(bool visible)
    
    // done to reduce runtime qml errors
    signal takePhotoClicked()
    signal photoLibraryClicked()
    
    function addAudienceList(view) {
        audienceContainer.removeAll();
        audienceContainer.add(view);
    }
    
    function showBar() {
        attachmentBarFadeIn.play();
        root.barVisibilityChanged(true);
    }
    
    function showAudienceList() {
        audienceListFadeIn.play();
        root.barVisibilityChanged(false);
    }
    
    function requestAudienceButtonFocus() {
        bar.requestAudienceButtonFocus();
    }
    
    function showShareTargetList() {
        sharingTargetFadeIn.play();
        root.barVisibilityChanged(false);
    }
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        ImagePaintDefinition {
            id: bgPaint
            imageSource: "asset:///images/composer/background.amd"
        }
    ]
    animations: [
        ParallelAnimation {
            id: attachmentBarFadeIn
            animations: [
                FadeTransition {
                    target: audienceContainer
                    fromOpacity: audienceContainer.opacity
                    toOpacity: 0.0
                    duration: 250
                },
                FadeTransition {
                    target: bar
                    fromOpacity: bar.opacity
                    toOpacity: 1.0
                    duration: 250
                },
                FadeTransition {
                    target: shareTarget
                    fromOpacity: shareTarget.opacity
                    toOpacity: 0.0
                    duration: 250
                }
            ]
        },
        ParallelAnimation {
            id: audienceListFadeIn
            animations: [
                FadeTransition {
                    target: bar
                    fromOpacity: bar.opacity
                    toOpacity: 0.0
                    duration: 250
                },
                FadeTransition {
                    target: audienceContainer
                    fromOpacity: audienceContainer.opacity
                    toOpacity: 1.0
                    duration: 250
                },
                FadeTransition {
                    target: shareTarget
                    fromOpacity: shareTarget.opacity
                    toOpacity: 0.0
                    duration: 250
                }
            ]
        },
        ParallelAnimation {
            id: sharingTargetFadeIn
            animations: [
                FadeTransition {
                    target: bar
                    fromOpacity: bar.opacity
                    toOpacity: 0.0
                    duration: 250
                },
                FadeTransition {
                    target: audienceContainer
                    fromOpacity: audienceContainer.opacity
                    toOpacity: 0.0
                    duration: 250
                },
                FadeTransition {
                    target: shareTarget
                    fromOpacity: shareTarget.opacity
                    toOpacity: 1.0
                    duration: 250
                }
            ]
        }
    ]
    
    ShareAttachmentBar {
        id: bar
        topPadding: 2
        visible: opacity != 0.0
        
        onTargetChangeClicked: {
            root.showShareTargetList();
        }
        
        onAudienceClicked: {
            root.audienceClicked();
        }
    }
    
    Container {
        id: audienceContainer
        horizontalAlignment: HorizontalAlignment.Fill
        
        topPadding: 5
        opacity: 0.0
        visible: opacity != 0.0
        
        onOpacityChanged: {
            //This is a piece of the connection going from the Composer/ShareAttachmentContainer and the
            //individual list items that make it up. 
            //
            //See src/composer/AudienceCell.cpp constructor for full explanation
            if(opacity == 1.0) {
                //after this audience container has been opened, we send a trigger to set
                //the focus to the currently selected item
                root.audienceContainerOpened();
            }
        }
        
        preferredHeight: conMan.source.getPropertyByName("composerAudienceMinHeight")
    }
    
    Container {
        id: shareTarget
        horizontalAlignment: HorizontalAlignment.Fill
        
        topPadding: 5
        visible: opacity != 0.0
        opacity: 0.0
        
        preferredHeight: conMan.source.getPropertyByName("composerAudienceMinHeight")
        
        signal backKeyClicked();
        
        onCreationCompleted: {
            compatibilityManager.emitSignalOnBackKey(shareTarget);
        }
        
        onBackKeyClicked: {
            console.log("ShareAttachmentContainer, onBackKeyClicked: ", "Back hardkey pressed");
            showBar();
            bar.requestTargetButtonFocus();
        }
        
        onVisibleChanged: {
            if(visible) {
                if(root.mode == 0) {
                    ownTimelineItem.requestFocus();
                } else if(root.mode == 1) {
                    friendsTimelineItem.requestFocus();
                } else if(root.mode == 2) {
                    groupItem.requestFocus();
                } else {
                    pageItem.requestFocus();
                }
            }
        }
        
        SharePickerItem {
            id: ownTimelineItem
            selected: root.mode == 0
            text: qsTrId("on_your_own_timeline")
            
            onClicked: {
                root.targetChangeClicked(0);
            }
        }
        SharePickerItem {
            id: friendsTimelineItem
            selected: root.mode == 1
            text: qsTrId("on_a_friends_timeline")
            
            onClicked: {
                root.targetChangeClicked(1);
            }
        }
        SharePickerItem {
            id: groupItem
            selected: root.mode == 2
            text: qsTrId("in_a_group")
            
            onClicked: {
                root.targetChangeClicked(2);
            }
        }
        SharePickerItem {
            id: pageItem
            selected: root.mode == 3
            text: qsTrId("on_a_page") 
            
            onClicked: {
                root.targetChangeClicked(3);
            }
        }
    }
}

