import QtQuick
import QtQuick.Layouts
import StreamBeats

// Sidebar navigation row: icon + label, gold when active.
Item {
    id: root

    property string icon: "home"
    property string label: ""
    property bool active: false
    signal clicked()

    implicitHeight: Theme.dp(44)

    Rectangle {
        anchors.fill: parent
        radius: Theme.dp(Theme.radiusControl)
        color: root.active ? Theme.surfaceElevated : (mouseArea.containsMouse ? Theme.surface : "transparent")
        Behavior on color { ColorAnimation { duration: 120 } }
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: Theme.dp(Theme.spacingMd)
        anchors.rightMargin: Theme.dp(Theme.spacingMd)
        spacing: Theme.dp(Theme.spacingMd)

        AppIcon {
            icon: root.icon
            size: Theme.dp(20)
            color: root.active ? Theme.accent : Theme.textSecondary
        }

        Text {
            Layout.fillWidth: true
            text: root.label
            color: root.active ? Theme.textPrimary : Theme.textSecondary
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeBody)
            font.weight: root.active ? Theme.weightBold : Theme.weightMedium
            elide: Text.ElideRight
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
