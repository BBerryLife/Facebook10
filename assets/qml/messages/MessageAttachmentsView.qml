import bb.cascades 1.0

Container {
    id : root
    
    function clear() {
        root.removeAll();
    }
    
    function addAttachment(name, link, icon) {
        var control = attachment.createObject();
        control.updateName(name, link);
        control.image = icon;
        root.add(control);
        return control;
    }

    attachedObjects: [
        ComponentDefinition {
            id: attachment
            Container {
                property alias image : fileIcon.imageSource
                property alias text : fileName.text

                function updateName(name, link) {
                    fileName.text = 
                       '<html>'.concat(
                       '<a style="text-decoration:none; font-weight:500; color:#566b95" href="',
                       link,
                       '"><![CDATA[',
                       name,
                       ']]>',
                       '</a>',
                       '</html>');
                }
                
                layout : StackLayout {
                    orientation: LayoutOrientation.LeftToRight
                }
                
                topMargin: 5
                
                ImageView {
                    id: fileIcon
                    minHeight: 42
                    minWidth: 38
                    rightMargin: 0
                    verticalAlignment: VerticalAlignment.Center
                }

                Label {
                    leftMargin: 10
                    id: fileName
                    objectName: "label"
                    verticalAlignment: VerticalAlignment.Center
                    translationY: -2
                    textStyle {
                        fontSize: FontSize.PointValue
                        fontSizeValue: 6
                        fontWeight: FontWeight.W500
                        
                    }
                }
            }
        }
    ]
}
