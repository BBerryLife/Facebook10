import bb.cascades 1.0
import "../.."
import "../controls"
import "../../constants.js" as Constants

CustomContainer { id: root
    // == IN PARAMETERS ==
    
    property variant controller: null
    
    // == INTERFACE ==

    signal tagged(variant data)

    function initiateTagging() {
        root.visible = true;

        filterTextField.text = "";
        filterTextField.requestFocus();
    }

    function abortTagging() {
        root.visible = false;
        filterTextField.text = "";
        filterTextField.loseFocus();
    }
    
    // == IMPLEMENTATION ==

    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        ImplicitAnimationController { enabled: false }
    ]
    
    // == TESTING ==
    
    onCreationCompleted: {
        // testLookAndFeel();
    }
    
    onVisibleChanged: {
        if(visible) {
            filterTextField.requestFocus();
        } else {
            filterTextField.loseFocus();
        }
    }
    
    function testLookAndFeel() {
//        filterTextField.text = "Name Being Typed";
//        testDataModel.append([
//            {
//                "name": "Ted Clancy"
//            },
//            {
//                "name": "Tony Wong"
//            },
//            {
//                "name": "Dave Protasowski"
//            },
//            {
//                "name": "Andy Shen"
//            },
//            {
//                "name": "Nathan Sentjens"
//            }
//        ]);
    }
    
    minWidth: dd.screenWidth * 2 / 3
    maxWidth: dd.screenWidth * 2 / 3
    maxHeight: 400

    layout: DockLayout {}
    
    ImageView {id: background
        imageSource: "asset:///images/carousel/search_widget_background.amd"
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
    }
    Container {
        topPadding: 2; bottomPadding: topPadding
        leftPadding: topPadding; rightPadding: topPadding
        
        TextField { id: filterTextField
            backgroundVisible: false
            textStyle.color : Color.create(Constants.PHOTO_TAG_FILTER_TEXT_COLOR)
            topMargin: 0; bottomMargin: 0

            hintText: qsTrId("who_is_this__placeholder_text_for_field_shown_after_tapping_on_a_photo_to_tag_someone")
            onTextChanging: {
                root.controller.setFilterText(text);
            }
            focusRetentionPolicyFlags: FocusRetentionPolicy.LoseToFocusable
            clearButtonVisible: false
            input {
                submitKey: SubmitKey.Done
                submitKeyFocusBehavior: SubmitKeyFocusBehavior.Lose
                onSubmitted: {
                    // Tagging with an arbitrary string
                    root.visible = false;
                    filterTextField.loseFocus();
                    if (text.length) {
                        root.tagged("", text);
                    }
                }
                flags: TextInputFlag.PredictionOff | TextInputFlag.SpellCheckOff | TextInputFlag.AutoCorrectionOff | TextInputFlag.WordSubstitutionOff
            }
        }

        Container { id: horzLine
            background: Color.create(Constants.PHOTO_TAG_FILTER_LIST_DIVIDER_COLOR)
            minHeight: 1
            maxHeight: 1
            horizontalAlignment: HorizontalAlignment.Fill
            topMargin: 0; bottomMargin: 0;
        }

        ListView { id: listView
            objectName: "userListView"
            property variant controller: root.controller
            topMargin: 0; bottomMargin: 0
            maxHeight: 0

            function updateSize() {
                maxHeight = conMan.source.getPropertyByName("defaultTagListItemHeight") * listView.dataModel.childCount([]);
                horzLine.visible = listView.dataModel.childCount([]) ? true : false;
            }

            onTriggered: {
                // Tagging using a friend
                root.tagged(dataModel.data(indexPath));
                root.visible = false;
                filterTextField.loseFocus();
            }
//            dataModel: ArrayDataModel {
//                // This initial data model is mostly for testing
//                id: testDataModel
//            }
        }
    }
}
