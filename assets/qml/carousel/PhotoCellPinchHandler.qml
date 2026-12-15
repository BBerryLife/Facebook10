import bb.cascades 1.0

PinchHandler {
    id: root

    // == In Parameters ==
    property variant pinchedItem

    // == Interface ==
    signal started
    signal finished
    property bool isPinching: false
    property bool enabled: true

    // == Implementation ==
    property double kMinZoomLevel : 0.5

    onPinchStarted: {
        if (enabled) {
            root.started();
            isPinching = true;
            pinchedItem.initialImageZoom = pinchedItem.zoom;
            pinchedItem.initialImageOffsetX = pinchedItem.offsetX;
            pinchedItem.initialImageOffsetY = pinchedItem.offsetY;
        }
    }
    onPinchUpdated: {
        if (isPinching) {
            var pinchScale = event.pinchRatio;
            var zoom = pinchedItem.initialImageZoom * pinchScale;
            if (zoom < kMinZoomLevel) zoom = kMinZoomLevel;
            pinchedItem.offsetX = (zoom * pinchedItem.initialImageOffsetX) / pinchedItem.initialImageZoom;
            pinchedItem.offsetY = (zoom * pinchedItem.initialImageOffsetY) / pinchedItem.initialImageZoom;
            pinchedItem.zoom = zoom;
        }
    }
    onPinchEnded: {
        if (isPinching) {
            isPinching = false;
            root.finished();
        }
    }
    onPinchCancelled: {
        if (isPinching) {
            isPinching = false;
            root.finished();
        }
    }
}
