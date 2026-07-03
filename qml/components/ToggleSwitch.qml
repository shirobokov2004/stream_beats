import QtQuick
import StreamBeats

// Compact pill toggle used throughout Settings.
Item {
    id: root

    property bool checked: false
    signal toggled(bool value)

    implicitWidth: Theme.dp(44)
    implicitHeight: Theme.dp(24)

    Rectangle {
        anchors.fill: parent
        radius: height / 2
        color: root.checked ? Theme.accent : Theme.surfaceElevated
        Behavior on color { ColorAnimation { duration: 120 } }
    }

    Rectangle {
        width: parent.height - Theme.dp(4)
        height: width
        radius: width / 2
        color: root.checked ? Theme.accentText : Theme.textSecondary
        anchors.verticalCenter: parent.verticalCenter
        x: root.checked ? parent.width - width - Theme.dp(2) : Theme.dp(2)
        Behavior on x { NumberAnimation { duration: 120 } }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: root.toggled(!root.checked)
    }
}
