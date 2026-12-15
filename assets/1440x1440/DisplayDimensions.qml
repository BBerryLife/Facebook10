import bb.cascades 1.0

QtObject {
    property real screenWidth: 1440;
    property real screenHeight: 1440;

    property real actionBarHeightPortrait: 145;
    property real actionBarHeightLandscape: 145;

    property real scalingFactor: 12.0;
    property bool isSquare: (screenWidth == screenHeight); 
}
