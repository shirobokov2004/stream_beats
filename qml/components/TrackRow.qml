import QtQuick
import QtQuick.Layouts
import StreamBeats

// A single track table row: index/now-playing indicator, cover, title/artist,
// album, duration. Hover highlight; the playing row shows an accent title.
Rectangle {
    id: root

    property int index: 0
    property string title: ""
    property string artist: ""
    property string album: ""
    property string durationText: ""
    property string coverUrl: ""
    property bool isPlaying: false
    property bool showAlbum: true
    signal clicked()

    implicitHeight: Theme.dp(56)
    radius: Theme.dp(Theme.radiusControl)
    color: mouseArea.containsMouse ? Theme.surfaceElevated : "transparent"
    Behavior on color { ColorAnimation { duration: 100 } }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: Theme.dp(Theme.spacingMd)
        anchors.rightMargin: Theme.dp(Theme.spacingMd)
        spacing: Theme.dp(Theme.spacingMd)

        Item {
            Layout.preferredWidth: Theme.dp(24)
            Layout.preferredHeight: Theme.dp(24)

            Text {
                anchors.centerIn: parent
                visible: !root.isPlaying
                text: String(root.index + 1)
                color: Theme.textSecondary
                font.family: Theme.fontFamily
                font.pixelSize: Theme.sp(Theme.fontSizeBody)
            }

            AppIcon {
                anchors.centerIn: parent
                visible: root.isPlaying
                icon: "pause"
                size: Theme.dp(14)
                color: Theme.accent
            }
        }

        CoverArt {
            Layout.preferredWidth: Theme.dp(40)
            Layout.preferredHeight: Theme.dp(40)
            source: root.coverUrl
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.dp(2)

            Text {
                Layout.fillWidth: true
                text: root.title
                color: root.isPlaying ? Theme.accent : Theme.textPrimary
                font.family: Theme.fontFamily
                font.pixelSize: Theme.sp(Theme.fontSizeBody)
                font.weight: Theme.weightMedium
                elide: Text.ElideRight
            }

            Text {
                Layout.fillWidth: true
                text: root.artist
                color: Theme.textSecondary
                font.family: Theme.fontFamily
                font.pixelSize: Theme.sp(Theme.fontSizeMetadata)
                elide: Text.ElideRight
            }
        }

        Text {
            visible: root.showAlbum
            Layout.preferredWidth: Theme.dp(160)
            text: root.album
            color: Theme.textSecondary
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeMetadata)
            elide: Text.ElideRight
        }

        Text {
            text: root.durationText
            color: Theme.textSecondary
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeMetadata)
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
