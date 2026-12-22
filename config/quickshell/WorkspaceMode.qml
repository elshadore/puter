import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

Text {
    id: root

    readonly property string mode: Hyprland.focusedWorkspace?.lastIpcObject?.tiledLayout ?? ""

    Layout.alignment: Qt.AlignVCenter
    text: mode.toUpperCase()
    color: "#9d969e"
    font.family: "IosevkaNerdFontMono"
    font.pixelSize: 14
    transform: Translate { y: 1 }

    Timer {
        interval: 500
        running: true
        repeat: true
        onTriggered: Hyprland.refreshWorkspaces()
    }
}
