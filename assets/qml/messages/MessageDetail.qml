import bb.cascades 1.0

Container {
    id: root
    
    signal copyActionItemTriggered(string text)
    
    property alias body: message.body
    property alias senderName: nameLabel.text
    property alias time: timeLabel.text
    property bool isUser: false
    property alias statusText: message.statusText
    property alias readReceiptReceived: message.readReceiptReceived
    
    background: Color.create("#FFE5E9EF")
    
    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill
        
//    onCreationCompleted: {
//        body= "Hello This is a test"
//        senderName = "Andrew Su"
//        time = "Thursday, 13 June 10:03AM"
//    }
    
    
    ScrollView {
        verticalAlignment: VerticalAlignment.Fill
        Container {
            Container {
                topPadding: 15
                leftPadding: 10
                bottomPadding: 25
                
                Label {
                    id: nameLabel
                    
                    bottomMargin: 0
                    
                    textStyle {
                        fontSize: FontSize.PointValue
                        fontSizeValue: 7
                        fontWeight: FontWeight.W500
                        color: Color.create("#6D7280")
                    }
                
                }
                
                Label {
                    id: timeLabel
                    
                    topMargin: 8
                    
                    textStyle {
                        fontSize: FontSize.PointValue
                        fontSizeValue: 7
                        color: Color.create("#6D7280")
                    }
                }
            }
            
            BaseMessage {
                id: message
                
                objectName: "message"
                
                isUser: root.isUser
                isRightAligned: false
                
                isFlipped: isUser
                bubbleEnabled: false
                
                onCopyActionItemTriggered: {
                    root.copyActionItemTriggered(text);
                }
            }
        }
    }
}