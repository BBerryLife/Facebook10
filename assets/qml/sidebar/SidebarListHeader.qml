import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../.."
import "../controls"
import "../../constants.js" as Constants

Container {
    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        A11yLoader { id: a11yLoader }
    ]
    
    function setText(title) {
        titleView.text = title.toUpperCase();
    }
    function setIsExpandable(expandable) {
        isExpandable = expandable;
    }
    function setIsExpanded(expanded) {
        isExpanded = expanded;
    }
    
    layout: DockLayout {
    }
    background: Color.Black

    preferredWidth: dd.screenWidth
    minHeight:       conMan.source.getPropertyByName("sidebarHeaderItemHeight")
    preferredHeight: conMan.source.getPropertyByName("sidebarHeaderItemHeight")
    maxHeight:       conMan.source.getPropertyByName("sidebarHeaderItemHeight")

    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    
    ImageView {
        id: divider
        imageSource: "asset:///images/navCellDivider.png"
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        opacity: clicked ? 0.8 : 1
        onCreationCompleted: {
            if (divider.accessibility != undefined) {
                a11yLoader.disableA11y(divider);
            }
        }
        
        attachedObjects: [
            ImplicitAnimationController {
                propertyName: "opacity"
                enabled: false
            }
        ]
    }
    
    Container {
        verticalAlignment: VerticalAlignment.Center
        horizontalAlignment: HorizontalAlignment.Fill
        
        leftPadding: conMan.source.getPropertyByName("sidebarHeaderItemLeftPadding")
        rightPadding: conMan.source.getPropertyByName("sidebarHeaderItemRightPadding")
        
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight

        }
        CustomLabel {
            id: titleView
            text: "HEADER"
            
            maxWidth: Qt.sideBarWidth
            
            textColor: Color.create("#9ca4b3")
            shadowColor: Color.create("#000000")
            shadowOffset: 1

			property alias a11yName: titleView.text
			property string a11yDescription: ""
            property alias tapHandler: tapHandler
            
            onCreationCompleted: {
                if (titleView.accessibility != undefined) {
                    titleView.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11ySidebarHeader.qml", titleView);
                }
            }
            
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: conMan.source.getPropertyByName("sidebarHeaderItemFontSizeValue")
            textStyle.fontWeight: FontWeight.W500

            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
        }
        
        Container {
            id: arrowContainer
            layout: DockLayout {}
            property string a11yName: isExpandable? ((isExpanded ? qsTrId("sidebarcollapse_button_screenreader_name") : qsTrId("sidebarexpand_button_screenreader_name")) + titleView.text) : ""
            property string a11yDescription: ""
            property alias tapHandler: tapHandler
            property bool a11yConsumeEvent: false
            verticalAlignment: VerticalAlignment.Center

            layoutProperties: StackLayoutProperties {
                spaceQuota: -1
            }
            
            onCreationCompleted: {
                if (arrowContainer.accessibility != undefined) {
                    arrowContainer.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/a11yCustomButton.qml", arrowContainer);
                }
            }
            ImageView {  id: arrow
                imageSource: isExpanded ? "asset:///images/FBMenuSectionHeaderArrowSelected.png" : "asset:///images/FBMenuSectionHeaderArrow.png"
                scalingMethod: ScalingMethod.Fill
                
                verticalAlignment: VerticalAlignment.Center
                preferredWidth: conMan.source.getPropertyByName("sidebarHeaderArrowSize")
                preferredHeight: conMan.source.getPropertyByName("sidebarHeaderArrowSize")
                visible: isExpandable ? true : false
            
                layoutProperties: StackLayoutProperties {
                    spaceQuota: -1
                }
            }
        }
    }
    
    property bool isExpandable: true
    property bool isExpanded: false
    property bool clicked : false

    onTouch: {
        if (!isExpandable) return;

        if (event.isDown()) {
            clicked = true;
        } else if (event.isUp() || event.isCancel()) {
            clicked = false;
        }
    }
    
    gestureHandlers: [
        TapHandler {
            id: tapHandler
            onTapped: {
                if (isExpandable) {
                    isExpanded = !isExpanded;
                }
            }
        }
    ]
}
