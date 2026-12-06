import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland

PanelWindow {
    id: bar

    required property var modelData
    screen: modelData

    WlrLayershell.namespace: "quickshell-bar"

    anchors { top: true; left: true; right: true }
    margins { top: 6; left: 10; right: 10; bottom: 0 }
    implicitHeight: Style.barHeight
    color: "transparent"

    readonly property var hyprMonitor: {
        Hyprland.monitors.values;
        return Hyprland.monitorFor(screen);
    }

    Rectangle {
        anchors.fill: parent
        radius: Style.barRadius
        color: Qt.alpha(Theme.base, 0.5)
    }

    Row {
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.spacing

        Launcher {}
        Workspaces { monitor: bar.hyprMonitor }
        ActiveWindow { monitor: bar.hyprMonitor }
    }

    Row {
        anchors.centerIn: parent
        spacing: Style.spacing

        Music {}
        MusicBar {}
    }

    Row {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.spacing

        Tray { barWindow: bar }
        Battery {}
        Volume {}
        NetworkStatus {}
        Clock { barWindow: bar }
        PowerMenu {}
    }
}
