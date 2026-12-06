import QtQuick
import Quickshell
import Quickshell.Services.Pipewire

// pulseaudio
Pill {
    id: root

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property int vol: Math.round(((sink && sink.audio) ? sink.audio.volume : 0) * 100)
    readonly property bool muted: (sink && sink.audio) ? sink.audio.muted : false
    readonly property bool bluetooth: sink ? String(sink.name).indexOf("bluez") === 0 : false

    function prop(key) {
        const p = sink ? sink.properties : null;
        return (p && p[key]) ? String(p[key]) : "";
    }

    readonly property string icon: {
        const map = {
            "headphone":  " " + Icons.headphone + " ",
            "hands-free": " " + Icons.handsFree + " ",
            "headset":    " " + Icons.headset + " ",
            "phone":      " " + Icons.phone + " ",
            "portable":   " " + Icons.phone + " ",
            "car":        " " + Icons.car + "  "
        };
        const ff = prop("device.form-factor");
        if (map[ff] !== undefined) return map[ff];
        const i = Math.min(Math.floor(vol / (100 / Icons.volume.length)), Icons.volume.length - 1);
        return " " + Icons.volume[i] + " ";
    }

    readonly property string label: {
        if (muted)
            return bluetooth ? " " + Icons.bluetoothMutedA + " " + Icons.bluetoothMutedB   // format-bluetooth-muted
                             : " " + Icons.volumeMuted + "  ";                              // format-muted
        if (bluetooth)
            return " " + Icons.headphone + " " + Icons.bluetooth + " " + vol + "% ";        // format-bluetooth
        return " " + icon + " " + vol + "% ";                                               // format
    }

    PwObjectTracker { objects: root.sink ? [root.sink] : [] }

    onClicked: Quickshell.execDetached(["pwvucontrol"])
    onScrolled: (wheel) => {
      if (root.sink && root.sink.audio) {
        const step = wheel.angleDelta.y > 0 ? 0.01 : -0.01;
        root.sink.audio.volume = Math.max(0, Math.min(1, root.sink.audio.volume + step));
    }
    }
    Txt { text: root.label; color: Theme.sapphire }
}
