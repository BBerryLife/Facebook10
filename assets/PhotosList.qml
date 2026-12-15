import bb.cascades 1.0

Container {
    function showSpinner() {
        loadingIndicator.start();
    }

    function hideSpinner() {
        loadingIndicator.stop();
    }

    layout: DockLayout {
    }

    verticalAlignment: VerticalAlignment.Fill
    horizontalAlignment: HorizontalAlignment.Fill

    Container {
        id: pageContainer
        background: Color.White

        layout: DockLayout {
        }

        verticalAlignment: VerticalAlignment.Fill
        horizontalAlignment: HorizontalAlignment.Fill
        
        leftPadding: 8
        topPadding: 8
        rightPadding: 8
        bottomPadding: 8

        ActivityIndicator {
            id: loadingIndicator

            minWidth: 100
            preferredWidth: 100
            maxWidth: 100

            minHeight: 100
            preferredHeight: 100
            maxHeight: 100

            horizontalAlignment: HorizontalAlignment.Center
            verticalAlignment: VerticalAlignment.Center
        }

        ListView {
            objectName: "photoListView"
            visible: ! loadingIndicator.running

            verticalAlignment: VerticalAlignment.Fill
            horizontalAlignment: HorizontalAlignment.Fill

            layout: GridListLayout {
                columnCount: 4
                horizontalCellSpacing: 8
                verticalCellSpacing: 8
            }
        }
    }
}
