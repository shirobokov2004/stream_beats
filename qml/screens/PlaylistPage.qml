import QtQuick
import QtQuick.Layouts
import StreamBeats

Flickable {
    id: root

    property bool compact: false

    contentWidth: width
    contentHeight: column.implicitHeight + Theme.dp(Theme.spacingXl)
    boundsBehavior: Flickable.StopAtBounds
    clip: true

    ColumnLayout {
        id: column
        width: root.width
        spacing: 0

        Item {
            Layout.fillWidth: true
            Layout.preferredHeight: Theme.dp(320)

            Rectangle {
                anchors.fill: parent
                gradient: Gradient {
                    GradientStop { position: 0.0; color: Qt.darker(Theme.accent, 3.2) }
                    GradientStop { position: 1.0; color: Theme.backgroundBase }
                }
            }

            RowLayout {
                anchors.fill: parent
                anchors.margins: Theme.dp(Theme.spacingXl)
                spacing: Theme.dp(Theme.spacingXl)

                CoverArt {
                    Layout.preferredWidth: Theme.dp(180)
                    Layout.preferredHeight: Theme.dp(180)
                    Layout.alignment: Qt.AlignBottom
                    radius: Theme.dp(Theme.radiusCard)
                    source: PlaylistController.coverUrl
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignBottom
                    spacing: Theme.dp(Theme.spacingSm)

                    Text {
                        text: "PLAYLIST"
                        color: Theme.textPrimary
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.sp(Theme.fontSizeCaption)
                        font.weight: Theme.weightMedium
                    }
                    Text {
                        Layout.fillWidth: true
                        text: PlaylistController.title
                        color: Theme.textPrimary
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.sp(Theme.fontSizeDisplay)
                        font.weight: Theme.weightExtraBold
                        elide: Text.ElideRight
                    }
                    Text {
                        Layout.fillWidth: true
                        visible: PlaylistController.description.length > 0
                        text: PlaylistController.description
                        color: Theme.textSecondary
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.sp(Theme.fontSizeBody)
                        wrapMode: Text.WordWrap
                    }
                    Text {
                        text: PlaylistController.ownerName + " · " + PlaylistController.trackCountText + " · " + PlaylistController.durationText
                        color: Theme.textSecondary
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.sp(Theme.fontSizeMetadata)
                    }
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.leftMargin: Theme.dp(Theme.spacingXl)
            Layout.rightMargin: Theme.dp(Theme.spacingXl)
            Layout.topMargin: Theme.dp(Theme.spacingLg)
            Layout.bottomMargin: Theme.dp(Theme.spacingLg)
            spacing: Theme.dp(Theme.spacingLg)

            AccentButton {
                icon: PlayerController.isPlaying ? "pause" : "play"
                onClicked: PlayerController.isPlaying ? PlayerController.pause() : PlaylistController.play()
            }

            IconButton {
                icon: PlaylistController.isLiked ? "heart-filled" : "heart"
                active: PlaylistController.isLiked
                onClicked: PlaylistController.toggleLike()
            }

            IconButton {
                icon: "more"
            }

            Item { Layout.fillWidth: true }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.leftMargin: Theme.dp(Theme.spacingXl)
            Layout.rightMargin: Theme.dp(Theme.spacingXl)
            Layout.bottomMargin: Theme.dp(Theme.spacingXl)
            spacing: Theme.dp(Theme.spacingXs)

            RowLayout {
                Layout.fillWidth: true
                visible: !root.compact
                Layout.leftMargin: Theme.dp(Theme.spacingMd) + Theme.dp(24) + Theme.dp(Theme.spacingMd) + Theme.dp(40) + Theme.dp(Theme.spacingMd)

                Text {
                    Layout.fillWidth: true
                    text: "TITLE"
                    color: Theme.textMuted
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(Theme.fontSizeCaption)
                    font.weight: Theme.weightMedium
                }
                Text {
                    Layout.preferredWidth: Theme.dp(160)
                    text: "ALBUM"
                    color: Theme.textMuted
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(Theme.fontSizeCaption)
                    font.weight: Theme.weightMedium
                }
                AppIcon {
                    icon: "clock"
                    size: Theme.dp(14)
                    color: Theme.textMuted
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: Theme.border
            }

            Repeater {
                model: PlaylistController.tracks
                delegate: TrackRow {
                    Layout.fillWidth: true
                    index: model.index
                    title: model.title
                    artist: model.artist
                    album: model.album
                    durationText: model.durationText
                    coverUrl: model.coverUrl
                    isPlaying: model.isPlaying
                    showAlbum: !root.compact
                    onClicked: PlaylistController.playTrack(model.index)
                }
            }
        }
    }
}
