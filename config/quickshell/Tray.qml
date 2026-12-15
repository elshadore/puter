import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets

Row {
    id: root

    required property var panelWindow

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
                    const pos = trayItem.mapToItem(root.panelWindow.contentItem, mouse.x, mouse.y)

                    if (mouse.button === Qt.RightButton) {
                        if (item.hasMenu)
                            item.display(root.panelWindow, pos.x, pos.y)
                        else
                            item.secondaryActivate()
                    } else if (item.hasMenu) {
                        item.display(root.panelWindow, pos.x, pos.y)
                    } else {
                        item.activate()
                    }
                }
            }
        }
    }
}
