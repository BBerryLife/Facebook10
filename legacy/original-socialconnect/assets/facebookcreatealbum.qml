import bb.cascades 1.4
import "fbconstants.js" as Constants


Container {
    
    layout: DockLayout { }
    background: Color.create(Constants.BUTTON_BACKGROUND_COLOR)
    
    Container {
    
        layout: StackLayout {
        }
    
        ScrollView {     
            id: scrollView     
            scrollViewProperties 
            {         
                scrollMode: ScrollMode.Vertical     
            }
	        // -----------------------------------------------
	        // Main panel...
	        // -----------------------------------------------
	        Container {
	            objectName: "newAlbumPanel"
 
                layout: StackLayout {
	            }

                Container {
                    id: albumContent
                    topPadding: ui.du(3.0)
                    leftPadding: ui.du(1.2)
                    rightPadding: leftPadding
                    bottomPadding: ui.du(2.0)
                    background: Color.White
                    
                    minHeight: _maxHeight - _keyboardHeight - ui.du(10) - ui.du(10.0)
                    
                    horizontalAlignment: (_shareTargetTextDirection == "LeftToRight" ) ? HorizontalAlignment.Left : HorizontalAlignment.Right 

                    TextField {
                        hintText: qsTr("Album Title") + Retranslate.onLanguageChanged
                        objectName: "albumNameField"
                        textStyle.base: SystemDefaults.TextStyles.BodyText
                        horizontalAlignment: albumContent.horizontalAlignment
                        backgroundVisible: false
                    }
                    
                    Divider {
                    }

                    TextArea {
                        objectName: "albumDescriptionTextArea"
                        preferredHeight: ui.du(20.0)
                        hintText: qsTr("Say something about this album.") + Retranslate.onLanguageChanged
                        text: ""
                        textStyle.base: SystemDefaults.TextStyles.BodyText
                        horizontalAlignment: albumContent.horizontalAlignment
                        backgroundVisible: false
                    }
                }
                 
            }
        } 
        FacebookButtonSection {
        }   
    }
}
