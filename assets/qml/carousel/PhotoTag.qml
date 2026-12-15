import bb.cascades 1.0
import "../controls"

CustomContainer { id: root
    property bool showDeleteButton: false
    property real tagX
    property real tagY
    property string uid
    property alias text: label.text
    setA11ySettings: false

    signal nameClicked
    signal deleteButtonClicked
    
    minHeight: 50; maxHeight: 50

    layout: DockLayout {}
    
    ImageView {
        imageSource: "asset:///images/carousel/chrome-tap-to-tag-tip.amd"
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
    }
    
    Container { id: tagContainer
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        
        layout: StackLayout { orientation: LayoutOrientation.LeftToRight }
        leftPadding: 16
        rightPadding: 14
        
        CustomContainer {
            verticalAlignment: VerticalAlignment.Center
            bottomPadding: 2
            a11yName: label.text
            onClicked: {
                root.nameClicked();
            }

            Label { id: label
                rightMargin: 0
                maxWidth: 500

                text: "User Name"
                textStyle {
                    color: Color.White
                    fontSize: FontSize.PointValue
                    fontSizeValue: 6
                    fontWeight: FontWeight.W500
                }
            }
        }

        CustomContainer { id: deleteTagButton
            layout: DockLayout{}
            verticalAlignment: VerticalAlignment.Center
            a11yName: "Delete " + label.text

            onClicked: {
                root.deleteButtonClicked()
            }

            visible: showDeleteButton
            leftPadding: 10; topPadding: 10; bottomPadding: 10
            
            ImageView {
                imageSource: "asset:///images/carousel/tag-cross@2x.png"

                minWidth: 26; maxWidth: 26; minHeight: 26; maxHeight: 26;
            }
        }
    }
}
