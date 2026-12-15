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
        top: true
        left: true
        right: true
    }

    margins {
        top: 8
        left: 8
        right: 8
    }

    implicitHeight: 32
    exclusiveZone: implicitHeight
    color: "transparent"

    Rectangle {
        anchors.fill: parent
        radius: 14
        color: "#050311"

        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                bottom: parent.bottom
            }
            anchors.leftMargin: 14
            anchors.rightMargin: 14
        }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 8
            anchors.rightMargin: 8
            spacing: 6

            Workspaces {
                id: workspaces
            }

            Item {
                implicitWidth: 10
                visible: music.active
            }

            Music {
                id: music
            }

            Item {
                Layout.fillWidth: true
            }

            Item {
                Layout.fillWidth: true
            }

            Clock {
                id: clock
            }

            Tray {
                id: tray
                panelWindow: bar
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            width: Math.min(implicitWidth, parent.width - 2 * Math.max(workspaces.width + (music.active ? music.width + 16 : 0), clock.width + tray.width + 6) - 32)
            text: bar.activeWindow?.title ?? ""
            color: "#eee7f0"
            font.family: "IosevkaNerdFontMono"
            font.pixelSize: 14
            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
        }
    }
}
