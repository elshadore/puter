import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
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

    property string mpdTitle: ""
    property string mpdArtist: ""
    property string mpdTime: ""
    property bool mpdPlaying: false
    property bool mpdActive: false
    property int vizTick: 0

    function updateMpd(text) {
        const parts = text.split("\n---\n")
        const info = (parts[0] || "").trim()
        const status = parts[1] || ""
        const lines = status.split("\n").filter(l => l.length > 0)

        if (info.length > 0) {
            const fields = info.split("\t")
            bar.mpdTitle = fields[0] || ""
            bar.mpdArtist = fields[1] || ""
        } else {
            bar.mpdTitle = ""
            bar.mpdArtist = ""
        }

        bar.mpdPlaying = status.includes("[playing]")
        bar.mpdActive = status.includes("[playing]") || status.includes("[paused]")

        const timeLine = lines.find(l => l.includes("/") && (l.includes("[playing]") || l.includes("[paused]")))
        if (timeLine) {
            const match = timeLine.match(/([\d:]+\/[\d:]+)/)
            bar.mpdTime = match ? match[1] : ""
        } else {
            bar.mpdTime = ""
        }
    }

    Process {
        id: mpdPoll
        command: ["sh", "-c", "mpc -h \"${MPD_HOST:-localhost}\" -p \"${MPD_PORT:-6969}\" -f '%title%\t%artist%' current 2>/dev/null; printf '\\n---\\n'; mpc -h \"${MPD_HOST:-localhost}\" -p \"${MPD_PORT:-6969}\" status 2>/dev/null"]
        stdout: StdioCollector {
            onStreamFinished: bar.updateMpd(this.text)
        }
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

            Item {
                implicitWidth: 10
                visible: bar.mpdActive
            }

            RowLayout {
                id: musicSection
                Layout.alignment: Qt.AlignVCenter
                spacing: 8
                visible: bar.mpdActive

                Row {
                    Layout.alignment: Qt.AlignVCenter
                    spacing: 2

                    Repeater {
                        model: 5

                        delegate: Item {
                            required property int index
                            width: 3
                            height: 14

                            Rectangle {
                                anchors.bottom: parent.bottom
                                width: 3
                                radius: 1
                                color: "#fcbcff"
                                height: bar.mpdPlaying
                                    ? 4 + (10 * ((Math.sin((bar.vizTick / (2.2 + index * 0.45)) + index * 0.9) + 1) / 2))
                                    : 4
                            }
                        }
                    }
                }

                Text {
                    Layout.alignment: Qt.AlignVCenter
                    text: {
                        const parts = [bar.mpdTitle, bar.mpdArtist].filter(s => s.length > 0)
                        return parts.join(" - ")
                    }
                    color: "#9d969e"
                    font.family: "IosevkaNerdFontMono"
                    font.pixelSize: 14
                    elide: Text.ElideRight
                    maximumLineCount: 1
                    Layout.maximumWidth: 420
                }

                Text {
                    Layout.alignment: Qt.AlignVCenter
                    text: bar.mpdTime
                    color: "#fcbcff"
                    font.family: "IosevkaNerdFontMono"
                    font.pixelSize: 13
                    visible: bar.mpdTime.length > 0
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
            width: Math.min(implicitWidth, parent.width - 2 * Math.max(workspacesRow.width + (musicSection.visible ? musicSection.width + 16 : 0), clockText.width + trayRow.width + 6) - 32)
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
        triggeredOnStart: true
        onTriggered: {
            bar.now = new Date()
            if (!mpdPoll.running)
                mpdPoll.running = true
        }
    }

    Timer {
        interval: 120
        running: bar.mpdPlaying
        repeat: true
        onTriggered: bar.vizTick += 1
    }
}
