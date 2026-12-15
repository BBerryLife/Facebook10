import bb.cascades 1.0

Container {
    id: root
    
    property alias title: titleLabel.text
    property alias author: authorLabel.text
    property alias snippet: snippetLabel.text
    
    function testLookAndFeel() {
        titleLabel.text = "Title";
        authorLabel.text = "Author";
        snippetLabel.text = "Snippet"
    }
    
    onCreationCompleted: {
//        testLookAndFeel();
        compatibilityManager.setFocusable(root, false);
    }
    
    background: bgPaint.imagePaint
    layout: StackLayout {
        orientation: true ? LayoutOrientation.LeftToRight : LayoutOrientation.RightToLeft
    }

    leftPadding: 20
    rightPadding: 20
    topPadding: 20
    bottomPadding: 20
    ImageView  {
        id: sharedItemImage
        objectName: "sharedItemImageView"
        minWidth: 120
        minHeight: 120
        maxWidth: 120
        maxHeight: 120
        
        imageSource: "asset:///images/photoSquareHuge.png"
        scalingMethod: ScalingMethod.AspectFill
        verticalAlignment: VerticalAlignment.Center
    }
    Container {
        leftMargin: 10
        rightMargin: 10
        layoutProperties: StackLayoutProperties {
            spaceQuota: 1
        }
        Label { id: titleLabel
            visible: text.length > 0
            topMargin: 0
            bottomMargin: 0
            textStyle.color: Color.Black
            textStyle.fontWeight: FontWeight.W500
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 6
        }
        Label { id: authorLabel
            visible: text.length > 0
            topMargin: 0
            bottomMargin: 0
            textStyle.color: Color.Black
            textStyle.fontWeight: FontWeight.Normal
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 6
        }
        Label { id: snippetLabel
            visible: text.length > 0
            topMargin: 0
            bottomMargin: 0
            textStyle.color: Color.DarkGray
            textStyle.fontWeight: FontWeight.Normal
            textStyle.fontSize: FontSize.PointValue
            textStyle.fontSizeValue: 6
            content.flags: TextContentFlag.Emoticons
        }
        
    }

    attachedObjects: [
        ImagePaintDefinition {
            id: bgPaint
            imageSource: "asset:///images/feed/newsfeed_Subattachment_Background_angora.amd"
        }
    ]
}
