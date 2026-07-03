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
            Layout.preferredHeight: Theme.dp(360)

            CoverArt {
                anchors.fill: parent
                radius: 0
                source: ArtistController.imageUrl
            }

            Rectangle {
                anchors.fill: parent
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "transparent" }
                    GradientStop { position: 1.0; color: Theme.backgroundBase }
                }
            }

            ColumnLayout {
                anchors.left: parent.left
                anchors.bottom: parent.bottom
                anchors.margins: Theme.dp(Theme.spacingXl)
                spacing: Theme.dp(Theme.spacingSm)

                Text {
                    text: "ARTIST"
                    color: Theme.textPrimary
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(Theme.fontSizeCaption)
                    font.weight: Theme.weightMedium
                }
                Text {
                    text: ArtistController.name
                    color: Theme.textPrimary
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(Theme.fontSizeDisplay)
                    font.weight: Theme.weightExtraBold
                }
                Text {
                    text: ArtistController.followersText
                    color: Theme.textSecondary
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(Theme.fontSizeMetadata)
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.margins: Theme.dp(Theme.spacingXl)
            spacing: Theme.dp(Theme.spacingLg)

            AccentButton {
                icon: PlayerController.isPlaying ? "pause" : "play"
                onClicked: PlayerController.isPlaying ? PlayerController.pause() : ArtistController.play()
            }

            PillButton {
                text: ArtistController.isFollowed ? "Following" : "Follow"
                checked: ArtistController.isFollowed
                onClicked: ArtistController.toggleFollow()
            }

            IconButton { icon: "more" }

            Item { Layout.fillWidth: true }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.leftMargin: Theme.dp(Theme.spacingXl)
            Layout.rightMargin: Theme.dp(Theme.spacingXl)
            Layout.bottomMargin: Theme.dp(Theme.spacingXl)
            spacing: Theme.dp(Theme.spacingMd)

            SectionHeader { Layout.fillWidth: true; title: "Popular"; showAction: false }

            Repeater {
                model: ArtistController.popular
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
                    onClicked: ArtistController.playTrack(model.index)
                }
            }

            SectionHeader {
                Layout.fillWidth: true
                Layout.topMargin: Theme.dp(Theme.spacingLg)
                title: "Albums"
                showAction: false
            }

            Flow {
                Layout.fillWidth: true
                spacing: Theme.dp(Theme.spacingMd)

                Repeater {
                    model: ArtistController.albums
                    delegate: PlaylistCard {
                        coverUrl: model.coverUrl
                        title: model.title
                        description: String(model.year)
                    }
                }
            }
        }
    }
}
