import bb.cascades 1.4
import "fb10api.js" as Api

// Công cụ & cài đặt tạm thời (mở từ menu vuốt từ cạnh trên) - không phải UI của Facebook.
Container {
    id: diag
    property string loginFlow: "ios"
    signal flowSelected(string flow)

    property string pingInfo: "not called"
    property string statusInfo: "not called"
    property string outText: ""
    property int sampleIdx: 0
    property variant sampleList: [
        ["status", "/api/status"],
        ["feed", "/api/feed?fast=1&init=1"],
        ["notifs", "/api/notifs?fast=1&batch=10"],
        ["groups", "/api/groups?fast=1&batch=10"],
        ["videos", "/api/videos?fast=1&batch=10"],
        ["profile", "/api/profile"]
    ]

    function probe() {
        Api.get(fbcore.port, "/api/ping", function(r, s, t) { pingInfo = s + "  " + String(t).substr(0, 160); });
        Api.get(fbcore.port, "/api/status", function(r, s, t) { statusInfo = s + "  " + String(t).substr(0, 400); });
    }

    function doExport() { outText = fbcore.exportLog(); }

    function saveSamples() {
        outText = "Sampling the API (sign-in required)...\n";
        sampleIdx = 0;
        nextSample();
    }

    function nextSample() {
        if (sampleIdx >= sampleList.length) {
            outText += "\nDone. Send the sample_*.json files listed above.";
            return;
        }
        var it = sampleList[sampleIdx];
        Api.get(fbcore.port, it[1], function(r, s, t) {
            var rep = fbcore.saveText("sample_" + it[0] + ".json", "HTTP " + s + "\n" + t);
            outText += "[" + it[0] + "] HTTP " + s + ", " + String(t).length + " characters\n" + rep;
            sampleIdx = sampleIdx + 1;
            nextSample();
        });
    }

    ScrollView {
        Container {
            leftPadding: 30
            rightPadding: 30
            topPadding: 20
            bottomPadding: 30

            Label { text: "Sign-in flow"; textStyle.fontWeight: FontWeight.Bold }
            SegmentedControl {
                selectedIndex: diag.loginFlow === "android" ? 1 : 0
                Option { text: "iOS (default)" }
                Option { text: "Android (fallback)" }
                onSelectedIndexChanged: diag.flowSelected(selectedIndex === 1 ? "android" : "ios")
            }

            Divider {}
            Label { text: "fbcore: " + fbcore.state; multiline: true; textStyle.fontWeight: FontWeight.Bold }
            Label { text: "Last error: " + fbcore.lastError; multiline: true; textStyle.fontSize: FontSize.Small }
            Label { text: "/api/ping: " + diag.pingInfo; multiline: true; textStyle.fontSize: FontSize.XSmall }
            Label { text: "/api/status: " + diag.statusInfo; multiline: true; textStyle.fontSize: FontSize.XSmall }
            Label { text: "Translation: " + fbcore.translatorInfo; multiline: true; textStyle.fontSize: FontSize.XSmall }
            Button { text: "Check again"; onClicked: diag.probe() }

            Divider {}
            Button { text: "Export log to file"; onClicked: diag.doExport() }
            Button { text: "Save API samples"; onClicked: diag.saveSamples() }
            Button { text: "Restart fbcore"; onClicked: fbcore.restart() }
            Label { text: diag.outText; multiline: true; visible: diag.outText.length > 0; textStyle.fontSize: FontSize.XSmall }
        }
    }
}
