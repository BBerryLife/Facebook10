import bb.cascades 1.0
import "../.."

Container {
    layout: StackLayout {
    }

	attachedObjects: DisplayDimensions { id: dd }

    preferredWidth: dd.screenWidth

    topMargin: 0
    bottomMargin: 0
    
    Container {
        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }
    
        leftPadding: 20
        
        preferredHeight: 150
        preferredWidth: dd.screenWidth

        topMargin: 0
        bottomMargin: 0

        ActivityIndicator {
            verticalAlignment: VerticalAlignment.Center
            rightMargin: 0
        
            opacity: 1
        }

        Label {
            id: moreNearbyLabel
            verticalAlignment: VerticalAlignment.Center
            leftMargin: 10
            text: qsTrId("load_more") //qsTr("More Nearby Places...")
            textStyle.color: Color.create("#0099FF")
            textStyle.fontWeight: FontWeight.W500
        }
    }

    Divider {
        topMargin: 0
        bottomMargin: 0
        opacity: 0.4
    }

    property bool clicked: false
    onTouch: {
        if (event.isDown ()) {
            background = Color.create("#0099FF");
            moreNearbyLabel.textStyle.color = Color.White;
            
            clicked = true
        } else if (event.isUp ()) {
            background = Color.Transparent;
            moreNearbyLabel.textStyle.color = Color.create("#0099FF");
            
            clicked = false
        } else if (event.isCancel ()) {
            background = Color.Transparent;
            moreNearbyLabel.textStyle.color = Color.create("#0099FF");
            
            clicked = false
        }
    }
}

