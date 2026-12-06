import Quickshell

// custom/power-menu
Pill {
    bg: Theme.mantle
    radius: Style.chipRadius
    hpad: 5             // padding: 0 5px

    onClicked: Quickshell.execDetached(["wlogout"])

    Txt { text: " " + Icons.power + " "; color: Theme.mauve }
}
