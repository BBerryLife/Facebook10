import bb.cascades 1.0
import "../.."
import "../controls"
import com.facebook.bb10 1.0

CustomContainer {
    id: root

    // == IN PARAMETERS ==

    // == OUT PARAMETERS ==

    property variant selectedTag: null

    // == INTERFACE ==

    signal tagNameClicked(variant tag)
    signal tagDeleteClicked(variant tag)

    property int numTagsInUse: 0

    function addTag(tagX, tagY, name, uid, canDelete) {
        var tag;
        if (numTagsInUse < controls.length) {
            tag = controls[numTagsInUse];
        } else {
            tag = photoTagDefinition.createObject();
        }
        numTagsInUse++;
        tag.tagX = tagX;
        tag.tagY = getAdjustedYOffset(tagY);
        tag.text = name;
        tag.uid = uid;
        tag.canDelete = canDelete;
        add(tag);
        tag.updateTagPos();
        tag.visible = true;
    }
    function removeTag(tag) {
        if (remove(tag)) { --numTagsInUse; }
    }
    function removeAllTags() {
        for (var i = 0; i < numTagsInUse; ++i) {
            controls[i].visible = false;
        }
        numTagsInUse = 0;
    }

    // == TESTING ==

    function testLookAndFeel() {
        addTag(0.5, 0.5, "Tony", "", true);
        addTag(0.2, 0.9, "Ted", "", true);
        addTag(0.9, 0.1, "Dave", "", false);
    }

    // == IMPLEMENTATION ==

    clipContentToBounds: false
    overlapTouchPolicy: OverlapTouchPolicy.Allow

    onCreationCompleted: {
        timer.timeout.connect(updateTagPos);
    }

    property real myZoom: zoom
    property real myOffsetX: offsetX
    property real myOffsetY: offsetY
    property real myImageViewWidthBeforeZooming: imageViewWidthBeforeZooming
    property real myImageViewHeightBeforeZooming: imageViewHeightBeforeZooming

    onMyZoomChanged: {
        queueUpdateTagPos();
    }

    onMyOffsetXChanged: {
        queueUpdateTagPos();
    }

    onMyOffsetYChanged: {
        queueUpdateTagPos();
    }

    onVisibleChanged: {
        queueUpdateTagPos();
    }

    onMyImageViewHeightBeforeZoomingChanged: {
        queueUpdateTagPos();
    }

    onMyImageViewWidthBeforeZoomingChanged: {
        queueUpdateTagPos();
    }

    function queueUpdateTagPos() {
        if (!timer.active) {
            timer.start(0);
        }
    }

    function updateTagPos() {
        for (var i = 0; i < numTagsInUse && i < controls.length; ++i) {
            controls[i].updateTagPos();
        }
    }

    layout: AbsoluteLayout {
    }

    function getAdjustedYOffset(tagY) {
        if (tagY > 0.85) {
            tagY -= 0.1
        } else {
            tagY += 0.1
        }
        return tagY;
    }

    attachedObjects: [
        QTimer {
            id: timer
            singleShot: true
        },
        ComponentDefinition {
            id: photoTagDefinition
            PhotoTag { id: tag
                property bool canDelete: false

                onWidthChanged: {
                    updateTagPos();
                }

                function updateTagPos() {
                    translationX = centerOfContainerX + offsetX + controller.calculateTagX(tagX, containerWidth, tag.width, zoom);
                    translationY = centerOfContainerY + offsetY + controller.calculateTagY(tagY, zoom);
                }

                opacity: tag.width ? 1.0 : 0.0  // After the tag is created, it takes a moment for the tag's width property to update. This hack avoids a flicker.

                showDeleteButton: canDelete && selectedTag === tag

                onNameClicked: {
                    tagNameClicked(tag);
                }

                onDeleteButtonClicked: {
                    selectedTag = null;
                    tagDeleteClicked(tag);
                }

                attachedObjects: ImplicitAnimationController {
                    enabled: false
                }
            }
        }
    ]
}

