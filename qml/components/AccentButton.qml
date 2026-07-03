import QtQuick
import StreamBeats

// Round gold accent button — the primary play/pause control.
Item {
    id: root

    property string icon: "play"
    property real diameter: Theme.dp(56)
    signal clicked()

    implicitWidth: diameter
    implicitHeight: diameter

    Rectangle {
        id: bg
        anchors.fill: parent
        radius: width / 2
        color: mouseArea.pressed ? Theme.accentPressed
            : (mouseArea.containsMouse ? Theme.accentHover : Theme.accent)
        scale: mouseArea.pressed ? 0.94 : 1.0
        Behavior on color { ColorAnimation { duration: 120 } }
        Behavior on scale { NumberAnimation { duration: 100 } }
    }

    AppIcon {
        anchors.centerIn: parent
        anchors.horizontalCenterOffset: root.icon === "play" ? root.diameter * 0.04 : 0
        icon: root.icon
        color: Theme.accentText
        size: root.diameter * 0.4
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
