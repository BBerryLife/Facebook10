import bb.cascades 1.0

QtObject {
    property real screenWidth: 720;
    property real screenHeight: 1280;
    
    property real actionBarHeightPortrait: 116;
    property real actionBarHeightLandscape: 92;

    property real scalingFactor: 8.0;
    property bool isSquare: (screenWidth == screenHeight); 
}
