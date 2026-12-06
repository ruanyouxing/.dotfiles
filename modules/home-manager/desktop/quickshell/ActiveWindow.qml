import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Widgets

// hyprland/window  (separate-outputs, icon, icon-size 18, max-length 40)
Pill {
    id: root

    property var monitor   // HyprlandMonitor of the bar's screen

    hpad: 6
    spacing: 4

    // separate-outputs: prefer the focused window if it lives on this monitor,
    // otherwise show a window of this monitor's active workspace.
    readonly property var toplevel: {
        const t = Hyprland.activeToplevel;
        if (t && t.monitor === root.monitor)
            return t;
        const ws = root.monitor ? root.monitor.activeWorkspace : null;
        return (ws && ws.toplevels.values.length > 0) ? ws.toplevels.values[0] : null;
    }

    readonly property string rawTitle: toplevel ? toplevel.title : ""

    readonly property string appId: {
        if (!toplevel) return "";
        if (toplevel.wayland && toplevel.wayland.appId) return toplevel.wayland.appId;
        const o = toplevel.lastIpcObject;
        return (o && o["class"]) ? o["class"] : "";
    }

    readonly property var entry: appId !== "" ? DesktopEntries.heuristicLookup(appId) : null

    // rewrite = { ... }  (first full match wins, replaces the whole title)
    readonly property var rewrites: [
        { re: /^(.*)Nvim(.*)$/,              to: "Neovim " },
        { re: /^(.*)Mozilla Firefox(.*)$/,   to: "Firefox " },
        { re: /^(.*) - Discord(.*)$/,        to: "Discord " }
    ]

    readonly property string shown: {
        let t = rawTitle;
        for (let i = 0; i < rewrites.length; i++) {
            if (rewrites[i].re.test(t)) { t = rewrites[i].to; break; }
        }
        t = t + " ";                                   // format = "{title} "
        return t.length > 40 ? t.substring(0, 39) + "…" : t;   // max-length = 40
    }

    visible: rawTitle !== ""

    IconImage {
        visible: source != ""
        implicitSize: 18                               // icon-size = 18
        source: Quickshell.iconPath(root.entry ? root.entry.icon : root.appId.toLowerCase(), true)
    }

    Txt { text: root.shown; color: Theme.text }        // #window { color: @text }
}
