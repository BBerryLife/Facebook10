import bb.cascades 1.0
import com.facebook.bb10 1.0
import "../.."
import "../carousel"
import "../controls"
import "../feed"
import "../../constants.js" as Constants

Container { id: root
    property bool likesVisible: false
    property bool editVisible: false
    property real containerWidth: dd.screenWidth
    property bool keyboardVisible: false
    property bool isCard: false
    property int titleBarHeight: conMan.source.getPropertyByName("navigationBarHeight")
    property int actionBarPadding: conMan.source.getPropertyByName("navigationBarHeight") / 2
    property variant controller: null
    property real actionBarHeight: dd.actionBarHeightPortrait
    property bool isFloatingActionBar: false
    
    property bool bottomNavigationVisible : false
    property bool topNavigationVisible: false

    signal doneClicked
    signal backClicked
    signal postClicked(string comment)

    signal setFocusToLikeViewDone()

    function addCommentsView(view) {
        commentsPlaceholder.removeAll();
        commentsPlaceholder.add(view);
    }

    function addEditView(view) {
        var edit = editViewDefinition.createObject(editPlaceholder);
        
        edit.add(view);
        
        edit.doneClicked.connect(root.doneClicked);
        edit.backClicked.connect(root.backClicked);
        
        editPlaceholder.removeAll();
        editPlaceholder.add(edit);
    }

    function addLikesView(view) {
        var likes = likesViewDefinition.createObject(likesPlaceholder);

        likes.add(view);

        likes.doneClicked.connect(root.doneClicked);
        likes.backClicked.connect(root.backClicked);
        root.setFocusToLikeViewDone.connect(likes.setDefaultFocus);

        likesPlaceholder.removeAll();
        likesPlaceholder.add(likes);
    }
    
    function onControllerInstalled() {
        if (root.controller.isCard) {
            root.isCard = root.controller.isCard();
        }
    }

    gestureHandlers: [
        TapHandler {
            onTapped: {
                if (event.propagationPhase == PropagationPhase.AtTarget) {
                    root.doneClicked();
                }
            }
        }
    ]

    property variant keyboardBpsHandler : KeyboardBpsEventHandler {
        id: keyboard
        
        onKeyboardShown: {
            keyboardVisible = true;
        }
        
        onKeyboardHidden: {
            keyboardVisible = false;
        }
    }

    attachedObjects: [
        ConstantsManager { id: conMan },
        DisplayDimensions { id: dd },
        ComponentDefinition {
            id: likesViewDefinition
            BubbleIndepthView {
                id: likeViewBubble
                viewTitle: qsTrId("people_who_like_this__header_text_for_when_displaying_a_list_of_people_who_like_an_object")

                signal setDefaultFocus();

                onSetDefaultFocus: {
                    likeViewBubble.setFocusToDoneButton();
                }
            }
        },
        ComponentDefinition {
            id: editViewDefinition
            BubbleIndepthView {
                viewTitle: qsTrId("edit_comment__header_text")
            }
        },
        OrientationHandler {
            id: handler
            onOrientationChanged: {
                updatePaddings();
            }
            
            onCreationCompleted: {
                updatePaddings();
            }
            
            function updatePaddings() {
                // can update the UI after the orientation changed
                if (handler.orientation == UIOrientation.Portrait) {
                    // make some ui changes related to portrait
                    root.containerWidth = dd.screenWidth;
                    actionBarHeight = dd.actionBarHeightPortrait
                    actionBarPadding = conMan.source.getPropertyByName("navigationBarHeight") / 2
                } else if (handler.orientation == UIOrientation.Landscape) {
                    // make some ui changes related to landscape
                    root.containerWidth = dd.screenHeight;
                    actionBarHeight = dd.actionBarHeightLandscape
                    actionBarPadding = 0
                }
            }
        }
    ]

    background: Color.create(Constants.DARK_TRANSPARENT_OVERLAY_COLOR)
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill
    
    topPadding: (topNavigationVisible ? titleBarHeight : 0)
    bottomPadding: {
        var actionBarSize = (bottomNavigationVisible ? actionBarHeight : 0);
        
        if(keyboardVisible) {
            return keyboard.height + actionBarSize + actionBarPadding;
        } else {
            return actionBarSize + actionBarPadding;
        }
        
    }

    CustomContainer { id: contentHolder
    
        topPadding: conMan.source.getPropertyByName("commentsBubbleTopPadding")
        bottomPadding: conMan.source.getPropertyByName("commentsBubbleBottomPadding")
        leftPadding: conMan.source.getPropertyByName("commentsBubbleSidePadding")
        rightPadding: conMan.source.getPropertyByName("commentsBubbleSidePadding")

        verticalAlignment: VerticalAlignment.Bottom
        horizontalAlignment: HorizontalAlignment.Fill

        clipContentToBounds: true
        background: back.imagePaint

        attachedObjects: [
            ImagePaintDefinition {
                id: back
                repeatPattern: RepeatPattern.Fill
                imageSource: "asset:///images/photos/comments-bubble-bg.amd"
            }
        ]

        Container {
            clipContentToBounds: true

            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill

            layout: DockLayout {
            }

            Container {
                id: commentsPlaceholder
                objectName: "commentsPlaceholder"
                translationX: (root.likesVisible || root.editVisible) ? (containerWidth - 80) * -1 : 0
                verticalAlignment: VerticalAlignment.Fill
                horizontalAlignment: HorizontalAlignment.Fill
                opacity: (root.likesVisible || root.editVisible) ? 0.0 : 1.0
                onCreationCompleted: {
                    compatibilityManager.setNavigationDownAllowed(commentsPlaceholder,false);
                    compatibilityManager.setNavigationLeftAllowed(commentsPlaceholder,false);
                    compatibilityManager.setNavigationRightAllowed(commentsPlaceholder,false);
                }
            }

            Container {
                id: likesPlaceholder
                objectName: "likesPlaceholder"
                translationX: root.likesVisible ? 0 : (containerWidth - 80)
                verticalAlignment: VerticalAlignment.Fill
                horizontalAlignment: HorizontalAlignment.Fill
                opacity: root.likesVisible ? 1.0 : 0.0
                signal backKeyClicked

                onCreationCompleted: {
                    compatibilityManager.emitSignalOnBackKey(likesPlaceholder);
                    compatibilityManager.setNavigationDownAllowed(likesPlaceholder,false);
                    compatibilityManager.setNavigationLeftAllowed(likesPlaceholder,false);
                    compatibilityManager.setNavigationRightAllowed(likesPlaceholder,false);
                }

                onBackKeyClicked: {
                    console.log("Back hardkey pressed from user likes list view dialog")
                    root.backClicked();
                }
            }
            
            Container {
                id: editPlaceholder
                objectName: "editPlaceholder"
                translationX: root.editVisible ? 0 : (containerWidth - 80)
                verticalAlignment: VerticalAlignment.Fill
                horizontalAlignment: HorizontalAlignment.Fill
                opacity: root.editVisible ? 1.0 : 0.0
                signal backKeyClicked

                onCreationCompleted: {
                    compatibilityManager.emitSignalOnBackKey(editPlaceholder);
                }

                onBackKeyClicked: {
                    console.log("Back hardkey pressed from edit comment view dialog");
                    root.backClicked();
                }
            }
        }
        
    }
}
