import bb.cascades 1.0

Container {
    id: root
    
    property string name: "title"
    property string link: ""
    property alias caption:     shareCaption.text
    property alias description: shareDescription.text
    property alias linkHandler : shareName.activeTextHandler

    property variant greyColor: Color.create("#808080")
    property variant linkColor: Color.create("#566b95")
    
    signal linkClicked(string href)
    
    Container {
        Container {
            
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            
            ImageView {
                objectName: "shareImage"
                imageSource: "asset:///images/photoSquareHuge.png"
                maxHeight: 120
                maxWidth: 120
                minHeight: 120
                minWidth: 120
                scalingMethod: ScalingMethod.AspectFill
                
                onTouch: {
                    if(event.isUp()) {
                        linkClicked(link);
                    }
                }
            }
            
            Container {
                leftPadding: 5
                
                Label {
                    id: shareName
                    objectName : "linkControl"
                    text: root.name
                    bottomMargin: 0
                    multiline: true
                     
                    textStyle {
                        fontSize: FontSize.PointValue
                        fontSizeValue: 6
                        color: linkColor
                        fontWeight: FontWeight.W500
                    }
                    
                    onTouch: {
                        if(event.isUp()) {
                            linkClicked(link);
                        }
                    }
                }
                
                Label {
                    topMargin: 0
                    id: shareCaption
                    multiline: true
                    text: "caption"
                    
                    textStyle {
                        fontSize: FontSize.PointValue
                        fontSizeValue: 6
                        color: greyColor
                    }
                }
            }
        }
        Label {
            topMargin: 5
            id: shareDescription
            multiline: true
            text: "description"
            content.flags: TextContentFlag.Emoticons
            
            textStyle {
                fontSize: FontSize.PointValue
                fontSizeValue: 6
                color: greyColor
            }
        }
    }
}
