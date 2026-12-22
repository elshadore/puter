import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

Item {
    id: root

    readonly property string mode: Hyprland.focusedWorkspace?.lastIpcObject?.tiledLayout ?? ""
    readonly property color modeColor: {
        const layout = mode.toLowerCase()
        if (layout === "dwindle")
            return "#98ff8a"
        if (layout === "monocle")
            return "#8ac7ff"
        return "#c89bff"
    }
    readonly property real arrowWidth: 8

    implicitWidth: label.implicitWidth + 24
    implicitHeight: 22
    Layout.alignment: Qt.AlignVCenter

    onModeColorChanged: background.requestPaint()

    Canvas {
        id: background

        anchors.fill: parent
        onPaint: {
            const ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)
            ctx.fillStyle = root.modeColor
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
        color: "#010004"
        font.family: "IosevkaNerdFontMono"
        font.pixelSize: 14
        font.bold: true
        transform: Translate { y: 1 }
    }

    Timer {
        interval: 500
        running: true
        repeat: true
        onTriggered: Hyprland.refreshWorkspaces()
    }
}
