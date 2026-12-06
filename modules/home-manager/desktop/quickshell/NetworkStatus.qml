import QtQuick
import Quickshell
import Quickshell.Io

// network — Quickshell 0.2.1 has no NetworkManager module, so this reads nmcli.
Pill {
    id: root

    property string kind: "disconnected"   // "wifi" | "ethernet" | "disconnected"
    property string essid: ""
    property int strength: 0
    property bool alt: false               // format-alt toggled by left click

    // format-wifi / format-alt / format-ethernet / format-disconnected
    readonly property string label: {
        if (kind === "wifi")
            return alt ? " " + Icons.wifi + " " + strength + "% "
                       : " " + Icons.wifi + " " + essid + " ";
        if (kind === "ethernet")
            return " " + Icons.ethernet + " Wired ";
        return " " + Icons.wifiOff + "  ";
    }

    function refresh() { if (!query.running) query.running = true; }

    function parse(out) {
        const parts = out.split("---\n");
        let wifi = false, eth = false;
        parts[0].split("\n").forEach(l => {
            const f = l.split(":");
            if (f.length >= 2 && f[1].indexOf("connected") === 0 && f[1].indexOf("disconnected") !== 0) {
                if (f[0] === "wifi") wifi = true;
                else if (f[0] === "ethernet") eth = true;
            }
        });

        if (eth) { kind = "ethernet"; return; }
        if (!wifi) { kind = "disconnected"; return; }

        kind = "wifi";
        (parts[1] || "").split("\n").forEach(l => {
            const m = l.match(/^(\*| ):(\d+):(.*)$/);
            if (m && m[1] === "*") {
                strength = parseInt(m[2]);
                essid = m[3].replace(/\\:/g, ":");
            }
        });
    }

    // on-click toggles format-alt, on-click-right runs `wifimenu`
    onClicked: m => {
        if (m.button === Qt.RightButton) Quickshell.execDetached(["wifimenu"]);
        else root.alt = !root.alt;
    }

    Process {
        id: query
        command: ["sh", "-c",
            "nmcli -t -f TYPE,STATE device status; echo ---; " +
            "nmcli -t -f IN-USE,SIGNAL,SSID device wifi list --rescan no 2>/dev/null"]
        stdout: StdioCollector { onStreamFinished: root.parse(text) }
    }

    // refresh on NetworkManager events, plus a slow poll for signal strength
    Process {
        running: true
        command: ["nmcli", "monitor"]
        stdout: SplitParser { onRead: debounce.restart() }
    }
    Timer { id: debounce; interval: 400; onTriggered: root.refresh() }
    Timer { interval: 10000; running: true; repeat: true; triggeredOnStart: true; onTriggered: root.refresh() }

    // #network { color: @mauve }  .disconnected { color: @red }
    Txt { text: root.label; color: root.kind === "disconnected" ? Theme.red : Theme.mauve }
}
