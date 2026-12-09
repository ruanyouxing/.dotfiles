import QtQuick
import Quickshell.Services.UPower

Pill {
    id: root

    readonly property var dev: {
        const list = UPower.devices.values;
        for (let i = 0; i < list.length; i++) {
            if (list[i].isLaptopBattery) return list[i];
        }
        const d = UPower.displayDevice;
        return (d && d.type === UPowerDeviceType.Battery && d.isPresent) ? d : null;
    }

    visible: dev !== null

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

    readonly property int iconIndex: Math.max(0, Math.min(Math.floor(capacity / (100 / Icons.battery.length)), Icons.battery.length - 1))
    readonly property bool charging: dev !== null
&& (dev.state === UPowerDeviceState.Charging || dev.state === UPowerDeviceState.FullyCharged)


    bg: level === "critical" ? Theme.red : level === "warning" ? Theme.peach : Theme.surface0

    Txt {
        text: " " + root.capacity + "% " + (root.charging ? Icons.batteryCharging : Icons.battery[root.iconIndex]) + " "
        color: Theme.subtext0
    }
}
