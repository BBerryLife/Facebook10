import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../../constants.js" as Constants
import "../controls"
import "../.."

CustomContainer { id: root
    property alias name: nameLabel.text
    property string userid: ""
    
    property bool showDividers: true
    property bool isRunning: false
    
    property real containerWidth: dd.screenWidth
    
    signal pokeBackClicked(string id)
    signal removePokeClicked(string id)
    signal nameClicked(string id)
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        A11yLoader { id: a11yLoader },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
        }
    ]
    
    onCreationCompleted: {
        if (root.accessibility !== undefined) {
            root.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11yListItem.qml", root);
        }
    }
    
    property string a11yName: root.name
    property string a11yDescription: ""
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    topMargin: 0
    bottomMargin: 0
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    Container {
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }
        Container {
            id: topDivider
            visible: root.showDividers
            
            preferredHeight: 1
            minHeight: 1
            maxHeight: 1
            
            horizontalAlignment: HorizontalAlignment.Fill
            background: Color.create(Constants.LIST_DIVIDER_COLOR)
        }
        
        Container { id: pictureAndNameContainer
            
            minWidth: root.containerWidth
            maxWidth: root.containerWidth
            
            horizontalAlignment: HorizontalAlignment.Fill
            
            topMargin: 0
            bottomMargin: 0
            rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            
            ImageView { objectName: "profileImageView"
                preferredHeight: conMan.source.getPropertyByName("defaultElaborateItemHeight")
                preferredWidth:  conMan.source.getPropertyByName("defaultElaborateItemHeight")
                rightMargin: conMan.source.getPropertyByName("defaultMediumPadding")
                
                imageSource: "asset:///images/personHuge.png"
                scalingMethod: ScalingMethod.AspectFill
            }
            
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                
                Container {
                    CustomContainer {
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: -1.0
                        }
                        Label {
                            id: nameLabel
                            text: "__NAME__"
                            textStyle.color: Color.create(Constants.LINK_TEXT_COLOR);
                            textStyle.fontWeight: FontWeight.W500
                        }
                        
                        onClicked: {
                            if(!root.isRunning) {
                                nameClicked(root.userid);
                            }
                        }
                        
                        bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
                    }
                    Container {
                        topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                        leftPadding: conMan.source.getPropertyByName("defaultLargePadding") * 3
                        
                        visible: root.isRunning
                        
                        horizontalAlignment: HorizontalAlignment.Left
                        
                        ActivityIndicator {
                            id: pokingIndicator
                             
                            visible: root.isRunning
                            running: root.isRunning
                        }
                    }
                    Container {
                        visible: !root.isRunning
                        
                        layoutProperties: StackLayoutProperties {
                            spaceQuota: 1.0
                        }
                        
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        CustomButton {
                            id: pokeButton
                            bgNormal: "asset:///images/navigation/bar_button.amd"
                            bgPressed: "asset:///images/navigation/bar_button_pressed.amd"
                            imageSource: "asset:///images/uib/ic_poke.png"
                            title: qsTrId("poke_back")
                            
                            minHeight: conMan.source.getPropertyByName("defaultOverlayButtonHeight")
                            maxHeight: conMan.source.getPropertyByName("defaultOverlayButtonHeight")
                            
                            paddingRight: conMan.source.getPropertyByName("defaultOverlayButtonSidePadding")                           
                            imageScalingMethod: ScalingMethod.AspectFit
                            
                            onClicked: {
                                pokeBackClicked(root.userid);
                                root.isRunning = true;
                            }
                        }
                        ImageButton {
                            id: cancelButton
                            defaultImageSource: "asset:///images/pokes/removeButton.png"
                            pressedImageSource: "asset:///images/pokes/removeButtonPressed.png"
                            
                            minHeight: conMan.source.getPropertyByName("defaultOverlayButtonHeight")
                            maxHeight: conMan.source.getPropertyByName("defaultOverlayButtonHeight")
                            
                            minWidth: conMan.source.getPropertyByName("defaultOverlayButtonHeight")
                            maxWidth: conMan.source.getPropertyByName("defaultOverlayButtonHeight")
                            
                            onClicked: {
                                removePokeClicked(root.userid);
                                root.isRunning = true;
                            }
                        }
                    }
                }
            }
        }
        
        Container {
            id: bottomDivider
            visible: root.showDividers
            
            preferredHeight: 1
            minHeight: 1
            maxHeight: 1
            
            horizontalAlignment: HorizontalAlignment.Fill
            background: Color.create(Constants.LIST_DIVIDER_COLOR)
        }
    }
}
