import QtQuick
import QtQuick.Layouts

Text {
    id: root

    property var now: new Date()

    Layout.alignment: Qt.AlignVCenter
    text: Qt.formatDateTime(root.now, "dddd dd-MM-yyyy HH:mm:ss")
    color: "#9d969e"
    font.family: "IosevkaNerdFontMono"
    font.pixelSize: 14
    transform: Translate { y: 1 }

    Timer {
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: root.now = new Date()
    }
}
