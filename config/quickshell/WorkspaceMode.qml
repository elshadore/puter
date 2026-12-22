import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

Rectangle {
    id: root

    readonly property string mode: Hyprland.focusedWorkspace?.lastIpcObject?.tiledLayout ?? ""

    implicitWidth: label.implicitWidth + 16
    implicitHeight: 22
    Layout.alignment: Qt.AlignVCenter
    color: "#98ff8a"

    Text {
        id: label

        anchors.centerIn: parent
        text: root.mode.toUpperCase()
        color: "#010004"
        font.family: "IosevkaNerdFontMono"
        font.pixelSize: 14
        transform: Translate { y: 1 }
    }

    Timer {
        interval: 500
        running: true
        repeat: true
        onTriggered: Hyprland.refreshWorkspaces()
    }
}
