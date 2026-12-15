import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../../constants.js" as Constants
import "../controls"
import "../.."

Container { id: root
    property alias threadName : name.text
    property alias snippet: snippetLabel.text
    property alias time: timeLabel.text
    
    property alias icon : threadImage.controls
    
    property bool unread: false
    
    property variant bgUnread : Color.create("#E7EAF2")
    property variant textColor: null
    
    property variant dateColor : Color.create("#596ACC")
    property variant snipColor : Color.create("#878787")
    
    property string unreadSource : "asset:///images/messages/unread.png"
    property string unreadSourceHigh : "asset:///images/messages/unreadSelected.png"

    property string a11yName: qsTrId("message_listitem_screenreader_name").arg(name.text).arg(timeLabel.text);
    property string a11yDescription: ""
    
    default property alias children: threadImage.controls
    
    attachedObjects: [
        ConstantsManager { id: conMan },
        A11yLoader { id: a11yLoader}
    ]
    
    minHeight:       conMan.source.getPropertyByName("defaultElaborateItemHeight")
    preferredHeight: conMan.source.getPropertyByName("defaultElaborateItemHeight")
    maxHeight:       conMan.source.getPropertyByName("defaultElaborateItemHeight")
    
    background: root.unread ? root.bgUnread : Color.White
    
    onUnreadChanged: {
        root.background = root.unread ? root.bgUnread : Color.White
    }
    
    onCreationCompleted: {
        if (root.accessibility !== undefined) {
            root.accessibility = a11yLoader.loadA11ySettings("asset:///a11y/A11yListItem.qml", root);
        }
    }

    Container { id: topBorder
        topMargin: 0
        background: Color.create("#dddddd")
        preferredHeight: 1
        horizontalAlignment: HorizontalAlignment.Fill
    }
    
    Container { id: contentContainer
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }

        Container { id: threadImage
            verticalAlignment: VerticalAlignment.Fill
            rightMargin: conMan.source.getPropertyByName("threadItemImageRightMargin")
            minWidth:       conMan.source.getPropertyByName("defaultElaborateItemHeight")
            preferredWidth: conMan.source.getPropertyByName("defaultElaborateItemHeight")
            maxWidth:       conMan.source.getPropertyByName("defaultElaborateItemHeight")
            layout: DockLayout {}
        }
        
        CustomContainer { id: infoContainer
            verticalAlignment: VerticalAlignment.Fill
            rightPadding: 10
            
            layout: DockLayout { }

            Container { id: nameAndTime
                topPadding: conMan.source.getPropertyByName("threadItemTitleTopPadding")
                layout: StackLayout{
                    orientation: LayoutOrientation.LeftToRight
                }
                Label { id: name
                    verticalAlignment: VerticalAlignment.Bottom
                    layoutProperties: StackLayoutProperties { spaceQuota: 1 }
                    implicitLayoutAnimationsEnabled: false
                    text: "Group Chat Name"
                    textFormat: TextFormat.Plain
                    textStyle {
                        fontSize: FontSize.PointValue
                        fontSizeValue: conMan.source.getPropertyByName("threadItemTitleFontSizeValue")
                        color: root.textColor == null ? Color.Black : root.textColor
                        fontWeight: FontWeight.W500
                    }
                    rightMargin: 0
                }
                Label { id: timeLabel
                    verticalAlignment: VerticalAlignment.Bottom
                    text: "10:38 PM"
                    textStyle {
                        fontSize: FontSize.XSmall
                        color: root.textColor == null ? dateColor : root.textColor
                    }
                    leftMargin: 0
                }
            }
            
            Container { id: snippetAndUnreadDot
                layout: StackLayout { orientation: LayoutOrientation.LeftToRight }
                verticalAlignment: VerticalAlignment.Fill

                Container { id: snippetContainer
                    topPadding: conMan.source.getPropertyByName("threadItemSnippetTopPadding")
                    layoutProperties: StackLayoutProperties {
                        spaceQuota: 1
                    }
                    MultilineLabel { id: snippetLabel
                        maxLines: 2
                        text: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit, sed diam nonummy nibh euismod tincidunt ut laoreet dolore magna aliquam erat volutpat."
                        textFormat: TextFormat.Plain
                        textStyle {
                            fontSize: FontSize.PointValue
                            fontSizeValue: conMan.source.getPropertyByName("threadItemSnippetFontSizeValue")
                            color: root.textColor == null ? snipColor : root.textColor
                        }
                    }
                }
                
                Container { id: unreadDotContainer
                    verticalAlignment: VerticalAlignment.Center
                    topPadding: 1
                    leftPadding: 1
                    rightPadding: 1
                    bottomPadding: 1
                    ImageView { id: unreadDot
                        visible: root.unread
                        opacity: root.unread ? 1.0 : 0
                        imageSource: root.unreadSource
                        minWidth: 26
                        preferredWidth: 26
                        maxWidth: 26
                        minHeight: 26
                        preferredHeight: 26
                        maxHeight: 26
                        scalingMethod: ScalingMethod.AspectFit
                    }
                }
            }
        }
    }

    Container { id: bottomBorder
        topMargin: 0
        background: Color.create("#dddddd")
        preferredHeight: 1
        horizontalAlignment: HorizontalAlignment.Fill
    }

    onTouch: {
        if (event.isDown()) {
            root.textColor = Color.White;
            root.background = Color.create(Constants.LIST_CELL_BACKGROUND_HIGHLIGHT);
            unreadDot.imageSource = unreadSourceHigh;
        } else if (event.isUp() || event.isCancel()) {
            root.textColor = null;
            root.background = unread ? bgUnread : Color.White
            unreadDot.imageSource = unreadSource;
        }
    }
}
