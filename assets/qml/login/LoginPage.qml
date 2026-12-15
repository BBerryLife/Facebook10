import bb.cascades 1.0
import "../.."

Container {
    id: root
    property bool topNavigationVisible: false
    property bool bottomNavigationVisible: false
    
    signal createAccountClicked
    signal retryClicked
    
	function handleAttemptingLogin() {
        ssoSpinner.start();
        ssoSpinner.visible = true;
        loginOptions.visible = false;
    }
	
    function handleAccountNotFound() {
        ssoSpinner.visible = false;
        ssoSpinner.stop();
        addAccountButton.visible = true;
        loginOptions.visible = true;
        retryButton.visible = false;
    }
    
    function handleNetworkError() {
        ssoSpinner.visible = false;
        ssoSpinner.stop();
        addAccountButton.visible = false;
        loginOptions.visible = true;
        retryButton.visible = true;
    }
    
    function hideLoginOptions() {
        loginOptions.visible = false;
    }
    
    attachedObjects: ConstantsManager { id: conMan }

    layout: DockLayout {}
    
    ImageView {
        imageSource: "asset:///images/login/background.png"
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        scalingMethod: ScalingMethod.AspectFill
    }
    
    Container {
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Fill
        ImageView {
            id: splashLogo
            imageSource: "asset:///images/login/logo.png"
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Center
            bottomMargin: 50
            preferredHeight: conMan.source.getPropertyByName("loginFacebookLogoHeight")
            preferredWidth: conMan.source.getPropertyByName("loginFacebookLogoWidth")
        }
        ActivityIndicator {
            id: ssoSpinner
            opacity: 1.0
            visible: false
            preferredHeight: conMan.source.getPropertyByName("defaultMediumActivityIndicatorSize")
            verticalAlignment: VerticalAlignment.Center
            horizontalAlignment: HorizontalAlignment.Center
        }

        Container {
            id: loginOptions
            opacity: 1.0
            horizontalAlignment: HorizontalAlignment.Center
            topPadding: 100
            minWidth: conMan.source.getPropertyByName("loginButtonMinWidth")
            
            LoginButton { id: addAccountButton
                preferredHeight: conMan.source.getPropertyByName("defaultButtonHeight")
                title: qsTrId("add_an_account")
                visible: true
                horizontalAlignment: HorizontalAlignment.Fill
                onClicked: {
                    createAccountClicked();
                }
            }
            LoginButton { id: retryButton
                preferredHeight: conMan.source.getPropertyByName("defaultButtonHeight")
                title: qsTrId("retry__generic_retry_button")
                visible: true
                horizontalAlignment: HorizontalAlignment.Fill
                onClicked: {
                    retryClicked();
                }
            }
        }
    }
}
