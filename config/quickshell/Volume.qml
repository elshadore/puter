import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Pipewire

Item {
    id: root

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property var audio: sink?.audio ?? null
    readonly property real volume: audio ? Math.max(0, Math.min(1, audio.volume)) : 0
    readonly property bool muted: audio ? audio.muted : false
    readonly property string iconSource: {
        if (muted || volume <= 0)
            return "icons/volume-mute.svg"
        if (volume < 0.34)
            return "icons/volume-low.svg"
        if (volume < 0.67)
            return "icons/volume-medium.svg"
        return "icons/volume-high.svg"
    }

    property bool popupVisible: false

    implicitWidth: 20
    implicitHeight: 20
    Layout.alignment: Qt.AlignVCenter

    PwObjectTracker {
        objects: [ Pipewire.defaultAudioSink ]
    }

    Image {
        anchors.centerIn: parent
        width: 16
        height: 16
        source: root.iconSource
        sourceSize.width: 16
        sourceSize.height: 16
        fillMode: Image.PreserveAspectFit
        opacity: root.muted ? 0.6 : 1
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        onClicked: mouse => {
            if (mouse.button === Qt.RightButton)
                root.popupVisible = !root.popupVisible
            else if (root.audio)
                root.audio.muted = !root.audio.muted
        }
    }

    PopupWindow {
        id: popup

        visible: root.popupVisible
        anchor.item: root
        anchor.edges: Edges.Top
        anchor.gravity: Edges.Top
        anchor.margins.top: -10
        implicitWidth: 32
        implicitHeight: 156
        color: "transparent"

        Rectangle {
            anchors.fill: parent
            radius: 1
            color: "#050311"
            border.width: 1
            border.color: "#18132d"

            Item {
                id: slider
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 14
                width: 24
                height: 104

                readonly property real clampedVolume: root.volume

                Rectangle {
                    id: groove
                    anchors.centerIn: parent
                    width: 4
                    height: parent.height
                    radius: width / 2
                    color: "#18132d"

                    Rectangle {
                        anchors.bottom: parent.bottom
                        width: parent.width
                        height: parent.height * slider.clampedVolume
                        radius: parent.radius
                        color: root.muted ? "#9d969e" : "#f0f0f0"
                    }
                }

                Rectangle {
                    id: thumb
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: (slider.height - height) * (1 - slider.clampedVolume)
                    width: 14
                    height: 14
                    radius: width / 2
                    color: "#eee7f0"
                }

                MouseArea {
                    anchors.fill: parent
                    preventStealing: true

                    function setVolume(y) {
                        if (!root.audio)
                            return
                        const usable = slider.height - thumb.height
                        const ratio = usable > 0 ? (y - thumb.height / 2) / usable : 0
                        root.audio.volume = Math.max(0, Math.min(1, 1 - ratio))
                    }

                    onPressed: mouse => setVolume(mouse.y)

                    onPositionChanged: mouse => {
                        if (pressed)
                            setVolume(mouse.y)
                    }

                    onWheel: wheel => {
                        if (!root.audio)
                            return
                        root.audio.volume = Math.max(0, Math.min(1, root.volume + (wheel.angleDelta.y > 0 ? 0.05 : -0.05)))
                    }
                }
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 10
                text: Math.round(root.volume * 100) + "%"
                color: root.muted ? "#9d969e" : "#eee7f0"
                font.family: "IosevkaNerdFontMono"
                font.pixelSize: 11
            }

            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.RightButton
                onClicked: root.popupVisible = false
            }
        }
    }
}
