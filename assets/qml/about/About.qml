import bb.cascades 1.0
import "../../constants.js" as Constants
import "../controls"

Container {
    id: rootContainer
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
    property bool hasContact: false
    
    function addItem(type, value, extra) {
        hasContact = true;
        var contactItem = contactItemDefinition.createObject(bodyContainer);
        contactItem.type = type;
        contactItem.value = value;
        contactItem.extra = extra;
        bodyContainer.add(contactItem);
        
        return contactItem
    }
    
    function addHeading(text) {
        var heading = headingDefinition.createObject(bodyContainer);
        heading.text = text;
        bodyContainer.add(heading);
    }
    
    function addIndepthItem() {
        var indepthItem = indepthItemDefinition.createObject(bodyContainer);
        bodyContainer.add(indepthItem);
    }
    
    function addNode(node) {
        bodyContainer.add(node);
    }
    
    function addTextBox(text) {
        var textBox = textBoxDefinition.createObject(bodyContainer);
        textBox.text = text;
        bodyContainer.add(textBox);
    }
    
    function startLoading() {
        loadingIndicator.start();
        loadingIndicator.visible = true;
    }
    
    function stopLoading() {
        loadingIndicator.stop();
        loadingIndicator.visible = false;
    }
    
    Container {
        background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        layout: DockLayout {
        }
        ScrollView {
            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill
            Container {
                horizontalAlignment: HorizontalAlignment.Fill
                id: bodyContainer
            }
        }
        ActivityIndicator {
            id: loadingIndicator
            objectName: "loadingIndicator"
            preferredWidth: 100
            preferredHeight: 100
            minHeight: 100
            minWidth: 100
            horizontalAlignment: HorizontalAlignment.Center
            verticalAlignment: VerticalAlignment.Center
            opacity: 1.0
        }
    }

    attachedObjects: [
        ComponentDefinition {
            id: contactItemDefinition
            content: SmallItem {}
        },
        ComponentDefinition {
            id: headingDefinition
            content: CustomLabel {
                textColor: Color.create(Constants.ABOUT_HEADING_TEXT_COLOR)
                shadowColor: Color.create(Constants.ABOUT_HEADING_TEXT_SHADOW_COLOR)
                shadowOffset: 2
                text: "yeah!"
                leftPadding: 22
                topPadding: 14
                bottomPadding: 14
                verticalAlignment: VerticalAlignment.Center
                textStyle.fontWeight: FontWeight.W500
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: Constants.ABOUT_HEADING_FONT_SIZE
            }
        },
        ComponentDefinition {
            id: indepthItemDefinition
            content: IndepthItem {
            }
        },
        ComponentDefinition {
            id: textBoxDefinition
            content: Container {
                property alias text: textLabel.text
                background: Color.White
                topPadding: Constants.ABOUT_TEXT_BOX_PADDING;
                bottomPadding: Constants.ABOUT_TEXT_BOX_PADDING;
                leftPadding: Constants.ABOUT_TEXT_BOX_PADDING;
                rightPadding: Constants.ABOUT_TEXT_BOX_PADDING
                layout: StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                Label {
                    id: textLabel
                    multiline: true
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1.0
                    }
                    textStyle {
                        fontSize: FontSize.PointValue
                        fontSizeValue: Constants.ABOUT_TEXT_BOX_FONT_SIZE
                    }
                }
            }
        }
    ]

    onCreationCompleted: {
//        addTextBox("I'm a U.S. politician, a Democratic Party senator from Georgia.\n\nAugustus Octavius Bacon was born in Bryan County, Georgia. He graduated in 1859 from the University of Georgia (UGA) in Athens, Georgia, and from the UGA School of Law in its inaugural class of graduates in 1860.");
//        addTextBox("Hey");
//        addHeading("Work");
//        addIndepthItem();
//        addHeading("Education");
//        addIndepthItem();
//        addHeading("Contact");
//        addItem("Mobile", "(1) 1234565670");
//        addItem("Home", "(1) 9876543219");
//        stopLoading();
    }
}
