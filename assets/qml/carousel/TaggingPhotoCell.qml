import bb.cascades 1.0
import com.facebook.bb10 1.0

import "../controls"

PhotoCell {
    id: root

    // == INTERFACE ==
    property alias isTagging: searchWidget.visible
    property bool subclassHandlingTap: root.showTags
    signal tagged(real x, real y, variant data)
    signal tagNameClicked(string uid)
    signal tagRemoved(string uid)

    // == IN PARAMETERS ==

    property bool showTags: false
    property bool canTag: false

    // == IMPLEMENTATION ==

    property bool topNavigationVisible : false
    property bool bottomNavigationVisible : false

    property bool isTappingTag: false
    property real xTagCoefficient
    property real yTagCoefficient

    onShowTagsChanged: {
        if (showTags) doTagPrompt();
    }

    function doTagPrompt() {
        prompt.show();
    }

    function isPointInSearchWidget(x, y) {
        var topOfWidget = searchWidget.translationY;
        var leftOfWidget = searchWidget.translationX;
        var bottomOfWidget = topOfWidget + searchWidget.height;
        var rightOfWidget = leftOfWidget + searchWidget.width;

        if (x > leftOfWidget && x < rightOfWidget && y > topOfWidget && y < bottomOfWidget) {
            return true;
        }

        return false;
    }

    function isEventInImageView(event) {
        return event.x > root.leftOfImage && event.x < root.rightOfImage && event.y > root.topOfImage && event.y < root.bottomOfImage
    }

    function clamp(value, min, max) {
        return (value < min) ? min : (value > max) ? max : value;
    }

    function abortTagging() {
        searchWidget.abortTagging();
    }

    property variant keyboardBpsHandler : KeyboardBpsEventHandler {
        id: keyboardHandler
        onKeyboardHidden: {
            searchWidget.visible = false;
        }
    }

    function enableTagsOverlayA11y(enabled){
        if(enabled){
            a11yLoader.enableA11y(tagsDisplayOverlay)
        } else{
            a11yLoader.disableA11y(tagsDisplayOverlay)
        }
    }

    property int visibleHeight: height - keyboardHandler.height

    translationY: (searchWidget.visible && searchWidget.translationY + searchWidget.height > visibleHeight) ? -(searchWidget.translationY + searchWidget.height - visibleHeight) : 0.0;

    layout: DockLayout {}
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill

//    blockImageMovement: false
    clipContentToBounds: false
    TagsDisplayOverlay {
        id: tagsDisplayOverlay
        objectName: "tagsDisplayOverlay"

        visible: showTags
        onTagNameClicked: {
            isTappingTag = true;
            if (tag.canDelete) {
                if (tag === tagsDisplayOverlay.selectedTag) {
                    tagsDisplayOverlay.selectedTag = null;
                } else {
                    tagsDisplayOverlay.selectedTag = tag;
                }
            } else {
                if (tag.uid) {
                    root.tagNameClicked(tag.uid);
                }
            }
        }
        onTagDeleteClicked: {
            isTappingTag = true;
            tagsDisplayOverlay.removeTag(tag);
            root.tagRemoved(tag.uid);
        }
    }

    Prompt {
        id: prompt
        horizontalAlignment: HorizontalAlignment.Center
        translationY: root.containerHeight * 0.7
        visible: text.length > 0 && showTags
        text: canTag ? qsTrId("tap_to_tag__the_text_of_the_toast_that_pops_up_asking_a_user_to_tag_users") : tagsDisplayOverlay.count() == 0 ? qsTrId("this_photo_has_no_tags") : ""
    }

    SearchWidget {
        id: searchWidget
        translationX: clamp(root.leftOfImage + root.imageViewWidthAfterZooming * root.xTagCoefficient - (searchWidget.width / 2.0), 0, root.containerWidth - searchWidget.width)
        translationY: root.topOfImage + root.imageViewHeightAfterZooming * root.yTagCoefficient
        controller: root.controller
        visible: false
        onTagged: {
            root.zoom = 1.0;
            root.offsetX = root.offsetY = 0.0;
            root.tagged(root.xTagCoefficient, root.yTagCoefficient, data);
        }
    }

    onTouchCapture: {
        isTappingTag = false;
    }

    // == GESTURES ==

    property bool taggingPhotoCellTapHandlerEnabled: canTag && showTags

    property variant taggingPhotoCellTapHandler : TapHandler {
        onTapped: {
            if (!taggingPhotoCellTapHandlerEnabled) {
                return;
            }

            if (isTappingTag) {
                return;
            }

            if (tagsDisplayOverlay.selectedTag) {
                tagsDisplayOverlay.selectedTag = null;
                return;
            }

            if (searchWidget.visible && !isPointInSearchWidget(event.x, event.y)) {
                searchWidget.abortTagging();
            } else if (isEventInImageView(event) && !searchWidget.visible) {
                root.xTagCoefficient = (event.x - root.leftOfImage) / root.imageViewWidthAfterZooming;
                root.yTagCoefficient = (event.y - root.topOfImage) / root.imageViewHeightAfterZooming;
                searchWidget.initiateTagging();
            }
        }
    }

    attachedObjects: [
        A11yLoader{
            id: a11yLoader
        }
    ]
}
