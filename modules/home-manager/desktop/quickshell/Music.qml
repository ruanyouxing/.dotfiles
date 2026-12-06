import QtQuick
import Quickshell
import Quickshell.Io

// custom/music — runs your `lizzy` script exactly like Waybar did and reads its
// JSON lines ({"text": ..., "alt": "Playing"|"Paused", "class": ...}).
Pill {
    id: root

    hpad: 10   // #custom-music { padding: 0 10px }

    property string output: ""
    property string alt: ""
    property var classes: []

    visible: output !== ""

    // format = "{icon} : {text}", format-icons Playing/Paused = "<glyph> "
    readonly property string label: {
        const icon = (alt === "Playing" || alt === "Paused") ? Icons.spotify + " " : "";
        const s = icon + " : " + output;
        return s.length > 60 ? s.substring(0, 59) + "…" : s;   // max-length = 60
    }

    function parse(line) {
        try {
            const o = JSON.parse(line);
            root.output = o.text ?? "";
            root.alt = o.alt ?? "";
            root.classes = [].concat(o["class"] ?? []);
        } catch (e) {
            root.output = "";
        }
    }

    // on-click, on-double-click-right, on-scroll-down
    onClicked: m => {
        if (m.button === Qt.LeftButton)
            Quickshell.execDetached(["playerctl", "play-pause", "-p", "spotify"]);
    }
    onDoubleClicked: m => {
        if (m.button === Qt.RightButton)
            Quickshell.execDetached(["playerctl", "next", "-p", "spotify"]);
    }
    onScrolled: e => {
        if (e.angleDelta.y < 0)
            Quickshell.execDetached(["playerctl", "previous"]);
    }

    Process {
        id: proc
        running: true
        command: ["lizzy", "--mediaplayer", "spotify", "--autotoggle"]
        stdout: SplitParser { onRead: line => root.parse(line) }
        onExited: { root.output = ""; restart.start(); }
    }
    Timer { id: restart; interval: 3000; onTriggered: proc.running = true }

    // color: @green; .paused -> @red
    Txt {
        text: root.label
        color: root.classes.indexOf("paused") !== -1 ? Theme.red : Theme.green
    }
}
