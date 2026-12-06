import QtQuick
import Quickshell
import Quickshell.Io

// custom/music-bar — runs `progress-bar` every second, click runs `toggle-bar`.
// No background: the CSS has no rule for #custom-music-bar.
Pill {
    id: root

    bg: "transparent"
    outerMargin: 0

    property string output: ""
    visible: output !== ""

    function parse(raw) {
        const s = raw.trim();
        try { root.output = JSON.parse(s).text ?? ""; }
        catch (e) { root.output = s; }
    }

    onClicked: Quickshell.execDetached(["toggle-bar"])

    Process {
        id: proc
        command: ["progress-bar"]
        stdout: StdioCollector { onStreamFinished: root.parse(text) }
    }
    Timer {
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: if (!proc.running) proc.running = true
    }

    Txt { text: root.output }
}
