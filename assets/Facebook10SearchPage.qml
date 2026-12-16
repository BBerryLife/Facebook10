import bb.cascades 1.4
import com.facebook.bb10 1.0

// Trang tìm kiếm: SearchBar gốc ở trên, kết quả bài viết hiển thị bằng story gốc.
Container {
    id: root
    signal postRequested(variant post)
    signal sessionLost()

    // main.qml coi trang này như các trang Feed (không tự tải khi mở)
    property bool loaded: true
    property bool loading: false

    layout: StackLayout {}
    horizontalAlignment: HorizontalAlignment.Fill
    verticalAlignment: VerticalAlignment.Fill

    function reset() {
        results.reset();
        bar.text = "";
    }

    function runSearch() {
        var q = ("" + bar.text).replace(/^\s+|\s+$/g, "");
        if (q.length < 2) return;
        results.reset();
        results.query = q;
        fbcore.log("[search] q=" + q);
        results.load("init");
    }

    function load(mode) {
        if (mode === "refresh") runSearch();
    }

    SearchBar {
        id: bar
        queryHintText: "Tìm trên Facebook"
        onQueryChanging: {
            debounce.stop();
            debounce.start();
        }
    }

    Facebook10Feed {
        id: results
        endpoint: "search"
        itemsKey: "posts"
        stream: "search"
        layoutProperties: StackLayoutProperties { spaceQuota: 1.0 }
        onPostRequested: root.postRequested(post)
        onSessionLost: root.sessionLost()
    }

    attachedObjects: QTimer {
        id: debounce
        singleShot: true
        interval: 1200
        onTimeout: root.runSearch()
    }
}
