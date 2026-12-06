import QtQuick

// Label with the bar's font. Waybar formats carry their own padding as spaces
// inside the string, so PlainText keeps them as-is.
Text {
    color: Theme.text
    font.family: Style.font
    font.pixelSize: Style.fontSize
    textFormat: Text.PlainText
    verticalAlignment: Text.AlignVCenter
    renderType: Text.NativeRendering
}
