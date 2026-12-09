pragma Singleton
import QtQuick
import Quickshell

Singleton {
    function cp(code) { return String.fromCodePoint(code); }

    readonly property string launcher: cp(0xF1105)
    readonly property string power: "\u23FB"

    readonly property string clock: cp(0xF017)
    readonly property string calendar: cp(0xF073)

    // lowest -> highest charge
    readonly property var battery: [cp(0xF12A1), cp(0xF007B), cp(0xF007D), cp(0xF0080), cp(0xF0079)]
    readonly property var batteryCharging: cp(0xF0084)
    readonly property string urgent: cp(0xF06A)

    readonly property string wifi: cp(0xF05A9)
    readonly property string ethernet: cp(0xF0200)
    readonly property string wifiOff: cp(0xF05AA)

    readonly property var volume: [cp(0xF026), cp(0xF027), cp(0xF028)]
    readonly property string volumeMuted: cp(0xF075F)
    readonly property string headphone: cp(0xF025)
    readonly property string bluetooth: cp(0xf00af)
    readonly property string bluetoothMutedA: cp(0xEB24)
    readonly property string bluetoothMutedB: cp(0xF00AF)
    readonly property string handsFree: cp(0xF02CC)
    readonly property string headset: cp(0xF04C3)
    readonly property string phone: cp(0xF095)
    readonly property string car: cp(0xF1B9)

    readonly property string spotify: cp(0xF1BC)
}
