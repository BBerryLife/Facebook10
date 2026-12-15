import bb.cascades 1.0
import "../controls"
import "../.."
import "../../constants.js" as Constants

CustomContainer { id: root
    property alias name: nameLabel.text
    property alias time: timeLabel.text
    property bool boldTime: false
    
    property alias extraInfo: extraInfoLabel.text
    property bool isLoadMore: true
    property alias loading: loadingIndicator.running

	property real containerWidth: dd.screenWidth

	property string eventType: ""
    onEventTypeChanged: root.updateA11yName()

    a11yName: ""
    a11yConsumeEvent: false

    function updateA11yName() {
        var a11yString = "";

        if (root.isLoadMore) {
            a11yString = qsTrId("load_more");
        } else {
            if (root.eventType == "A") {
                a11yString = qsTrId("upcomingeventbasicinfo_listitem_screenreader_name").arg(nameLabel.text).arg(timeLabel.text);
            } else if (root.eventType == "B") {
                a11yString = qsTrId("birthdayeventbasicinfo_listitem_screenreader_name").arg(nameLabel.text).arg(timeLabel.text);
            } else {
                a11yString = qsTrId("pasteventbasicinfo_listitem_screenreader_name").arg(nameLabel.text).arg(timeLabel.text);
            }

            if (extraInfoLabel.visible) {
                if (root.eventType == "B") {
                    a11yString += (", " + qsTrId("birthdayeventextrainfo_listitem_screenreader_name").arg(extraInfoLabel.text));
                } else {
                    a11yString += (", " + extraInfoLabel.text);
                }
            }

            a11yString += ":"; // This adds a pause in the screen reader
        }

        root.a11yName = a11yString;
    }

    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        OrientationHandler {
            id: handler
            onCreationCompleted: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
            onOrientationAboutToChange: {
                if (orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                } else if (orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                }
            }
        }
    ]
    
    onClicked: {
        if (isLoadMore) {
            loading = true;
        }
    }

    CustomDivider {
    }

	Container {
		visible: root.isLoadMore
		horizontalAlignment: HorizontalAlignment.Center

        background: root.isClicked ? Color.create(Constants.LIST_CELL_BACKGROUND_HIGHLIGHT) : Color.create("#f8f8f8")

        minWidth:       containerWidth
        preferredWidth: containerWidth
        maxWidth:       containerWidth

        minHeight:       conMan.source.getPropertyByName("eventCellHeight") - 30
        preferredHeight: conMan.source.getPropertyByName("eventCellHeight") - 30
        maxHeight:       conMan.source.getPropertyByName("eventCellHeight") - 30

		leftPadding: 20
		rightPadding: 20
        
        layout: DockLayout {
        }
        
        Container {
        	verticalAlignment: VerticalAlignment.Center
        	horizontalAlignment: HorizontalAlignment.Center
	        	
	        layout: StackLayout {
	            orientation: LayoutOrientation.LeftToRight
	        }
	        	
	        Label {
	        	text: qsTrId("load_more")
	
	            textStyle.fontSize: FontSize.PointValue
	            textStyle.fontSizeValue: 14
	            textStyle.fontWeight: FontWeight.W500
	            textStyle.color: root.isClicked ? Color.White : Color.create("#B9BBB5")
	        }
	        
	        ActivityIndicator {
	            id: loadingIndicator
	            visible: running
	            
	            verticalAlignment: VerticalAlignment.Center
	        }
        }
    }

    Container {
        visible: !root.isLoadMore
        
        background: root.isClicked ? Color.create(Constants.LIST_CELL_BACKGROUND_HIGHLIGHT) : Color.White
        rightPadding: 20
        horizontalAlignment: HorizontalAlignment.Fill

        layout: StackLayout {
            orientation: LayoutOrientation.LeftToRight
        }

        ImageView { objectName: "imageView"
            imageSource: "asset:///images/events/eventplaceholder.png"

            minWidth:        conMan.source.getPropertyByName("eventCellHeight")
            preferredWidth:  conMan.source.getPropertyByName("eventCellHeight")
            maxWidth:        conMan.source.getPropertyByName("eventCellHeight")
            minHeight:       conMan.source.getPropertyByName("eventCellHeight")
            preferredHeight: conMan.source.getPropertyByName("eventCellHeight")
            maxHeight:       conMan.source.getPropertyByName("eventCellHeight")

            scalingMethod: ScalingMethod.AspectFill
            verticalAlignment: VerticalAlignment.Fill
        }

        Container {
            verticalAlignment: VerticalAlignment.Center
            leftPadding: 10
            
            layoutProperties: StackLayoutProperties {
                spaceQuota: 1.0
            }
            
            Label {
                id: nameLabel
                text: "{name}"

                verticalAlignment: VerticalAlignment.Bottom

				bottomMargin: 0

                textStyle.color: root.isClicked ? Color.White : Color.Black
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 8
                textStyle.fontWeight: FontWeight.W500

                onTextChanged: root.updateA11yName()
            }
            Label {
                id: timeLabel
                text: "{time}"
                visible: text.length > 0

                bottomMargin: 0
                topMargin: 0

                textStyle.color: root.isClicked ? Color.White : Color.Gray
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 6
                textStyle.fontWeight: root.boldTime ? FontWeight.W500 : FontWeight.Normal

                onTextChanged: root.updateA11yName()
            }

            Label {
                id: extraInfoLabel
                text: "{extra}"
                visible: text.length > 0

                bottomMargin: 0
                topMargin: 0

                textStyle.color: root.isClicked ? Color.White : Color.Gray
                textStyle.fontSize: FontSize.PointValue
                textStyle.fontSizeValue: 6

                onTextChanged: root.updateA11yName()
            }
        }
    }

    CustomDivider {
    }
}
