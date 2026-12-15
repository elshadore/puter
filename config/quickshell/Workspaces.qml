import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland

Row {
    Layout.alignment: Qt.AlignVCenter
    spacing: 4

    Repeater {
        model: Hyprland.workspaces

        delegate: Item {
            id: workspace

            required property var modelData

            implicitWidth: 24
            implicitHeight: 24

            readonly property bool isFocused: Hyprland.focusedWorkspace?.id == workspace.modelData.id

            Rectangle {
                anchors.fill: parent
                radius: 14
                color: workspace.isFocused
                    ? "#18132d"
                    : hover.containsMouse ? "#0c0723" : "transparent"
            }

            Text {
                anchors.centerIn: parent
                text: workspace.modelData.id - 1
                color: workspace.isFocused ? "#fcbcff" : "#9d969e"
                font.family: "IosevkaNerdFontMono"
                font.pixelSize: 14
                font.bold: workspace.isFocused
            }

            MouseArea {
                id: hover
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Hyprland.dispatch('hl.dsp.focus({ workspace = ' + workspace.modelData.id + ' })')
            }
        }
    }
}
