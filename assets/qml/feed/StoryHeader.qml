import bb.cascades 1.0
import com.facebook.bb10 1.0

import "../../constants.js" as Constants
import "../controls"
import "../.."

Container { id: storyHeader
    
    property bool indirect: false
    property bool showInfo: true
    property bool showFunctionButton: false
    
    property bool header: false
    property alias headerCount: countLabel.text
    
    property alias story: storyLabel.text
    property alias authorImageSource: storyAuthorImageView.imageSource
    
    property alias time: storyTimeLabel.text
    property string audienceImageSource: ""
    property alias headerActiveTextHandler: storyLabel.activeTextHandler
    
    property string toUserId: "0"
    property string fromUserId: "0"
    
    signal profileSelected(string profileId)
    signal functionButtonClicked()
        
    // Testing
    
//    onCreationCompleted: {
//        testLookAndFeel();
//        indirect = true;
//        header = true;
//        headerCount = "10+";
//        showFunctionButton = true;
//    }

    function testLookAndFeel() {
        story = "John Smith";
        authorImageSource = "asset:///images/FBPersonSquare@2x.png";
        time = "3 hours ago via Facebook for BlackBerry 10";
        audienceImageSource = "asset:///images/composer/audience_world.png";
    }
    
    attachedObjects: [
        A11yLoader { id: a11yLoader },
        ConstantsManager { id: conMan }
    ]

    onIndirectChanged: {
        storyAuthorImageView.visible = !indirect;
        storyInfoContainer.visible = !indirect;
    }
    
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    
    ClickableImageView { id: storyAuthorImageView
        objectName: "storyAuthorImageContainer"
        
        a11yName: storyHeader.story + "," + storyHeader.time

        visible: !indirect
        
        minWidth:        conMan.source.getPropertyByName("defaultSmallProfilePicSize")
        maxWidth:        conMan.source.getPropertyByName("defaultSmallProfilePicSize")
        preferredWidth:  conMan.source.getPropertyByName("defaultSmallProfilePicSize")
        preferredHeight: conMan.source.getPropertyByName("defaultSmallProfilePicSize")
        minHeight:       conMan.source.getPropertyByName("defaultSmallProfilePicSize")
        maxHeight:       conMan.source.getPropertyByName("defaultSmallProfilePicSize")
        
        rightMargin: conMan.source.getPropertyByName("storyAuthorImageRightMargin")
        
        scalingImageMethod: ScalingMethod.AspectFill
        
        onClicked: {
            storyHeader.profileSelected(fromUserId);
        }
    }
    
    Container {
        attachedObjects: [
            TextStyleDefinition { id: storyAuthorFontStyle
                color: Color.Black
                fontSize: FontSize.PointValue
                fontSizeValue: Constants.POST_HEADER_NAME_FONT_SIZE
            },
            TextStyleDefinition { id: storyTimeFontStyle
                color: Color.LightGray
                fontWeight: FontWeight.Normal
                fontSize: FontSize.PointValue
                fontSizeValue: Constants.POST_HEADER_DATE_FONT_SIZE
            }
        ]
        
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        
        Container {
            topMargin: 0
            bottomMargin: 0
            verticalAlignment: VerticalAlignment.Fill
            
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }

            Container { id: storyLabelContainer
                topMargin: 0
                
                function tapHandler(event) {
                    storyHeader.profileSelected(storyHeader.fromUserId);
                }

                property string a11yName: storyHeader.story + "," + storyHeader.time
                property string a11yDescription: ""

                onCreationCompleted: {
                    if (storyLabelContainer.accessibility !== undefined) {
                        storyLabelContainer.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11yStoryHeader.qml", storyLabelContainer);
                    }
                }

                verticalAlignment: VerticalAlignment.Fill
                
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                
                Label { id: storyLabel; objectName: "storyLabel"
                    topMargin: 0
                    
                    multiline: true
                    textStyle.base: storyAuthorFontStyle.style

                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1.0
                    }
                }

                Label { id: countLabel
                    visible: indirect && header && text.length > 0

                    textStyle.base: storyAuthorFontStyle.style
                    verticalAlignment: VerticalAlignment.Center
                    textStyle.color: Color.LightGray
                    // touchPropagationMode.None will block touch notifications from these controls 
                    // to insure the notification goes to storyLabel
                    touchPropagationMode: TouchPropagationMode.None
                }
                
                ImageView { id: navArrow
                    visible: indirect && header

                    horizontalAlignment: HorizontalAlignment.Right
                    verticalAlignment: VerticalAlignment.Center
                    touchPropagationMode: TouchPropagationMode.None

                    imageSource: "asset:///images/timeline/timeline_NavArrowRight.png"
                }
            }
            
            CustomButton { id: functionButton; objectName: "functionButton"
                verticalAlignment: VerticalAlignment.Top
                visible: showFunctionButton
                a11yName: qsTrId("modifypost_button_screenreader_name")
                paddingTop:    conMan.source.getPropertyByName("storyFunctionButtonPadding")
                paddingBottom: conMan.source.getPropertyByName("storyFunctionButtonPadding")
                paddingLeft:   conMan.source.getPropertyByName("storyFunctionButtonPadding")
                paddingRight:  conMan.source.getPropertyByName("storyFunctionButtonPadding")
                minWidth:       conMan.source.getPropertyByName("storyFunctionButtonWidth") // Image width + left & right paddings
                preferredWidth: conMan.source.getPropertyByName("storyFunctionButtonWidth")
                maxWidth:       conMan.source.getPropertyByName("storyFunctionButtonWidth")
                minHeight:       conMan.source.getPropertyByName("storyFunctionButtonHeight") // Image height + top & bottom paddings
                preferredHeight: conMan.source.getPropertyByName("storyFunctionButtonHeight")
                maxHeight:       conMan.source.getPropertyByName("storyFunctionButtonHeight")
                imageSource: "asset:///images/feed/feed_story_chevron.png"
                onClicked: {
                    storyHeader.functionButtonClicked();
                }
            }
        }
        
        Container { id: storyInfoContainer
            horizontalAlignment: HorizontalAlignment.Fill
            
            function tapHandler(event) {
                storyHeader.profileSelected(storyHeader.fromUserId);
            }
            property string a11yName: storyHeader.story + "," + storyHeader.time
            property string a11yDescription: ""

            onCreationCompleted: {
                if (storyInfoContainer.accessibility !== undefined) {
                    storyInfoContainer.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11yStoryHeader.qml", storyInfoContainer);
                }
            }

            visible: ! indirect && showInfo
            
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            
            topMargin: 0
            
            Label { id: storyTimeLabel
                textStyle.base: storyTimeFontStyle.style
                rightMargin: 5
                visible: text.length > 0
                touchPropagationMode: TouchPropagationMode.None
            }
            
            ImageView { id: storyAudienceImageView
                visible: (audienceImageSource.length > 0)
                
                imageSource: audienceImageSource
                
                minWidth:        conMan.source.getPropertyByName("storyHeaderAudienceImageSize")
                preferredWidth:  conMan.source.getPropertyByName("storyHeaderAudienceImageSize")
                maxWidth:        conMan.source.getPropertyByName("storyHeaderAudienceImageSize")
                minHeight:       conMan.source.getPropertyByName("storyHeaderAudienceImageSize")                
                preferredHeight: conMan.source.getPropertyByName("storyHeaderAudienceImageSize")
                maxHeight:       conMan.source.getPropertyByName("storyHeaderAudienceImageSize")
                
                scalingMethod: ScalingMethod.AspectFit
                verticalAlignment: VerticalAlignment.Center
                touchPropagationMode: TouchPropagationMode.None
                
                leftMargin: 0
            }
        }
    }
}
