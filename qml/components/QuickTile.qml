import QtQuick
import QtQuick.Layouts
import StreamBeats

// Horizontal small tile: thumbnail + name, used in the Home quick-access grid.
Rectangle {
    id: root

    property string coverUrl: ""
    property string title: ""
    signal clicked()

    implicitHeight: Theme.dp(56)
    radius: Theme.dp(Theme.radiusCard)
    color: mouseArea.containsMouse ? Theme.surfaceElevated : Theme.surface
    Behavior on color { ColorAnimation { duration: 120 } }

    RowLayout {
        anchors.fill: parent
        anchors.margins: Theme.dp(Theme.spacingXs)
        spacing: Theme.dp(Theme.spacingSm)

        CoverArt {
            Layout.preferredWidth: parent.height - Theme.dp(Theme.spacingXs) * 2
            Layout.preferredHeight: Layout.preferredWidth
            source: root.coverUrl
        }

        Text {
            Layout.fillWidth: true
            Layout.rightMargin: Theme.dp(Theme.spacingSm)
            text: root.title
            color: Theme.textPrimary
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeBody)
            font.weight: Theme.weightBold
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
