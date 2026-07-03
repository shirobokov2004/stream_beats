import QtQuick
import QtQuick.Layouts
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

        Text {
            Layout.fillWidth: true
            text: HomeController.greeting
            color: Theme.textPrimary
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeH1)
            font.weight: Theme.weightBold
        }

        Flow {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingMd)

            Repeater {
                model: HomeController.quickTiles
                delegate: QuickTile {
                    width: root.compact
                        ? (column.width - Theme.dp(Theme.spacingMd)) / 2
                        : (column.width - Theme.dp(Theme.spacingMd) * 2) / 3
                    coverUrl: model.coverUrl
                    title: model.title
                    onClicked: LibraryController.openPlaylist(model.id)
                }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingMd)

            SectionHeader {
                Layout.fillWidth: true
                title: "Made For You"
                onActionClicked: HomeController.showAllMadeForYou()
            }

            Flow {
                Layout.fillWidth: true
                spacing: Theme.dp(Theme.spacingMd)

                Repeater {
                    model: HomeController.madeForYou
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
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingMd)

            SectionHeader {
                Layout.fillWidth: true
                title: "New Releases"
                onActionClicked: HomeController.showAllNewReleases()
            }

            Flow {
                Layout.fillWidth: true
                spacing: Theme.dp(Theme.spacingMd)

                Repeater {
                    model: HomeController.newReleases
                    delegate: PlaylistCard {
                        coverUrl: model.coverUrl
                        title: model.title
                        description: model.artistName + " · " + model.year
                    }
                }
            }
        }
    }
}
