import QtQuick
import Quickshell

// clock — format " <clock> hh:mm AP ", format-alt " <calendar> ddd MMM dd ",
// hover tooltip with the month calendar.
Pill {
    id: root

    property var barWindow       // PanelWindow the tooltip is anchored to
    property bool alt: false     // format-alt toggled by click
    property int firstDay: 1     // 0 = Sunday, 1 = Monday

    SystemClock { id: clock; precision: SystemClock.Minutes }

    onClicked: alt = !alt

    readonly property var weekdays: {
        const n = ["Su", "Mo", "Tu", "We", "Th", "Fr", "Sa"];
        return n.slice(firstDay).concat(n.slice(0, firstDay));
    }

    // 0 = blank cell
    readonly property var cells: {
        const d = clock.date;
        const first = new Date(d.getFullYear(), d.getMonth(), 1);
        const offset = (first.getDay() - firstDay + 7) % 7;
        const days = new Date(d.getFullYear(), d.getMonth() + 1, 0).getDate();
        const out = [];
        for (let i = 0; i < offset; i++) out.push(0);
        for (let i = 1; i <= days; i++) out.push(i);
        return out;
    }

    onHoveredChanged: {
        if (hovered) {
            const p = root.mapToItem(null, root.width / 2, root.height);
            tip.anchor.rect = Qt.rect(p.x - tip.implicitWidth / 2, p.y + 6, 1, 1);
            tip.visible = true;
        } else {
            tip.visible = false;
        }
    }

    PopupWindow {
        id: tip
        anchor.window: root.barWindow
        implicitWidth: card.implicitWidth
        implicitHeight: card.implicitHeight
        color: "transparent"
        visible: false

        Rectangle {
            id: card
            implicitWidth: col.implicitWidth + 24
            implicitHeight: col.implicitHeight + 20
            radius: Style.barRadius
            color: Theme.base
            border.width: 1
            border.color: Theme.surface1

            Column {
                id: col
                anchors.centerIn: parent
                spacing: 4

                // <big>{:%B %Y}</big>  (your format string has no space: "%B%Y")
                Txt {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: Qt.formatDateTime(clock.date, "MMMM yyyy")
                    font.pixelSize: Style.fontSize + 4
                }

                Row {
                    Repeater {
                        model: root.weekdays
                        Txt {
                            required property var modelData
                            width: 34
                            horizontalAlignment: Text.AlignHCenter
                            text: modelData
                            color: Theme.subtext0
                            font.pixelSize: Style.fontSize - 3
                        }
                    }
                }

                Grid {
                    columns: 7
                    Repeater {
                        model: root.cells
                        Txt {
                            required property var modelData
                            readonly property bool today: modelData === clock.date.getDate()
                            width: 34
                            horizontalAlignment: Text.AlignHCenter
                            text: modelData > 0 ? String(modelData) : ""
                            font.pixelSize: Style.fontSize - 3
                            font.bold: today
                            font.underline: today
                        }
                    }
                }
            }
        }
    }

    // #clock { color: @subtext1 }
    Txt {
        color: Theme.subtext1
        text: root.alt
              ? " " + Icons.calendar + " " + Qt.formatDateTime(clock.date, "ddd MMM dd") + " "
              : " " + Icons.clock + " " + Qt.formatDateTime(clock.date, "hh:mm AP") + " "
    }
}
