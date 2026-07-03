import QtQuick
import QtQuick.Layouts
import StreamBeats

Flickable {
    id: root

    property bool compact: false
    property int filterIndex: 0 // 0 = Playlists, 1 = Albums, 2 = Artists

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

        Text {
            Layout.fillWidth: true
            text: "Your Library"
            color: Theme.textPrimary
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeH1)
            font.weight: Theme.weightBold
        }

        RowLayout {
            spacing: Theme.dp(Theme.spacingSm)

            PillButton { text: "Playlists"; checked: root.filterIndex === 0; onClicked: root.filterIndex = 0 }
            PillButton { text: "Albums"; checked: root.filterIndex === 1; onClicked: root.filterIndex = 1 }
            PillButton { text: "Artists"; checked: root.filterIndex === 2; onClicked: root.filterIndex = 2 }
        }

        Flow {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingMd)
            visible: root.filterIndex === 0

            Repeater {
                model: LibraryController.playlists
                delegate: PlaylistCard {
                    coverUrl: model.coverUrl
                    title: model.title
                    description: model.description
                    onClicked: LibraryController.openPlaylist(model.id)
                    onPlayClicked: {
                        PlaylistController.load(model.id)
                        PlaylistController.play()
                    }
                }
            }
        }

        Flow {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingMd)
            visible: root.filterIndex === 1

            Repeater {
                model: LibraryController.albums
                delegate: PlaylistCard {
                    coverUrl: model.coverUrl
                    title: model.title
                    description: model.artistName + " · " + model.year
                }
            }
        }

        Flow {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingMd)
            visible: root.filterIndex === 2

            Repeater {
                model: LibraryController.artists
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
