import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../../"
import "../controls"

Container {
    
    id: root
    
    signal rightItemClicked(int type)
    function setTitle(title) {
        titleLabel.text = title.toUpperCase();
    }

    function setType(type) {
        titleLabel.visible = true
        minHeight = conMan.source.getPropertyByName("sidebarHeaderItemHeight")
        switch (type) {
            case 0: // GroupChat
                addImageView.visible = true;
                editLabel.visible = false;
                //makes the '+' button focusable
                compatibilityManager.setFocusable(rightButton, true);
                break;
            case 1: // Favorites
                addImageView.visible = false;
                editLabel.visible = true;
                //makes the 'Edit' button focusable
                compatibilityManager.setFocusable(rightButton, true);
                break;
            case 2: // Divider
                titleLabel.visible = false
                minHeight = conMan.source.getPropertyByName("sidebarHeaderItemHeight") / 5
                //when it's used as a divider, this field is still there, but just holds and image and is very small
                //we need to prevent it from being focused as it shouldn't be
                compatibilityManager.setFocusable(rightButton, false);
            case 3: // MoreFriends
            default:
                addImageView.visible = false;
                editLabel.visible = false;
        }
    }

    function setRightButtonVisible(value) {
        rightButton.visible = value;
    }
    
    function testLookAndFeel() {
        titleLabel.text = "HEADER";
        editLabel.text = "EDIT"
        editLabel.visible = true;
//        addImageView.visible = true;
    }

    onCreationCompleted: {
//        testLookAndFeel();
        compatibilityManager.setFocusable(root, false);
    }
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        ImagePaintDefinition {
            id: backgroundPaint
            repeatPattern: RepeatPattern.X
            imageSource: "asset:///images/navCellDivider.png" // FIXME: use the correct asset.
        }
    ]
    minHeight: conMan.source.getPropertyByName("sidebarHeaderItemHeight")
    maxHeight: conMan.source.getPropertyByName("defaultMediumPadding")

    background: backgroundPaint.imagePaint
    layout: StackLayout {
        orientation: LayoutOrientation.LeftToRight
    }
    leftPadding: conMan.source.getPropertyByName("sidebarHeaderItemLeftPadding")
    
    Container {
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        verticalAlignment: VerticalAlignment.Fill
        
        CustomLabel { id: titleLabel
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1
            }
            verticalAlignment: VerticalAlignment.Center
            shadowColor: Color.create("#000000")
            shadowOffset: 1
            textStyle.color: Color.create("#9ca4b3")
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: conMan.source.getPropertyByName("sidebarHeaderItemFontSizeValue")
            textStyle.fontWeight: FontWeight.W500
        }
        
        Container { 
            id: rightButton
            verticalAlignment: VerticalAlignment.Fill
            layout: DockLayout { }
            leftPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            rightPadding: conMan.source.getPropertyByName("defaultMediumPadding")
            
            property alias tapHandler: tapHandler
            property string a11yName: (addImageView.visible ? addImageView.a11yName : (editLabel.visible? editLabel.a11yName:"") )
            property string a11yDescription: ""
            
            onCreationCompleted: {
                if (rightButton.accessibility != undefined) {
                    rightButton.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/a11yCustomButton.qml", rightButton);
                    setA11ySettings();
                }
            }
            
            function setA11ySettings() {
                if (addImageView.visible || editLabel.visible) {
                    a11yLoader.enableA11y(rightButton);
                } else {
                    a11yLoader.disableA11y(rightButton);
            	}
            }
            
            ImageView { 
                id: addImageView
                objectName: "addNewGroupChat"
                property string a11yName: qsTrId("newchatgroup_button_screenreader_name")
                visible: false
                verticalAlignment: VerticalAlignment.Center
                horizontalAlignment: HorizontalAlignment.Right
                imageSource: "asset:///images/divebar/header_add.png"
                preferredHeight: conMan.source.getPropertyByName("divebarAddIconDimension")
                preferredWidth:  conMan.source.getPropertyByName("divebarAddIconDimension")
                onVisibleChanged: {
                    rightButton.setA11ySettings();
                }
            }
            
            CustomLabel { 
                id: editLabel
                property string a11yName: editLabel.text + " " + titleLabel.text
                verticalAlignment: VerticalAlignment.Center
                shadowColor: Color.create("#000000")
                shadowOffset: 1
                text: qsTrId("edit__edit_buttonlabel_title_for_chat_divebar").toUpperCase()
                visible: false
                textStyle.color: Color.create("#818999")
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: conMan.source.getPropertyByName("sidebarHeaderItemFontSizeValue")
                textStyle.fontWeight: FontWeight.W500
                onVisibleChanged: {
                    rightButton.setA11ySettings();
                }
            }
            
            gestureHandlers: [
                TapHandler {
                    id: tapHandler
                    onTapped: {
                        rightItemClicked(addImageView.visible ? 0 : editLabel.visible ? 1 : -1);
                    }
                }
            ]
            
            attachedObjects: [
                A11yLoader {
                    id: a11yLoader
                }
            ]
        }

    }
}
