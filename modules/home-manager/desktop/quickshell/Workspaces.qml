import QtQuick
import Quickshell
import Quickshell.Hyprland

// hyprland/workspaces
Pill {
    id: root

    property var monitor   // HyprlandMonitor of the bar's screen

    // format-icons
    readonly property var kanji: ({
        1: "一", 2: "二", 3: "三", 4: "四", 5: "五",
        6: "六", 7: "七", 8: "八", 9: "九", 10: "十"
    })

    // Same Lua dispatch your Waybar on-scroll commands used.
    function focusWorkspace(target) {
        Quickshell.execDetached([
            "hyprctl", "eval",
            "hl.dispatch(hl.dsp.focus({ workspace = '" + target + "' }))"
        ]);
    }

    onScrolled: e => focusWorkspace(e.angleDelta.y > 0 ? "e+1" : "e-1")

    Repeater {
        // Waybar default: only this output's workspaces, no special/named ones.
        model: Hyprland.workspaces.values.filter(w => w.id > 0 && w.monitor === root.monitor)

        delegate: Item {
            id: btn
            required property var modelData

            implicitWidth: label.implicitWidth + 10   // padding: 0 5px
            implicitHeight: Style.barHeight

            // #workspaces button.urgent { background-color: @red }
            Rectangle {
                anchors.fill: parent
                color: btn.modelData.urgent ? Theme.red : "transparent"
            }

            Txt {
                id: label
                anchors.centerIn: parent
                text: btn.modelData.urgent
                      ? Icons.urgent
                      : (root.kanji[btn.modelData.id] ?? btn.modelData.name)
                // button { color: @overlay0 }  button.active { color: @blue }
                color: btn.modelData.active ? Theme.blue : Theme.overlay0
            }

            MouseArea {
                anchors.fill: parent
                onClicked: root.focusWorkspace(btn.modelData.id)
            }
        }
    }
}
