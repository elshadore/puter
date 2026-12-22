import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

Item {
    id: root

    readonly property string mode: Hyprland.focusedWorkspace?.lastIpcObject?.tiledLayout ?? ""
    readonly property real arrowWidth: 8

    implicitWidth: label.implicitWidth + 24
    implicitHeight: 22
    Layout.alignment: Qt.AlignVCenter

    Canvas {
        id: background

        anchors.fill: parent
        onPaint: {
            const ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)
            ctx.fillStyle = "#2e5d45"
            ctx.beginPath()
            ctx.moveTo(0, 0)
            ctx.lineTo(width - root.arrowWidth, 0)
            ctx.lineTo(width, height / 2)
            ctx.lineTo(width - root.arrowWidth, height)
            ctx.lineTo(0, height)
            ctx.closePath()
            ctx.fill()
        }
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
    }

    Text {
        id: label

        anchors.centerIn: parent
        anchors.horizontalCenterOffset: -root.arrowWidth / 2
        text: root.mode.toUpperCase()
        color: "#eee7f0"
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
