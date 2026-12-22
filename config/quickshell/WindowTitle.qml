import QtQuick

Item {
    id: titleClip

    property string title: ""
    property int maxTitleWidth: 750
    property real availableWidth: Infinity

    width: Math.max(0, Math.min(titleText.implicitWidth, maxTitleWidth, availableWidth))
    height: titleText.implicitHeight
    clip: true

    function restartScroll() {
        scrollAnimation.stop()
        titleText.x = 0
        if (titleText.implicitWidth > width)
            scrollAnimation.start()
    }

    onWidthChanged: Qt.callLater(titleClip.restartScroll)

    Text {
        id: titleText
        x: 0
        text: titleClip.title
        color: "#eee7f0"
        font.family: "IosevkaNerdFontMono"
        font.pixelSize: 14

        onTextChanged: Qt.callLater(titleClip.restartScroll)
    }

    SequentialAnimation {
        id: scrollAnimation
        loops: Animation.Infinite

        PauseAnimation {
            duration: 10
        }

        NumberAnimation {
            target: titleText
            property: "x"
            to: -(titleText.implicitWidth - titleClip.width)
            duration: Math.max(1000, (titleText.implicitWidth - titleClip.width) * 30)
            easing.type: Easing.Linear
        }

        PauseAnimation {
            duration: 1200
        }

        NumberAnimation {
            target: titleText
            property: "x"
            to: 0
            duration: Math.max(1000, (titleText.implicitWidth - titleClip.width) * 30)
            easing.type: Easing.Linear
        }
    }
}
