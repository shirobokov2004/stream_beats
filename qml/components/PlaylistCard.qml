import QtQuick
import QtQuick.Layouts
import StreamBeats

// Cover + title + description card, used for playlists and albums.
Rectangle {
    id: root

    property string coverUrl: ""
    property string title: ""
    property string description: ""
    signal clicked()
    signal playClicked()

    implicitWidth: Theme.dp(170)
    implicitHeight: column.implicitHeight + Theme.dp(Theme.spacingMd) * 2
    radius: Theme.dp(Theme.radiusCard)
    color: mouseArea.containsMouse ? Theme.surfaceElevated : Theme.surface
    Behavior on color { ColorAnimation { duration: 120 } }

    ColumnLayout {
        id: column
        anchors.fill: parent
        anchors.margins: Theme.dp(Theme.spacingMd)
        spacing: Theme.dp(Theme.spacingSm)

        Item {
            Layout.fillWidth: true
            Layout.preferredHeight: width

            CoverArt {
                anchors.fill: parent
                source: root.coverUrl
            }

            AccentButton {
                icon: "play"
                diameter: Theme.dp(40)
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                anchors.margins: Theme.dp(Theme.spacingSm)
                opacity: mouseArea.containsMouse ? 1.0 : 0.0
                scale: mouseArea.containsMouse ? 1.0 : 0.85
                Behavior on opacity { NumberAnimation { duration: 120 } }
                Behavior on scale { NumberAnimation { duration: 120 } }
                onClicked: root.playClicked()
            }
        }

        Text {
            Layout.fillWidth: true
            text: root.title
            color: Theme.textPrimary
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeBody)
            font.weight: Theme.weightBold
            elide: Text.ElideRight
        }

        Text {
            Layout.fillWidth: true
            text: root.description
            color: Theme.textSecondary
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeMetadata)
            elide: Text.ElideRight
            maximumLineCount: 2
            wrapMode: Text.WordWrap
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
