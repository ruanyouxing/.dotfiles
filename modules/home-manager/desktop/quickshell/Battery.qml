import QtQuick
import Quickshell.Services.UPower

// battery  (format = " {capacity}% {icon} ", states warning 30 / critical 15)
Pill {
    id: root

    // UPower.displayDevice is a virtual aggregate device: it is not flagged as
    // a power-supply battery, so `isLaptopBattery` is false for it. Pick the
    // real battery from the device list instead.
    readonly property var dev: {
        const list = UPower.devices.values;
        for (let i = 0; i < list.length; i++) {
            if (list[i].isLaptopBattery) return list[i];
        }
        const d = UPower.displayDevice;
        return (d && d.type === UPowerDeviceType.Battery && d.isPresent) ? d : null;
    }

    visible: dev !== null

    // energy / energyCapacity is unambiguous; `percentage` may be 0..1 or 0..100.
    readonly property int capacity: {
        if (!dev) return 0;
        if (dev.energyCapacity > 0) return Math.round(dev.energy / dev.energyCapacity * 100);
        return Math.round(dev.percentage <= 1 ? dev.percentage * 100 : dev.percentage);
    }

    readonly property string level: {
        if (dev && dev.state === UPowerDeviceState.Charging) return "";
        if (capacity <= 15) return "critical";
        if (capacity <= 30) return "warning";
        return "";
    }

    readonly property int iconIndex: Math.max(0, Math.min(Math.floor(capacity / (100 / Icons.battery.length)),
                                                          Icons.battery.length - 1))

    // #battery.warning { background: @peach }  .critical { background: @red }
    bg: level === "critical" ? Theme.red : level === "warning" ? Theme.peach : Theme.surface0

    Txt {
        text: " " + root.capacity + "% " + Icons.battery[root.iconIndex] + " "
        color: Theme.subtext0
    }
}
