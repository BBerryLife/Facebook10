import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../controls"
import "../.."
import "../../a11y"

Container {
    id: bar
    
    signal audienceClicked;
    signal cameraClicked;
    signal albumClicked;
    signal friendsClicked;
    signal placesClicked;
    
    function requestAudienceButtonFocus() {
        audienceButton.requestFocus();
    }
    
    property string friendsOn: "asset:///images/composer/friends_active.png"
    property string friendsOff: "asset:///images/composer/friends.png"
    
    property string placesOn: "asset:///images/composer/places_active.png"
    property string placesOff: "asset:///images/composer/places.png"
    
    property string cameraOn: "asset:///images/composer/photo_active.png"
    property string cameraOff: "asset:///images/composer/photo.png"
    
    property string albumOn: "asset:///images/composer/album_selected.png"
    property string albumOff: "asset:///images/composer/album_unselected.png"
    
    property bool friendsActive: false
    property alias friendsVisible: friendsButton.visible
    property bool placesActive: false
    property alias placesVisible: placesButton.visible
    property bool cameraActive: false
    property alias cameraVisible: cameraButton.visible
    property bool albumActive: false
    property alias albumVisible: albumButton.visible
    
    property alias audienceSource: audience.imageSource
    
    property bool audienceVisible: true
    property bool audienceEditable: true
    property bool audienceLoaded: false
    
    minHeight:       conMan.source.getPropertyByName("composerAttachmentBarHeight")
    preferredHeight: conMan.source.getPropertyByName("composerAttachmentBarHeight")
    maxHeight:       conMan.source.getPropertyByName("composerAttachmentBarHeight")
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    attachedObjects: [
        ConstantsManager { id: conMan  },
        A11yLoader {
            id: a11yLoader
        }
    ]
    
    layout: DockLayout {
    }
    
    onCreationCompleted: {
        compatibilityManager.setNavigationLeftAllowed(bar, false);
        compatibilityManager.setNavigationRightAllowed(bar, false);
    }
    
    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        
        horizontalAlignment: HorizontalAlignment.Left
        verticalAlignment: VerticalAlignment.Center
        
        leftPadding: 10

        A11yImageButton { id: friendsButton
            objectName: "friendsButton"
            imageWidth: conMan.source.getPropertyByName("composerAttachmentBarIconWidth")
            imageHeight: conMan.source.getPropertyByName("composerAttachmentBarIconHeight")
            a11yName: qsTrId("tagpeople_button_screenreader_name")
            defaultImageSource: friendsActive ? friendsOn : friendsOff
            pressedImageSource: defaultImageSource
            
            onClicked: {
                bar.friendsClicked();
            }
        }
        
        A11yImageButton { id: placesButton
            objectName: "placesButton"
            imageWidth: conMan.source.getPropertyByName("composerAttachmentBarIconWidth")
            imageHeight: conMan.source.getPropertyByName("composerAttachmentBarIconHeight")
            a11yName: qsTrId("addlocation_button_screenreader_name")
            defaultImageSource: placesActive ? placesOn : placesOff
            pressedImageSource: defaultImageSource
            
            onClicked: {
                bar.placesClicked();
            }
        }
        
        A11yImageButton { id: cameraButton
            objectName: "cameraButton"
            imageWidth: conMan.source.getPropertyByName("composerAttachmentBarIconWidth")
            imageHeight: conMan.source.getPropertyByName("composerAttachmentBarIconHeight")
            a11yName: qsTrId("uploadpicture_button_screenreader_name")
            defaultImageSource: cameraActive ? cameraOn : cameraOff
            pressedImageSource: defaultImageSource
            
            onClicked: {
                bar.cameraClicked();
            }
        }
        
        A11yImageButton { id: albumButton
            objectName: "albumButton"
            imageWidth: conMan.source.getPropertyByName("composerAttachmentBarIconWidth")
            imageHeight: conMan.source.getPropertyByName("composerAttachmentBarIconHeight")
            a11yName: qsTrId("selectalbum_button_screenreader_name")
            defaultImageSource: albumActive ? albumOn : albumOff
            pressedImageSource: defaultImageSource
            
            onClicked: {
                bar.albumClicked();
            }
        }
    }
    
    CustomContainer {
        id: audienceButton
        objectName: "audienceButton"
        horizontalAlignment: HorizontalAlignment.Right
        verticalAlignment: VerticalAlignment.Fill
    
        property string a11yName: qsTrId("setaudience_button_screenreader_name")
        property string a11yDescription: ""

        onClicked: {
            if(audienceLoaded) {
                bar.audienceClicked();
            }
        }
        
        onCreationCompleted: {
            compatibilityManager.setFocusable(audienceButton, true);
            if (audienceButton.accessibility != undefined) {
                audienceButton.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/a11yCustomButton.qml", audienceButton);
            }
        }
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight            
        }
        
        rightPadding: bar.audienceEditable ? 20 : 30
        
        Container {
            id: verticalBar
            visible: bar.audienceVisible
            background: Color.LightGray
            verticalAlignment: VerticalAlignment.Fill
            
            minWidth: 1
            preferredWidth: 1
            maxWidth: 1
            
            rightMargin: bar.audienceEditable ? 20 : 30
        }
        
        Container {
            id: activityIndicator
            verticalAlignment: VerticalAlignment.Center
            leftPadding: bar.audienceEditable ? 55/2 : 11
            rightPadding: bar.audienceEditable ? 55/2 : 11
            
            visible: audienceLoadingIndicator.running
            
            ActivityIndicator {
                id: audienceLoadingIndicator
                visible: running
                
                running: bar.audienceVisible && !bar.audienceLoaded
            }
        }
        
        Container {
            visible: bar.audienceVisible
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Fill
            
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            
            ImageView {
                id: audience
                objectName: "audienceImageView"
                verticalAlignment: VerticalAlignment.Center
                scalingMethod: ScalingMethod.AspectFit
                preferredWidth: conMan.source.getPropertyByName("composerAttachmentBarAudienceWidth")    // We hardcode the max value becaue Facebook does not always give us the exact image size we request.
                preferredHeight: conMan.source.getPropertyByName("composerAttachmentBarAudienceHeight")
                visible: bar.audienceLoaded
                rightMargin: 0
                
                imageSource: "asset:///images/composer/audience_only_me.png"
            }
            
            ImageView {
                id: arrow
                visible: bar.audienceEditable && bar.audienceLoaded
                
                verticalAlignment: VerticalAlignment.Center
                leftMargin: 10
                
                imageSource: "asset:///images/composer/audience_arrow.png"
            }
        }
    }
}

