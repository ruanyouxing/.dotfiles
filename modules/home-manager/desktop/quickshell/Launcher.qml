import Quickshell

// custom/launcher
Pill {
    bg: Theme.mantle
    radius: Style.chipRadius
    outerMargin: 0      // not part of the margin: 0 4px selector group
    hpad: 3             // padding: 0 3px

    onClicked: Quickshell.execDetached(["rofi", "-show", "drun"])

    Txt { text: " " + Icons.launcher + " "; color: Theme.mauve }
}
