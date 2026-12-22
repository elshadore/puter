import QtQuick

Item {
    id: titleClip

    property string title: ""
    property int maxTitleWidth: 500
    property real availableWidth: Infinity
    property int gap: 32

    width: Math.max(0, Math.min(titleText.implicitWidth, maxTitleWidth, availableWidth))
    height: titleText.implicitHeight
    clip: true
    transform: Translate { y: 1 }

    function restartScroll() {
        scrollAnimation.stop()
        marquee.x = 0
        if (titleText.implicitWidth > width)
            scrollAnimation.start()
    }

    onWidthChanged: Qt.callLater(titleClip.restartScroll)

    Item {
        id: marquee
        x: 0
        width: titleText.implicitWidth + titleClip.gap + repeatText.implicitWidth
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

        Text {
            id: repeatText
            x: titleText.implicitWidth + titleClip.gap
            text: titleClip.title
            color: "#eee7f0"
            font.family: "IosevkaNerdFontMono"
            font.pixelSize: 14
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
