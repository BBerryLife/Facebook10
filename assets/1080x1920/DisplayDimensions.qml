import bb.cascades 1.0

QtObject {
    property real screenWidth: 1080;
    property real screenHeight: 1920;
    
    // Portrait value is not actually used right now, as such it's not really 116 for this device.
    // However, we keep this property here in case we do need it in the future. Plus, it is consistent
    // with other DisplayDimensions files
    property real actionBarHeightPortrait: 116; 
    property real actionBarHeightLandscape: 120;
    
    property real scalingFactor: 12.0;
    property bool isSquare: (screenWidth == screenHeight); 
}
