import bb.cascades 1.0
import "../controls"

Container {
	id: root
	
	property alias title: titleTextField.text
	property alias description: descriptionTextArea.text

	signal focusChanged(bool focused)
	signal titleChanging(string title)
	signal descriptionChanging(string description)
	signal doneWritingDescription()
    
    function requestFocus() {
        titleTextField.requestFocus();
    }

	function holdFocus() {
        titleTextField.focusRetentionPolicyFlags = FocusRetentionPolicy.LoseToFocusable;
    }
    
    function dropFocus() {
        titleTextField.focusRetentionPolicyFlags = FocusRetentionPolicy.Default;
        titleTextField.loseFocus();
    }

	leftPadding: 30
    rightPadding: 30
    topPadding: 30
    bottomPadding: 30
    
    onTouch: {
        if (event.isDown()) {
            requestFocus();
        }
    }
    
    TextField { id: titleTextField
        backgroundVisible: false
        hintText: qsTrId("album_title")
        
        textStyle.fontWeight: FontWeight.W500
        
        onFocusedChanged: {
            root.focusChanged(focused);
        }
        
        onTextChanging: {
            titleChanging(text);
        }
        
        input {
            submitKey: SubmitKey.Next
            onSubmitted: {
                loseFocus();
                descriptionTextArea.requestFocus();
            }
        }
    }
    
    CustomDivider {
    }
    
    TextArea { id: descriptionTextArea
        backgroundVisible: false
        hintText: qsTrId("say_something_about_this_album")
        
        onFocusedChanged: {
            root.focusChanged(focused);
        }
        
        onTextChanging: {
            descriptionChanging(text);
        }
        
        inputMode: TextAreaInputMode.Text
        input {
            submitKey: SubmitKey.Done
            onSubmitted: {
                root.doneWritingDescription();
            }
        }

    }
}

