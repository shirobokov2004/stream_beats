import QtQuick
import StreamBeats

// Fully-rounded filter pill (Playlists / Albums / Artists, Follow, etc).
Item {
    id: root

    property string text: ""
    property bool checked: false
    signal clicked()

    implicitHeight: Theme.dp(36)
    implicitWidth: label.implicitWidth + Theme.dp(Theme.spacingLg) * 2

    Rectangle {
        anchors.fill: parent
        radius: Theme.dp(Theme.radiusPill)
        color: root.checked ? Theme.accent : (mouseArea.containsMouse ? Theme.surfaceElevated : Theme.surface)
        border.width: root.checked ? 0 : 1
        border.color: Theme.border
        Behavior on color { ColorAnimation { duration: 120 } }
    }

    Text {
        id: label
        anchors.centerIn: parent
        text: root.text
        font.family: Theme.fontFamily
        font.pixelSize: Theme.sp(Theme.fontSizeBody)
        font.weight: Theme.weightMedium
        color: root.checked ? Theme.accentText : Theme.textPrimary
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
