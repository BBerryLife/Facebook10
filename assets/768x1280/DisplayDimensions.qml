import bb.cascades 1.0

QtObject {
    property real screenWidth: 768;
    property real screenHeight: 1280; 
    
    property real actionBarHeightPortrait: 140;
    property real actionBarHeightLandscape: 101;

    property real scalingFactor: 10.0;
    property bool isSquare: (screenWidth == screenHeight); 
}
