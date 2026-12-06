pragma Singleton
import QtQuick
import Quickshell

// Values from waybar.css / default.nix
Singleton {
    readonly property string font: "JetBrainsMono Nerd Font"
    readonly property int fontSize: 17      // * { font-size: 17px }
    readonly property int barHeight: 30     // height = 30
    readonly property int barRadius: 8      // window#waybar border-radius
    readonly property real pillRadius: 7.8  // module border-radius
    readonly property real chipRadius: 7.5  // launcher / power menu
    readonly property int spacing: 5        // spacing = 5
}
