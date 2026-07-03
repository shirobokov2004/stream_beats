import QtQuick
import StreamBeats

// Draggable value slider used for UI scale and volume settings.
Item {
    id: root

    property real value: 0.5
    property real from: 0
    property real to: 1
    signal moved(real value)

    implicitHeight: Theme.dp(20)

    readonly property real _fraction: to > from ? Math.max(0, Math.min(1, (value - from) / (to - from))) : 0

    Rectangle {
        anchors.verticalCenter: parent.verticalCenter
        width: parent.width
        height: Theme.dp(4)
        radius: height / 2
        color: Theme.surfaceElevated
    }

    Rectangle {
        anchors.verticalCenter: parent.verticalCenter
        width: parent.width * root._fraction
        height: Theme.dp(4)
        radius: height / 2
        color: Theme.accent
    }

    Rectangle {
        width: Theme.dp(16)
        height: Theme.dp(16)
        radius: width / 2
        color: Theme.textPrimary
        anchors.verticalCenter: parent.verticalCenter
        x: root._fraction * (parent.width - width)
    }

    MouseArea {
        anchors.fill: parent
        onPressed: mouse => root._setFromX(mouse.x)
        onPositionChanged: mouse => { if (pressed) root._setFromX(mouse.x) }
    }

    function _setFromX(x) {
        const fraction = Math.max(0, Math.min(1, x / width))
        root.moved(root.from + fraction * (root.to - root.from))
    }
}
