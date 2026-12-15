import QtQuick
import QtQuick.Layouts
import Quickshell.Io

RowLayout {
    id: root

    property string mpdTitle: ""
    property string mpdArtist: ""
    property string mpdTime: ""
    property bool mpdPlaying: false
    property bool mpdActive: false
    property int vizTick: 0

    readonly property bool active: mpdActive

    Layout.alignment: Qt.AlignVCenter
    spacing: 8

    function updateMpd(text) {
        const parts = text.split("\n---\n")
        const info = (parts[0] || "").trim()
        const status = parts[1] || ""
        const lines = status.split("\n").filter(l => l.length > 0)

        if (info.length > 0) {
            const fields = info.split("\t")
            root.mpdTitle = fields[0] || ""
            root.mpdArtist = fields[1] || ""
        } else {
            root.mpdTitle = ""
            root.mpdArtist = ""
        }

        root.mpdPlaying = status.includes("[playing]")
        root.mpdActive = status.includes("[playing]") || status.includes("[paused]")

        const timeLine = lines.find(l => l.includes("/") && (l.includes("[playing]") || l.includes("[paused]")))
        if (timeLine) {
            const match = timeLine.match(/(\d+:[0-9:]*\d+\/\d+:[0-9:]*\d+)/)
            root.mpdTime = match ? "[" + match[1] + "]" : ""
        } else {
            root.mpdTime = ""
        }
    }

    Process {
        id: mpdPoll
        command: ["sh", "-c", "mpc -h \"${MPD_HOST:-localhost}\" -p \"${MPD_PORT:-6969}\" -f '%title%\t%artist%' current 2>/dev/null; printf '\\n---\\n'; mpc -h \"${MPD_HOST:-localhost}\" -p \"${MPD_PORT:-6969}\" status 2>/dev/null"]
        stdout: StdioCollector {
            onStreamFinished: root.updateMpd(this.text)
        }
    }

    Process {
        id: mpdToggle
        command: ["sh", "-c", "mpc -h \"${MPD_HOST:-localhost}\" -p \"${MPD_PORT:-6969}\" toggle >/dev/null 2>&1"]
        stdout: StdioCollector {
            onStreamFinished: {
                if (!mpdPoll.running)
                    mpdPoll.running = true
            }
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            if (!mpdPoll.running)
                mpdPoll.running = true
        }
    }

    Timer {
        interval: 120
        running: root.mpdPlaying
        repeat: true
        onTriggered: root.vizTick += 1
    }

    Text {
        Layout.alignment: Qt.AlignVCenter
        text: root.mpdPlaying ? "" : ""
        color: "#fcbcff"
        font.family: "IosevkaNerdFontMono"
        font.pixelSize: 18
        width: 20
        horizontalAlignment: Text.AlignHCenter

        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                if (!mpdToggle.running)
                    mpdToggle.running = true
            }
        }
    }

    Text {
        Layout.alignment: Qt.AlignVCenter
        text: {
            const parts = [root.mpdTitle, root.mpdArtist].filter(s => s.length > 0)
            return root.mpdActive && parts.length > 0 ? parts.join(" - ") : "??? - ???"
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
        text: root.mpdActive && root.mpdTime.length > 0 ? root.mpdTime : "[--:--/--:--]"
        color: "#fcbcff"
        font.family: "IosevkaNerdFontMono"
        font.pixelSize: 13
    }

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
                    height: root.mpdPlaying
                        ? 4 + (10 * ((Math.sin((root.vizTick / (2.2 + index * 0.45)) + index * 0.9) + 1) / 2))
                        : 4
                }
            }
        }
    }
}
