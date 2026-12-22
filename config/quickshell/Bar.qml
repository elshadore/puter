import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

PanelWindow {
    id: bar

    property var modelData

    readonly property var activeWindow: {
        const toplevel = Hyprland.activeToplevel
        if (!toplevel)
            return null
        if (toplevel.workspace?.id !== Hyprland.focusedWorkspace?.id)
            return null
        return toplevel
    }

    screen: modelData

    anchors {
        left: true
        right: true
        bottom: true
    }

    implicitHeight: 32
    exclusiveZone: implicitHeight
    color: "transparent"

    Rectangle {
        anchors.fill: parent
        color: "#050311"

        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                bottom: parent.bottom
            }
            anchors.leftMargin: 0
            anchors.rightMargin: 0
        }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 4
            anchors.rightMargin: 4
            spacing: 12

            Workspaces {
                id: workspaces
            }

            Item {
                implicitWidth: 10
            }

            Item {
                Layout.fillWidth: true
            }

            Item {
                Layout.fillWidth: true
            }

            Volume {
                id: volume
            }

            Clock {
                id: clock
            }

            Tray {
                id: tray
                panelWindow: bar
            }
        }

        WindowTitle {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter

            title: bar.activeWindow?.title ?? ""
            availableWidth: parent.width - 2 * Math.max(workspaces.width + 16, clock.width + tray.width + volume.width + 18) - 32
        }
    }
}
