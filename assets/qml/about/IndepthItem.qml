import bb.cascades 1.0
import "../../constants.js" as Constants

Container {
    id: root
    
    property variant textHighlightColor: Color.Black
    property variant backgroundColor: Color.White
    property string objectId
    
    property alias title: title.text
    property alias subtitle: subtitle.text
    property alias description: description.text
    
    signal clicked(string objectId)

    background: backgroundColor
    horizontalAlignment: HorizontalAlignment.Fill
    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        topPadding: 20
        bottomPadding: 24
        leftPadding: 16
        rightPadding: 16
        Container {
            topPadding: 8
            leftPadding: 10
            Container {
                id: pictureBorder
                topPadding: 2
                bottomPadding: topPadding
                leftPadding: topPadding
                rightPadding: topPadding
                background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
                
                Container {
                    background: Color.White
                    ImageView {
                        objectName: "image"
                        imageSource: "asset:///images/photoSquareHuge.png"
                        preferredWidth: 100
                        preferredHeight: 100
                    }            
                }

            }
        }
        Container {
            leftPadding: 30
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
            Label {
                id: title
                text: "Title"
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: Constants.ABOUT_ITEM_FONT_SIZE
                textStyle.fontWeight: FontWeight.W500
                textStyle.color: Color.create(Constants.ABOUT_ITEM_TITLE_COLOR)
                topMargin: Constants.ABOUT_ITEM_FONT_VERTICAL_MARGIN
                bottomMargin: Constants.ABOUT_ITEM_FONT_VERTICAL_MARGIN
                multiline: true
                visible: (text != "") 
                
                property bool clicked: false
                onTouch: {
                    if (event.isDown()) {
                        title.textStyle.color = textHighlightColor;
                        title.clicked = true
                    } else if (event.isUp()) {
                        title.textStyle.color = Color.create(Constants.ABOUT_ITEM_TITLE_COLOR);
                        if (title.clicked == true) root.clicked(root.objectId);
                        title.clicked = false
                    } else if (event.isCancel()) {
                        title.textStyle.color = Color.create(Constants.ABOUT_ITEM_TITLE_COLOR);
                        title.clicked = false
                    }
                }

            }
            Label {
                id: subtitle
                text: "Subtitle line1\nline2"
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: Constants.ABOUT_ITEM_FONT_SIZE
                textStyle.color: Color.create(Constants.ABOUT_ITEM_SUBTITLE_COLOR)
                topMargin: Constants.ABOUT_ITEM_FONT_VERTICAL_MARGIN
                bottomMargin: Constants.ABOUT_ITEM_FONT_VERTICAL_MARGIN
                multiline: true
                visible: (text != "") 
            }
            Label {
                id: description
                text: "Some really long description here, oh here there ahhaha."
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: Constants.ABOUT_ITEM_FONT_SIZE
                textStyle.color: Color.Black
                topMargin: Constants.ABOUT_ITEM_FONT_VERTICAL_MARGIN
                bottomMargin: Constants.ABOUT_ITEM_FONT_VERTICAL_MARGIN
                multiline: true
                visible: (text != "") 
            }
        }
    }
    Container {
        preferredHeight: 2.0
        background: Color.create(Constants.NEWSFEED_BACKGROUND_COLOR)
        horizontalAlignment: HorizontalAlignment.Fill
    }
}
