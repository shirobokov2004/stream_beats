import QtQuick
import QtQuick.Layouts
import StreamBeats

// Mobile mini-player strip shown above the bottom nav. Tapping it (outside
// the transport button) opens the full-screen NowPlayingScreen.
Rectangle {
    id: root
    color: Theme.surfaceElevated
    implicitHeight: Theme.dp(64)
    visible: PlayerController.hasTrack

    signal expandRequested()

    Rectangle {
        id: progressTrack
        anchors.top: parent.top
        width: parent.width
        height: Theme.dp(2)
        color: Theme.surfaceElevated

        Rectangle {
            width: parent.width * PlayerController.progress
            height: parent.height
            color: Theme.accent
        }
    }

    RowLayout {
        anchors.fill: parent
        anchors.topMargin: progressTrack.height
        anchors.leftMargin: Theme.dp(Theme.spacingMd)
        anchors.rightMargin: Theme.dp(Theme.spacingMd)
        spacing: Theme.dp(Theme.spacingMd)

        CoverArt {
            Layout.preferredWidth: Theme.dp(44)
            Layout.preferredHeight: Theme.dp(44)
            source: PlayerController.coverUrl
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.dp(2)

            Text {
                Layout.fillWidth: true
                text: PlayerController.title
                color: Theme.textPrimary
                font.family: Theme.fontFamily
                font.pixelSize: Theme.sp(Theme.fontSizeBody)
                font.weight: Theme.weightMedium
                elide: Text.ElideRight
            }

            Text {
                Layout.fillWidth: true
                text: PlayerController.artist
                color: Theme.textSecondary
                font.family: Theme.fontFamily
                font.pixelSize: Theme.sp(Theme.fontSizeMetadata)
                elide: Text.ElideRight
            }
        }

        IconButton {
            icon: PlayerController.isPlaying ? "pause" : "play"
            iconColor: Theme.textPrimary
            onClicked: PlayerController.toggle()
        }
    }

    MouseArea {
        anchors.fill: parent
        z: -1
        cursorShape: Qt.PointingHandCursor
        onClicked: root.expandRequested()
    }
}
