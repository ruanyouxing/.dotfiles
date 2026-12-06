import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets

// tray (spacing = 10)
Pill {
    id: root

    property var barWindow   // PanelWindow, used to place the context menu

    hpad: 8
    spacing: 10
    visible: SystemTray.items.values.length > 0

    Repeater {
        model: SystemTray.items

        delegate: MouseArea {
            id: item
            required property var modelData

            implicitWidth: 16
            implicitHeight: Style.barHeight
            acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton

            // #tray > .passive { -gtk-icon-effect: dim }
            opacity: item.modelData.status === Status.Passive ? 0.6 : 1

            function showMenu() {
                if (!item.modelData.hasMenu) return;
                const p = item.mapToItem(null, 0, item.height);
                item.modelData.display(root.barWindow, p.x, p.y);
            }

            onClicked: ev => {
                if (ev.button === Qt.LeftButton) {
                    if (item.modelData.onlyMenu) item.showMenu();
                    else item.modelData.activate();
                } else if (ev.button === Qt.MiddleButton) {
                    item.modelData.secondaryActivate();
                } else {
                    item.showMenu();
                }
            }

            // #tray > .needs-attention { background-color: @red }
            Rectangle {
                anchors.fill: parent
                radius: 4
                color: Theme.red
                visible: item.modelData.status === Status.NeedsAttention
            }

            IconImage {
                anchors.centerIn: parent
                implicitSize: 16
                source: item.modelData.icon
            }
        }
    }
}
