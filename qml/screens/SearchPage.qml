import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import StreamBeats

Flickable {
    id: root

    property bool compact: false

    contentWidth: width
    contentHeight: column.implicitHeight + Theme.dp(Theme.spacingXl) * 2
    boundsBehavior: Flickable.StopAtBounds
    clip: true

    ColumnLayout {
        id: column
        x: Theme.dp(Theme.spacingXl)
        y: Theme.dp(Theme.spacingXl)
        width: root.width - Theme.dp(Theme.spacingXl) * 2
        spacing: Theme.dp(Theme.spacingXl)

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: Theme.dp(48)
            radius: Theme.dp(Theme.radiusPill)
            color: Theme.surfaceElevated

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: Theme.dp(Theme.spacingLg)
                anchors.rightMargin: Theme.dp(Theme.spacingLg)
                spacing: Theme.dp(Theme.spacingSm)

                AppIcon {
                    icon: "search"
                    size: Theme.dp(18)
                    color: Theme.textSecondary
                }

                TextField {
                    id: searchField
                    Layout.fillWidth: true
                    placeholderText: "What do you want to listen to?"
                    color: Theme.textPrimary
                    placeholderTextColor: Theme.textMuted
                    selectionColor: Theme.accent
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(Theme.fontSizeBody)
                    background: Item {}
                    onTextChanged: SearchController.search(text)
                }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            visible: !SearchController.hasResults
            spacing: Theme.dp(Theme.spacingMd)

            SectionHeader {
                Layout.fillWidth: true
                title: "Browse all"
                showAction: false
            }

            Flow {
                Layout.fillWidth: true
                spacing: Theme.dp(Theme.spacingMd)

                Repeater {
                    model: SearchController.genres
                    delegate: GenreCard {
                        width: root.compact
                            ? (column.width - Theme.dp(Theme.spacingMd)) / 2
                            : (column.width - Theme.dp(Theme.spacingMd) * 3) / 4
                        label: model.name
                        baseColor: model.color
                        thumbnailUrl: model.thumbnailUrl
                        onClicked: searchField.text = model.name
                    }
                }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            visible: SearchController.hasResults
            spacing: Theme.dp(Theme.spacingXl)

            ColumnLayout {
                Layout.fillWidth: true
                visible: SearchController.trackResults.count > 0
                spacing: Theme.dp(Theme.spacingSm)

                SectionHeader { Layout.fillWidth: true; title: "Songs"; showAction: false }

                Repeater {
                    model: SearchController.trackResults
                    delegate: TrackRow {
                        Layout.fillWidth: true
                        index: model.index
                        title: model.title
                        artist: model.artist
                        album: model.album
                        durationText: model.durationText
                        coverUrl: model.coverUrl
                        isPlaying: model.isPlaying
                        onClicked: SearchController.playTrack(model.index)
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                visible: SearchController.playlistResults.count > 0
                spacing: Theme.dp(Theme.spacingSm)

                SectionHeader { Layout.fillWidth: true; title: "Playlists"; showAction: false }

                Flow {
                    Layout.fillWidth: true
                    spacing: Theme.dp(Theme.spacingMd)

                    Repeater {
                        model: SearchController.playlistResults
                        delegate: PlaylistCard {
                            coverUrl: model.coverUrl
                            title: model.title
                            description: model.description
                            onClicked: LibraryController.openPlaylist(model.id)
                        }
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                visible: SearchController.artistResults.count > 0
                spacing: Theme.dp(Theme.spacingSm)

                SectionHeader { Layout.fillWidth: true; title: "Artists"; showAction: false }

                Flow {
                    Layout.fillWidth: true
                    spacing: Theme.dp(Theme.spacingMd)

                    Repeater {
                        model: SearchController.artistResults
                        delegate: PlaylistCard {
                            coverUrl: model.imageUrl
                            title: model.name
                            description: "Artist"
                            onClicked: LibraryController.openArtist(model.id)
                        }
                    }
                }
            }
        }
    }
}
