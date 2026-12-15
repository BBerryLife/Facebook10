import bb.cascades 1.0
import "../controls"
import "../.."
import "../../constants.js" as Constants

Container {
    id: root
    
    signal audienceClicked
    signal targetChangeClicked
    
    function requestAudienceButtonFocus() {
        audienceButton.requestFocus();
    }
    
    function requestTargetButtonFocus() {
        targetButton.requestFocus();
    }
    
    property int mode: 0
    property alias title: topLabel.text
    
    property alias audienceSource: audience.imageSource
    property bool audienceLoaded: true
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    minHeight:       conMan.source.getPropertyByName("composerAttachmentBarHeight")
    preferredHeight: conMan.source.getPropertyByName("composerAttachmentBarHeight")
    maxHeight:       conMan.source.getPropertyByName("composerAttachmentBarHeight")
    
    attachedObjects: ConstantsManager { id: conMan }
    
    layout: DockLayout {
    }
    
    onCreationCompleted: {
        compatibilityManager.setNavigationLeftAllowed(root, false);
        compatibilityManager.setNavigationRightAllowed(root, false);
    }
    
    Container { //Dropdown selections
        bottomMargin: 0
        verticalAlignment: VerticalAlignment.Fill
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        Container {
            id: targetButton
            leftPadding: 20
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            verticalAlignment: VerticalAlignment.Fill
            
            onCreationCompleted: {
                compatibilityManager.setFocusable(targetButton, true);
            }
            
            CustomLabel {
                verticalAlignment: VerticalAlignment.Center
                id: topLabel
                text: qsTrId("on_your_own_timeline")
                textStyle.fontWeight: FontWeight.W500
                textStyle.color: Color.create(Constants.DARK_DESCRIPTION_TEXT_COLOR)
                shadowOffset: 2
                shadowColor: Color.White
            }
            ImageView {
                verticalAlignment: VerticalAlignment.Center
                imageSource: "asset:///images/composer/audience_arrow.png"
            }
            gestureHandlers: TapHandler {
                onTapped: {
                    root.targetChangeClicked();
                }
            }
        }
        Container {
            layoutProperties: StackLayoutProperties {
                id: fillerLayoutProperty
                spaceQuota: 1
            }
        }
        Container {
            id: audienceButtonContainer
            visible: mode == 0
            verticalAlignment: VerticalAlignment.Fill
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            Container { // Divider
                background: Color.LightGray
                minWidth: 1
                maxWidth: 1
                verticalAlignment: VerticalAlignment.Fill
            }
            Container { // Button Area
                id: audienceButton
                
                leftPadding: 20
                rightPadding: 20
                verticalAlignment: VerticalAlignment.Fill
                layout: DockLayout { }
                
                onCreationCompleted: {
                    compatibilityManager.setFocusable(audienceButton, true);
                }
                
                Container {
                    visible: audienceSpinner.running
                    leftPadding: 55/2
                    rightPadding: 55/2
                    verticalAlignment: VerticalAlignment.Center
                    ActivityIndicator {
                        id: audienceSpinner
                        running: !root.audienceLoaded
                        visible: running
                    }
                }
                Container { // Button
                    visible: !audienceSpinner.running
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    verticalAlignment: VerticalAlignment.Center
                    ImageView {
                        id: audience
                        rightMargin: 0
                        imageSource: "asset:///images/composer/audience_only_me.png"
                    }
                    ImageView {
                        leftMargin: 10
                        imageSource: "asset:///images/composer/audience_arrow.png"
                    }
                }
                gestureHandlers: TapHandler {
                    onTapped: {
                        root.audienceClicked();
                    }
                }
            }
        }
    }
}

