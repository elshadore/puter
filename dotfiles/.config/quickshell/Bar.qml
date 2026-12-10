import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.SystemTray
import Quickshell.Widgets

PanelWindow {
    id: bar

    property var modelData

    property var now: new Date()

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
        top: 10
        left: 10
        right: 10
    }

    implicitHeight: 32
    exclusiveZone: implicitHeight + margins.top
    color: "transparent"

    Rectangle {
        anchors.fill: parent
        radius: 10
        color: "#050311"

        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                bottom: parent.bottom
            }
            anchors.leftMargin: 10
            anchors.rightMargin: 10
            height: 1
            color: "#18132d"
        }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 8
            anchors.rightMargin: 8
            spacing: 6

            Row {
                id: workspacesRow
                Layout.alignment: Qt.AlignVCenter
                spacing: 4

                Repeater {
                    model: Hyprland.workspaces

                    delegate: Item {
                        id: workspace

                        required property var modelData

                        implicitWidth: 24
                        implicitHeight: 24

                        Rectangle {
                            anchors.fill: parent
                            radius: 4
                            color: Hyprland.focusedWorkspace?.id === workspace.modelData.id
                                ? "#18132d"
                                : hover.containsMouse ? "#0c0723" : "transparent"
                        }

                        Text {
                            anchors.centerIn: parent
                            text: workspace.modelData.name
                            color: Hyprland.focusedWorkspace?.id === workspace.modelData.id ? "#98ff8a" : "#9d969e"
                            font.family: "IosevkaNerdFontMono"
                            font.pixelSize: 14
                            font.bold: Hyprland.focusedWorkspace?.id === workspace.modelData.id
                        }

                        MouseArea {
                            id: hover
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: Hyprland.dispatch('hl.dsp.focus({ workspace = "' + workspace.modelData.name + '" })')
                        }
                    }
                }
            }

            Item {
                Layout.fillWidth: true
            }

            Item {
                Layout.fillWidth: true
            }

            Text {
                id: clockText
                Layout.alignment: Qt.AlignVCenter
                text: Qt.formatDateTime(bar.now, "dddd dd-MM-yyyy HH:mm:ss")
                color: "#9d969e"
                font.family: "IosevkaNerdFontMono"
                font.pixelSize: 14
            }

            Row {
                id: trayRow
                Layout.alignment: Qt.AlignVCenter
                spacing: 4

                Repeater {
                    model: SystemTray.items

                    delegate: Item {
                        id: trayItem

                        required property var modelData

                        implicitWidth: 16
                        implicitHeight: 16

                        IconImage {
                            anchors.fill: parent
                            source: trayItem.modelData.icon
                        }

                        MouseArea {
                            anchors.fill: parent
                            acceptedButtons: Qt.LeftButton | Qt.RightButton
                            onClicked: mouse => {
                                const item = trayItem.modelData
                                const pos = trayItem.mapToItem(bar.contentItem, mouse.x, mouse.y)

                                if (mouse.button === Qt.RightButton) {
                                    if (item.hasMenu)
                                        item.display(bar, pos.x, pos.y)
                                    else
                                        item.secondaryActivate()
                                } else if (item.hasMenu) {
                                    item.display(bar, pos.x, pos.y)
                                } else {
                                    item.activate()
                                }
                            }
                        }
                    }
                }
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            width: Math.min(implicitWidth, parent.width - 2 * Math.max(workspacesRow.width, clockText.width + trayRow.width + 6) - 32)
            text: bar.activeWindow?.title ?? ""
            color: "#eee7f0"
            font.family: "IosevkaNerdFontMono"
            font.pixelSize: 14
            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: bar.now = new Date()
    }
}
