import bb.cascades 1.0

QtObject {
    property real screenWidth: 720;
    property real screenHeight: 720;
    
    property real actionBarHeightPortrait: 101;
    property real actionBarHeightLandscape: 101;
    
    property real scalingFactor: 9.0;
    property bool isSquare: (screenWidth == screenHeight); 
}
