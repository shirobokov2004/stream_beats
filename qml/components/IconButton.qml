import QtQuick
import StreamBeats

// Small transparent icon button used for heart, more, back, shuffle, repeat, volume, etc.
Item {
    id: root

    property string icon: "heart"
    property real size: Theme.dp(20)
    property real hitSize: Math.max(size + Theme.dp(16), Theme.dp(36))
    property color iconColor: Theme.textSecondary
    property color activeColor: Theme.accent
    property bool active: false
    signal clicked()

    implicitWidth: hitSize
    implicitHeight: hitSize

    Rectangle {
        anchors.fill: parent
        radius: width / 2
        color: Theme.surfaceElevated
        opacity: mouseArea.containsMouse ? 1.0 : 0.0
        Behavior on opacity { NumberAnimation { duration: 120 } }
    }

    AppIcon {
        anchors.centerIn: parent
        icon: root.icon
        size: root.size
        color: root.active ? root.activeColor : (mouseArea.containsMouse ? Theme.textPrimary : root.iconColor)
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
