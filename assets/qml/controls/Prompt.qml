import bb.cascades 1.0

Container {
    signal animationEnded();
    id: prompt

    function show() {
        visible = true;
        tagPromptFade.play();
    }

    property alias text: promptLabel.text

    implicitLayoutAnimationsEnabled: false
    animations: FadeTransition {
        id: tagPromptFade
        fromOpacity: 1.0
        toOpacity: 0.0
        duration: 1500
        onEnded: {
            prompt.visible = false;
        }
    }

    opacity: 0
    layout: DockLayout {}

    ImageView {
        horizontalAlignment: HorizontalAlignment.Fill
        verticalAlignment: VerticalAlignment.Fill
        imageSource: "asset:///images/carousel/chrome-tap-to-tag-tip.amd"
    }
    Container {
        topPadding: 6
        leftPadding: 12
        bottomPadding: 8
        rightPadding: leftPadding
        Label {
            id: promptLabel
            horizontalAlignment: HorizontalAlignment.Fill
            verticalAlignment: VerticalAlignment.Fill
            textStyle.color: Color.White
        }
    }
}