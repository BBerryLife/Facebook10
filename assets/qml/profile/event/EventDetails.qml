import bb.cascades 1.0
import bb.cascades.maps 1.0
import "../.."
import "../../.."
import "../../../constants.js" as Constants

Container {
    id: root
    objectName: "eventsDetails"
    
    horizontalAlignment: HorizontalAlignment.Fill
    
    property alias when: whenSection.text
    property alias where: whereSection.text
    property alias details: detailsLabel.text
    property alias host: hostLabel.text
    property int privacy: 0
    
    property real longitude: 360
    property real latitude: 360
    
    signal mapClicked
    signal navClicked
    
//    onCreationCompleted: {
//        details = "This is some kind of description for this page description. ASHSKDf ASKJHF SKDJHF sDKFJ HSKDJFh kajshf "
//        host = "<html>Hosted by Andy Shen</html>"
//        privacy = "Friends of Guests H BLAHB BLAH BLAH BLAH H BLAHB BLAH BLAH BLAH "
//        when = "Monday, BLAH BLAH BLAH BLAHB BLAH BLAH BLAH H "
//    }
    
    attachedObjects: [
        ImagePaintDefinition {
            id: top
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Top_angora.amd"
        },
        ImagePaintDefinition {
            id: bottom
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Background_Grey_Bottom_angora.amd"
        },
        ImagePaintDefinition {
            id: separator
            repeatPattern: RepeatPattern.XY
            imageSource: "asset:///images/feed/permalink/newsfeed_Permalink_Separator_Top_angora.png"
        },
        ConstantsManager { id: conMan },
        ComponentDefinition {
            id: mapViewComponent
            
            MapView {
                id: mapView
                latitude: root.latitude
                longitude: root.longitude
                
                minHeight: conMan.source.getPropertyByName("eventMapHeight")
                maxHeight: conMan.source.getPropertyByName("eventMapHeight")
                
                horizontalAlignment: HorizontalAlignment.Fill
                
                touchPropagationMode: TouchPropagationMode.None
            }
        }
    ]
    
    function addMapView() {
        mapContainer.visible = true;
        mapInnerContainer.insert(0, mapViewComponent.createObject());
    }
    
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        
        topPadding: conMan.source.getPropertyByName("defaultLargePadding")
        background: top.imagePaint
        
        Container {
            implicitLayoutAnimationsEnabled: false
            background: bottom.imagePaint
            horizontalAlignment: HorizontalAlignment.Fill
            layout: DockLayout {
            }
            leftPadding: conMan.source.getPropertyByName("defaultXLargePadding")
            rightPadding: conMan.source.getPropertyByName("defaultXLargePadding")
            bottomPadding: conMan.source.getPropertyByName("defaultXLargePadding")
            
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                implicitLayoutAnimationsEnabled: false
                Container {
                    id: whereContainer
                    objectName: "whereContainer"
                    visible: whereSection.text.length > 0
                    bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
                    horizontalAlignment: HorizontalAlignment.Fill
                        
                    Container {
                        id: mapContainer
                        gestureHandlers: TapHandler {
                            onTapped: {
                                root.mapClicked();
                            }
                        }
                        horizontalAlignment: HorizontalAlignment.Fill
                        visible: false
                        
                        Container {
                            id: mapInnerContainer
                            layout: DockLayout { }
                            
                            minHeight: conMan.source.getPropertyByName("eventMapHeight")
                            maxHeight: conMan.source.getPropertyByName("eventMapHeight")
                            
                            horizontalAlignment: HorizontalAlignment.Fill
                            
                            ImageView {
                                id: imageMapView
                                objectName: "imageMapView"
                                horizontalAlignment: HorizontalAlignment.Fill
                                
                                minHeight: conMan.source.getPropertyByName("eventMapHeight")
                                maxHeight: conMan.source.getPropertyByName("eventMapHeight")
                                
                                visible: root.latitude == 360 || root.longitude == 360
                                
                                onImageChanged: {
                                    if(image) {
                                        mapContainer.visible = true;
                                    }
                                }
                            }
                            
                            ImageView {
                                imageSource: "asset:///images/events/event_map_location.png"
                                horizontalAlignment: HorizontalAlignment.Center
                                verticalAlignment: VerticalAlignment.Center
                            }
                        }
                    }
                    Container {
                        layout: StackLayout {
                            orientation: LayoutOrientation.LeftToRight
                        }
                        Label {
                            id: whereSection
                            objectName: "whereSection"
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 7.0
                            }
                            textStyle {
                                fontSize: FontSize.PointValue
                                fontSizeValue: 7
                                color: Color.create(Constants.PAGE_DESCRIPTION_TEXT_COLOR)
                            }
                            multiline: true
                        }
                        Container {
                            visible: mapContainer.visible
                            topPadding: conMan.source.getPropertyByName("defaultSmallPadding")
                            layoutProperties: StackLayoutProperties {
                                spaceQuota: 1.0
                            }
                            Button {
                                imageSource: "asset:///images/events/event_nav.png"
                                onClicked: {
                                    root.navClicked();
                                }
                            }
                        }
                    }
                }
                Container {
                    background: separator.imagePaint
                    horizontalAlignment: HorizontalAlignment.Fill
                    visible: whereContainer.visible
                    minHeight: 2
                    preferredHeight: 2
                    maxHeight: 2
                }
                Container {
                    id: privacyContainer
                    
                    topPadding: whereContainer.visible ? conMan.source.getPropertyByName("defaultSmallPadding") : 0
                    bottomPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
                    
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                        
                    ImageView {
                        //icon
                        imageSource: {
                            switch (root.privacy) {
                                case 0 :
                                    "asset:///images/events/event_audience_everyone.png"
                                    break;
                                case 1:
                                    "asset:///images/events/event_audience_friends.png"
                                    break;
                                case 2:
                                    "asset:///images/events/event_audience_invite.png"
                                    break;
                            }
                        }
                        verticalAlignment: VerticalAlignment.Center
                        scalingMethod: ScalingMethod.AspectFit
                        minHeight: conMan.source.getPropertyByName("defaultMediumIconSize")
                        preferredHeight: conMan.source.getPropertyByName("defaultMediumIconSize")
                        maxHeight: conMan.source.getPropertyByName("defaultMediumIconSize")
                        minWidth: conMan.source.getPropertyByName("defaultMediumIconSize")
                        preferredWidth: conMan.source.getPropertyByName("defaultMediumIconSize")
                        maxWidth: conMan.source.getPropertyByName("defaultMediumIconSize")
                    }
                    
                    Label {
                        id: privacyLabel
                        text: {
                            switch (root.privacy) {
                                case 0 :
                                    qsTrId("public_event");
                                    break;
                                case 1:
                                    qsTrId("friends_of_guests");
                                    break;
                                case 2:
                                    qsTrId("invite_only");
                                    break;
                            }
                        }
                        textStyle {
                            fontSize: FontSize.PointValue
                            fontSizeValue: 7
                            color: Color.create(Constants.PAGE_DESCRIPTION_TEXT_COLOR)
                        }
                        verticalAlignment: VerticalAlignment.Center
                    }
                }
                Container {
                    id: whenContainer
                    implicitLayoutAnimationsEnabled: false
                    topPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
                    bottomPadding: conMan.source.getPropertyByName("defaultMediumPadding")
                    
                    layout: StackLayout {
                        orientation: LayoutOrientation.LeftToRight
                    }
                    verticalAlignment: VerticalAlignment.Center
                    
                    Container {
                        topPadding: conMan.source.getPropertyByName("defaultXSmallPadding")
                        ImageView {
                            //icon
                            imageSource: "asset:///images/events/time_icon@2x.png"
                            scalingMethod: ScalingMethod.AspectFit
                            minHeight: conMan.source.getPropertyByName("defaultMediumIconSize")
                            preferredHeight: conMan.source.getPropertyByName("defaultMediumIconSize")
                            maxHeight: conMan.source.getPropertyByName("defaultMediumIconSize")
                            minWidth: conMan.source.getPropertyByName("defaultMediumIconSize")
                            preferredWidth: conMan.source.getPropertyByName("defaultMediumIconSize")
                            maxWidth: conMan.source.getPropertyByName("defaultMediumIconSize")
                        }
                        
                        verticalAlignment: VerticalAlignment.Fill
                    }
                    Label {
                        id: whenSection
                        objectName: "whenSection"
                        verticalAlignment: VerticalAlignment.Center
                        textStyle {
                            fontSize: FontSize.PointValue
                            fontSizeValue: 7
                            color: Color.create(Constants.PAGE_DESCRIPTION_TEXT_COLOR)
                        }
                        multiline: true
                    }
                }
                Container {
                    background: separator.imagePaint
                    horizontalAlignment: HorizontalAlignment.Fill
                    visible: detailsLabel.visible
                    minHeight: 2
                    preferredHeight: 2
                    maxHeight: 2
                }
                Label {
                    id: detailsLabel
                    visible: text != "<html></html>"
                    bottomMargin: seeMoreLabel.visible ? conMan.source.getPropertyByName("defaultSmallPadding") : conMan.source.getPropertyByName("defaultMediumPadding")
                    textStyle {
                        fontSize: FontSize.PointValue
                        fontSizeValue: 7
                        color: Color.create(Constants.PAGE_DESCRIPTION_TEXT_COLOR)
                    }
                    multiline: true
                    //TODO: figure out elegant way to truncate details
                    autoSize.maxLineCount: 6
                    
                    gestureHandlers: TapHandler {
                        onTapped: {
                            if(detailsLabel.autoSize.maxLineCount > 0) {
                                detailsLabel.autoSize.maxLineCount = -1;
                                seeMoreLabel.visible = false;
                            } else {
                                detailsLabel.autoSize.maxLineCount = 6;
                                seeMoreLabel.visible = true;
                            }
                        }
                    }
                    
                    implicitLayoutAnimationsEnabled: false
                }
                
                Label {
                    id: seeMoreLabel
                    visible: detailsLabel.visible
                    
                    bottomMargin: conMan.source.getPropertyByName("defaultMediumPadding")
                    
                    text: qsTrId("see_more")
                    textStyle {
                        fontSize: FontSize.PointValue
                        fontSizeValue: 7
                        color: Color.create(Constants.PAGE_DESCRIPTION_TEXT_COLOR)
                    }
                    
                    gestureHandlers: TapHandler {
                        onTapped: {
                            if(detailsLabel.autoSize.maxLineCount > 0) {
                                detailsLabel.autoSize.maxLineCount = -1;
                                seeMoreLabel.visible = false;
                            } else {
                                detailsLabel.autoSize.maxLineCount = 6;
                                seeMoreLabel.visible = true;
                            }
                        }
                    }
                }
                
                Container {
                    background: separator.imagePaint
                    horizontalAlignment: HorizontalAlignment.Fill
                    implicitLayoutAnimationsEnabled: false
                    
                    minHeight: 2
                    preferredHeight: 2
                    maxHeight: 2
                }
                Label {
                    id: hostLabel
                    objectName: "hostLabel"
                    textStyle {
                        fontSize: FontSize.PointValue
                        fontSizeValue: 7
                        color: Color.create(Constants.PAGE_DESCRIPTION_TEXT_COLOR)
                    }
                    topMargin: conMan.source.getPropertyByName("defaultSmallPadding")
                    implicitLayoutAnimationsEnabled: false
                }
            }
        }
    }
}
