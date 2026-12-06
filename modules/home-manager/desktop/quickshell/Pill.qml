import QtQuick

// One Waybar module: a rounded background, `margin: 0 4px` (outerMargin),
// optional inner padding (hpad) and mouse handling.
Item {
    id: root

    property color bg: Theme.surface0
    property real radius: Style.pillRadius
    property real outerMargin: 4
    property real hpad: 0
    property alias spacing: row.spacing
    readonly property bool hovered: mouse.containsMouse
    default property alias content: row.data

    signal clicked(var mouse)
    signal doubleClicked(var mouse)
    signal scrolled(var event)

    implicitWidth: row.implicitWidth + hpad * 2 + outerMargin * 2
    implicitHeight: Style.barHeight

    Rectangle {
        anchors.fill: parent
        anchors.leftMargin: root.outerMargin
        anchors.rightMargin: root.outerMargin
        radius: root.radius
        color: root.bg
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.AllButtons
        onClicked: m => root.clicked(m)
        onDoubleClicked: m => root.doubleClicked(m)
        onWheel: w => root.scrolled(w)
    }

    Row {
        id: row
        anchors.centerIn: parent
    }
}
