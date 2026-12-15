import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../../"
import "../controls"

Container { id: root
    property bool allowLastActive: false
    property int imageCount: 0
    property string a11yName: titleLabel.text;
    property string a11yDescription: ""

    function setTitle(title) {
        titleLabel.text = title;
    }

    function setPictureCount(value) {
        imageCount = Math.max(1, Math.min(value, 3));
    }

    function setStatus(status) {
        switch (status) {
            case 0: // Online
                statusImageView.imageSource = "asset:///images/divebar/status_online.png";
                allowLastActive = false;
                statusImageView.preferredWidth = conMan.source.getPropertyByName("divebarOnlineStatusIconSize");
                statusImageView.preferredHeight = conMan.source.getPropertyByName("divebarOnlineStatusIconSize");
                break;
            case 1: // Idle
                statusImageView.imageSource = "asset:///images/divebar/status_idle_mobile_2.png";
                allowLastActive = true;
                statusImageView.preferredWidth = conMan.source.getPropertyByName("divebarMobileStatusIconSize");
                statusImageView.preferredHeight = conMan.source.getPropertyByName("divebarMobileStatusIconSize");
                break;
            case 2: // Offline
            case 3: // Error
                statusImageView.imageSource = "";
                allowLastActive = false;
        }
    }

    function setLastActive(text) {
        lastActiveLabel.text = text;
    }

    function testLookAndFeel() {
        titleLabel.text = "User Name"
    }

    onCreationCompleted: {
//        testLookAndFeel();
		if (root.accessibility !== undefined) {
		    root.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11yListItem.qml", root);
		}
    }
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        ImagePaintDefinition {
            id: backgroundPaint
            repeatPattern: RepeatPattern.X
            imageSource: "asset:///images/navCellBackground.png"
        },
        A11yLoader { id: a11yLoader }
    ]
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    minHeight: conMan.source.getPropertyByName("sidebarItemHeight")
    maxHeight: conMan.source.getPropertyByName("sidebarItemHeight")
    background: backgroundPaint.imagePaint
    Container {
        id: imageContainer
        leftMargin: 0
        verticalAlignment: VerticalAlignment.Fill
        layout: DockLayout {
        }
        Container {
            visible: root.imageCount > 0
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            verticalAlignment: VerticalAlignment.Fill
            background: Color.White
            minWidth: conMan.source.getPropertyByName("sidebarItemHeight")
            maxWidth: conMan.source.getPropertyByName("sidebarItemHeight")
            ImageView {
                objectName: "leftMash"
                verticalAlignment: VerticalAlignment.Fill
                imageSource: "asset:///images/profile.png"
                scalingMethod: ScalingMethod.AspectFill
                rightMargin: 1
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
            }
            Container {
                visible: root.imageCount > 1
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
                leftMargin: 1
                ImageView {
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    objectName: "topMash"
                    horizontalAlignment: HorizontalAlignment.Fill
                    imageSource: "asset:///images/profile.png"
                    scalingMethod: ScalingMethod.AspectFill
                    bottomMargin: 1
                }
                ImageView {
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    visible: root.imageCount > 2
                    objectName: "bottomMash"
                    horizontalAlignment: HorizontalAlignment.Fill
                    imageSource: "asset:///images/profile.png"
                    scalingMethod: ScalingMethod.AspectFill
                    topMargin: 1
                }
            }
        }
    }
    Container { id: textContainer
        leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        verticalAlignment: VerticalAlignment.Fill
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }
        layout: DockLayout { }
        
        CustomLabel { id: titleLabel
            verticalAlignment: VerticalAlignment.Center
            textColor: Color.create("#c4ccda")
            shadowColor: Color.create("#000000")
            shadowOffset: 1
        }
    }
    Container { id: lastActiveContainer
        rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
        verticalAlignment: VerticalAlignment.Fill
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        visible: statusImageView.imageSource != ""
        
        CustomLabel { id: lastActiveLabel
            visible: allowLastActive && text.length > 0
            verticalAlignment: VerticalAlignment.Center
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 6.5
            textColor: Color.create("#7a8191")
            shadowColor: Color.create("#000000")
            shadowOffset: 1
            rightMargin: 0
        }
        ImageView { id: statusImageView
            leftMargin: 0
            verticalAlignment: VerticalAlignment.Center
            scalingMethod: ScalingMethod.AspectFit
        }
    }
    
    onTouch: {
        if (enabled) {
            if (event.isDown()) {
                backgroundPaint.imageSource = "asset:///images/navCellBackgroundSelected.png"
            } else if (event.isUp() || event.isCancel()) {
                backgroundPaint.imageSource = "asset:///images/navCellBackground.png"
            }
        }
    }
}
