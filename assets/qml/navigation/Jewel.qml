import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../controls"
import "../.."

Container {
    id: jewel
    signal clicked
    signal backKeyClicked
    
    property bool allowActive: true
    property bool highlighted : false
    property bool constantHighlight: false
    property int count: 0
    property real badgeTranslationX: 0
    property real badgeTranslationY: 0
    property string onSource: "asset:///images/navigation/jewel_friends_on.png"
    property string offSource: "asset:///images/navigation/jewel_friends_off.png"
    
    property alias badgeFontSize: badge.textFontSizeValue

    property string a11yName: ""
    property string a11yDescription: ""
    property alias tapHandler: tapHandler

    property real iconSize: conMan.source.getPropertyByName("jewelSidebarIconSize")
    property real width: 0
    
    property real sidePadding: conMan.source.getPropertyByName("jewelSidebarIconSidePadding")
    leftPadding: sidePadding
    rightPadding: sidePadding
    
    signal wantsHighlightChanged(bool wantsHighlight)
    
    function setDefaultFocus() {
        compatibilityManager.setLocallyFocused(jewel, true);
    }

    attachedObjects: [
        ConstantsManager { id: conMan },
        A11yLoader {
            id: a11yLoader
        },
        LayoutUpdateHandler {
            onLayoutFrameChanged: {
                width = layoutFrame.width;
            }
        }
    ]
    
    layout: DockLayout {}
    
    onCountChanged: {
        badge.visible = ( count > 0 );
        badge.title = (count > 99) ? qsTrId("number").replace("%1", "99") : count;
        constantHighlight = ( count > 0 );
        
        if (count > 99) {
            badgeTranslationX = conMan.source.getPropertyByName("jewelBadgeTranslationXGreaterThanNinetyNine");
        } else if (count > 9) {
            badgeTranslationX = conMan.source.getPropertyByName("jewelBadgeTranslationXGreaterThanNine");
        }
    }
    
    onWantsHighlightChanged : {
        // wantsHighlight is a bool property from the wantsHighlightChanged signal emitted by the navigation object
        // see compatibilityManager.emitSignalOnWantsHighlightChanged and signal wantsHighlightChanged for details
         if (wantsHighlight) {
            jewel.background = compatibilityManager.getHighlightPrimaryColor(jewel); 
        } else {
            jewel.resetBackground();
        }
    }
    
    onCreationCompleted: {
        if (jewel.accessibility != undefined) {
            jewel.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/a11yCustomButton.qml", jewel);
        }
        compatibilityManager.setFocusable(jewel, true);
        compatibilityManager.emitSignalOnBackKey(jewel);
        compatibilityManager.emitSignalOnWantsHighlightChanged(jewel);
        compatibilityManager.setDefaultHighlightEnabled(jewel, false);
    }
    

    
    clipContentToBounds: false
    overlapTouchPolicy: OverlapTouchPolicy.Allow
    
    horizontalAlignment: HorizontalAlignment.Center
    verticalAlignment: VerticalAlignment.Center
    
    ImageView { id: glow
        imageSource: "asset:///images/navigation/jewel_glow.png"
        visible: false
        
        minWidth:        iconSize
        preferredWidth:  iconSize
        maxWidth:        iconSize
        minHeight:       iconSize
        preferredHeight: iconSize
        maxHeight:       iconSize
    }
    
    ImageView { id: icon
        imageSource: (jewel.highlighted || constantHighlight) ? jewel.onSource : jewel.offSource
        
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Center
        
        scalingMethod: ScalingMethod.AspectFit
        
        minWidth : iconSize
        maxWidth : iconSize
        
        preferredHeight: iconSize
        preferredWidth: iconSize
    }

    CustomButton { id: badge
        visible : false

        shadowColor: Color.create("#d00000")
        shadowOffset: 1
        verticalAlignment: VerticalAlignment.Top
        horizontalAlignment: HorizontalAlignment.Right
        overlapTouchPolicy: OverlapTouchPolicy.Allow
        
        paddingTop : 5
        paddingBottom : 5
        paddingRight : 5
        paddingLeft : 5
        textOffsetY: -2
        translationX: jewel.badgeTranslationX
        translationY: jewel.badgeTranslationY

        bgNormal: "asset:///images/navigation/jewel_badge.amd"
        bgPressed: "asset:///images/navigation/jewel_badge.amd"
    
        textColor: Color.White
        textFontWeight : FontWeight.W500
        textFontSizeValue: 6
        
        onCreationCompleted: {
            compatibilityManager.setFocusable(badge, false)
        }
    }
    
    property bool touched : false
    onTouch: {
        if (event.touchType == TouchType.Down) {
            glow.visible = allowActive;
            touched = true;
        } else if (event.touchType == TouchType.Up && touched == true) {
            glow.visible = false;
            touched = false;
        } else if (event.touchType == TouchType.Cancel) {
            glow.visible = false;
            touched = false;
        }
    }
    
    gestureHandlers: [
        TapHandler {
            id: tapHandler
            onTapped: {
                if (allowActive){
                    /*
                     * This fixes the highlighting issue where the highlight behavior would
                     * be strange when alternating between the trackpad and touch screen
                     * Both the touch and trackpad go through the TapHandler, so the highlighting
                     * is only done here now.
                     * 
                     * The touch still goes thorough onTouch, so the remaining logic allow the
                     * 'press' highlight to still happen when using your finger
                     */
                    jewel.highlighted = !jewel.highlighted
                    jewel.clicked();
                }
            }
        }
    ]
}
