import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../controls"

Container {
    id: root
    signal dismiss
    
    property bool isRtL : false
    
    //: Intro to a list of new features, i.e. Now you are able to do the following things
    //% "Now you can:"
    property string introText_nowYouCanColon: qsTrId("nux_now_you_can_colon");
    
    //: Intro text for new features and improvements
    //% "This release brings even more improvements to the user experience in addition to bug fixes."
    property string introText: qsTrId("nux_this_release_brings_even_more_improvements_to_user_experience_bug_fixes")

    background: Color.create("#dee0ec")
    clipContentToBounds: false
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Center
    
    property string a11yName: titleLabel.text
    
    layout: DockLayout {
    }
    Container {
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Bottom
        background: imagePaint.imagePaint
        preferredHeight: 6
        translationY: 6
        attachedObjects: [
            ImagePaintDefinition {
                id: imagePaint
                imageSource: "asset:///images/publisher/shadow.png"
                repeatPattern: RepeatPattern.X
            }
        ]
    }
    Container {
        topPadding: 20
        bottomPadding: 20
        leftPadding: 20
        rightPadding: 20
        
        Container {
            leftPadding: root.isRtL ? 60: 10
            rightPadding: root.isRtL ? 10: 60
            bottomMargin: 30
            
            layout: StackLayout {
                orientation: root.isRtL ? LayoutOrientation.RightToLeft : LayoutOrientation.LeftToRight
            }
            ImageView {
                verticalAlignment: VerticalAlignment.Center
                rightMargin: 20
                minHeight: 100
                minWidth: 100
                maxHeight: 100
                maxWidth: 100
                imageSource: "asset:///images/like_icon.png"
                scaleX: root.isRtL ? -1 : 1
            }
            CustomLabel {
                id: titleLabel
                verticalAlignment: VerticalAlignment.Center
                text: qsTrId("stay_connected_to_your_friends_with_facebook_for_blackberry_10")
                textColor: Color.Black
                shadowColor: Color.White
                shadowOffset: 2
                horizontalAlignment: HorizontalAlignment.Fill
                multiline: true
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 7.5
                textStyle.fontWeight: FontWeight.W500
            }
        }
        Container {
            id: content
            leftPadding: 10
            rightPadding: 10
            verticalAlignment: VerticalAlignment.Center
            
            CustomLabel {
                id: introTextLabel
                verticalAlignment: VerticalAlignment.Center
                text: root.introText
                textColor: Color.Black
                horizontalAlignment: HorizontalAlignment.Fill
                multiline: true
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 7
                bottomPadding: 15
            }
            CustomLabel {
                id: introTextNowYouCan
                verticalAlignment: VerticalAlignment.Center
                text: root.introText_nowYouCanColon
                textColor: Color.Black
                horizontalAlignment: HorizontalAlignment.Fill
                multiline: true
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 7
                bottomPadding: 15
            }
        }
    }
    Container {
        id: closeDlgContainer
        topPadding: 30
        rightPadding: 30
        bottomPadding: 30
        leftPadding: 30
        horizontalAlignment: root.isRtL ? HorizontalAlignment.Left : HorizontalAlignment.Right
        
        property alias tapHandler: tapHandler
        property string a11yName: qsTrId("close")

        onCreationCompleted: {
            if (closeDlgContainer.accessibility !== undefined) {
                closeDlgContainer.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/a11yCustomButton.qml", closeDlgContainer);
            }
            compatibilityManager.setFocusable(closeDlgContainer, true);            
        }

        ImageView {            
            scalingMethod: ScalingMethod.Fill
            imageSource: "asset:///images/composer/uploaderCancelBtn.png"
        }
        
        gestureHandlers: [
            TapHandler {
                id: tapHandler
                onTapped: {
                    root.dismiss();
                }
            }
        ]
        
    }

    attachedObjects: [
        ComponentDefinition {
            id: pointDefinition
            UserEducationPoint {
                isRtl: root.isRtL
            }
        },
        A11yLoader { id: a11yLoader }
    ]
    function addPoint(text) {
        var pointView = pointDefinition.createObject(content)
        pointView.text = text;
        content.add(pointView)
        root.a11yName += " : " + text
    }
    onCreationCompleted: {
        //: Summary of a new feature to allow the user to share a photo from the full screen view
        //% "Share a photo from its full screen view"
        addPoint(qsTrId("nux_share_photo_from_full_screen_view"));
        
        //: Summary of a new feature to allow the user to access options from the ellipsis icon
        //% "Access existing full screen photo options using the ellipsis icon in addition to press and hold"
        addPoint(qsTrId("nux_access_full_screen_photo_options_using_ellipsis_in_addition_to_press_hold"));
        
        //: Summary of a new feature to allow the user to edit and delete his comments using a pencil icon button
        //% "Use the pencil icon to edit/delete your comments in addition to press and hold"
        addPoint(qsTrId("nux_use_pencil_icon_edit_delete_comments_in_addition_to_press_hold"));
        
        //: Summary of a new feature to notify the user when his comments are mirrored to external (non-Facebook) websites
        //% "Know when your posted comments are mirrored to other websites"
        addPoint(qsTrId("nux_know_when_comments_mirrored_to_other_websites"));

        console.log(Qt.application.layoutDirection);

        if (root.accessibility !== undefined) {
            root.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11yCustomContainer.qml", root);
            a11yLoader.enableA11y(closeDlgContainer);
        }        
        compatibilityManager.setFocusable(root, false);
        
    }
    
}
