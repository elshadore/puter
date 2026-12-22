import QtQuick

Item {
    id: titleClip

    property string title: ""
    property int maxTitleWidth: 500
    property real availableWidth: Infinity
    property int gap: 32

    readonly property real period: titleText.implicitWidth + gap
    readonly property int copyCount: Math.max(2, Math.ceil((width + gap) / Math.max(1, period)) + 1)

    width: Math.max(0, Math.min(maxTitleWidth, availableWidth))
    height: titleText.implicitHeight
    clip: true
    transform: Translate { y: 1 }

    function restartScroll() {
        scrollAnimation.stop()
        marquee.x = 0
        scrollAnimation.start()
    }

    onWidthChanged: Qt.callLater(titleClip.restartScroll)

    Item {
        id: marquee
        x: 0
        width: titleClip.copyCount * titleClip.period - titleClip.gap
        height: titleClip.height

        Text {
            id: titleText
            x: 0
            text: titleClip.title
            color: "#eee7f0"
            font.family: "IosevkaNerdFontMono"
            font.pixelSize: 14

            onTextChanged: Qt.callLater(titleClip.restartScroll)
        }

        Repeater {
            model: titleClip.copyCount - 1

            Text {
                x: (index + 1) * titleClip.period
                text: titleClip.title
                color: "#eee7f0"
                font.family: "IosevkaNerdFontMono"
                font.pixelSize: 14
            }
        }
    }

    NumberAnimation {
        id: scrollAnimation
        target: marquee
        property: "x"
        from: 0
        to: -(titleText.implicitWidth + titleClip.gap)
        duration: Math.max(1000, (titleText.implicitWidth + titleClip.gap) * 30)
        loops: Animation.Infinite
        easing.type: Easing.Linear
    }
}
