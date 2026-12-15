import bb.cascades 1.2

/**
 * The header bar for post screens that includes Upload and Cancel buttons. 
 * @copyright
 * Copyright Research In Motion Limited, 2012-2012
 * Research In Motion Limited. All rights reserved.
*/
Container {
    layout: DockLayout { }
    id: postHeaderContainer
    objectName: "postHeaderContainer"
    horizontalAlignment: HorizontalAlignment.Fill
    
    ImageView {
        horizontalAlignment: HorizontalAlignment.Center
        verticalAlignment: VerticalAlignment.Top
	    id: titleBarBackground
	    imageSource: "asset:///images/top-action-bar-background.png"
	    preferredHeight: ui.du(13.0)
	    minHeight: preferredHeight
	}

	Container {
        id: buttonContainer
        objectName: "buttonContainer"
        topPadding: ui.du(1.5)
        bottomPadding: ui.du(0.5)
        leftPadding: ui.du(0.8)
        rightPadding: ui.du(0.8)
        layout: DockLayout {
	    }
	    
	    // background: Color.Green
        horizontalAlignment: HorizontalAlignment.Fill
        Container {
            layout: StackLayout {
                orientation: LayoutOrientation.LeftToRight
            }
            Button {
                objectName: "cancelBtn"
                text: qsTr("Cancel") + Retranslate.onLanguageChanged
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
            }

            Container {
                layout: DockLayout { }
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 2
                }
                minHeight: ui.du(11.0)
                maxHeight: minHeight
		          // background: Color.Green
                Label {
                    text: _shareTitle
                    textStyle.base: SystemDefaults.TextStyles.TitleText
                    // textStyle.alignment: TextAlignment.Center
		            horizontalAlignment: HorizontalAlignment.Center
		            verticalAlignment: VerticalAlignment.Center
                }
            }
            
            Button {
                objectName: "uploadBtn"
                text: _shareActionName
                layoutProperties: StackLayoutProperties {
                    spaceQuota: 1
                }
		        animations: [
		            SequentialAnimation {
	                    id: buttonBulge
		                ScaleTransition {
		                    fromX: ui.du(0.1)
		                    toX: ui.du(0.1)
		                    duration: 500
		                }
	                    ScaleTransition {
	                        toX: ui.du(0.135)
	                        toY: ui.du(0.135)
	                        duration: 250
	                    }
	                    ScaleTransition {
	                        toX: ui.du(0.1)
	                        toY: ui.du(0.1)
	                        duration: 250
	                    }
		            }
	            ]
            }
        }
    }
}