import QtQuick
import QtQuick.Window
import QtQuick.Layouts
import StreamBeats

// Adaptive application shell: desktop sidebar + docked player above a
// breakpoint, bottom nav + mini player + full-screen now playing below it.
Window {
    id: appWindow

    width: 1280
    height: 800
    minimumWidth: 360
    minimumHeight: 480
    visible: true
    title: "StreamBeats"
    color: Theme.backgroundBase

    readonly property bool compact: width < Theme.compactBreakpoint
    property string currentPage: "home"
    property bool showNowPlaying: false

    readonly property var _detailPages: ["playlist", "artist", "settings"]

    function pageIndex(page) {
        switch (page) {
        case "home": return 0
        case "search": return 1
        case "library": return 2
        case "playlist": return 3
        case "artist": return 4
        case "settings": return 5
        default: return 0
        }
    }

    Connections {
        target: HomeController
        function onOpenLibraryRequested() { appWindow.currentPage = "library" }
    }

    Connections {
        target: LibraryController
        function onOpenPlaylistRequested(id) {
            PlaylistController.load(id)
            appWindow.currentPage = "playlist"
        }
        function onOpenArtistRequested(id) {
            ArtistController.load(id)
            appWindow.currentPage = "artist"
        }
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        Sidebar {
            Layout.fillHeight: true
            visible: !appWindow.compact
            currentPage: appWindow.currentPage
            onPageRequested: page => appWindow.currentPage = page
            onPlaylistRequested: id => {
                PlaylistController.load(id)
                appWindow.currentPage = "playlist"
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: Theme.dp(56)
                Layout.leftMargin: Theme.dp(Theme.spacingLg)
                Layout.rightMargin: Theme.dp(Theme.spacingLg)

                IconButton {
                    icon: "back"
                    visible: appWindow._detailPages.indexOf(appWindow.currentPage) !== -1
                    onClicked: appWindow.currentPage = "home"
                }

                Text {
                    visible: appWindow.compact
                    Layout.fillWidth: true
                    text: "StreamBeats"
                    color: Theme.textPrimary
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(18)
                    font.weight: Theme.weightExtraBold
                }

                Item { Layout.fillWidth: !appWindow.compact }

                IconButton {
                    icon: "gear"
                    active: appWindow.currentPage === "settings"
                    onClicked: appWindow.currentPage = "settings"
                }
            }

            StackLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                currentIndex: appWindow.pageIndex(appWindow.currentPage)

                HomePage { compact: appWindow.compact }
                SearchPage { compact: appWindow.compact }
                LibraryPage { compact: appWindow.compact }
                PlaylistPage { compact: appWindow.compact }
                ArtistPage { compact: appWindow.compact }
                SettingsPage { compact: appWindow.compact }
            }

            PlayerBar {
                Layout.fillWidth: true
                visible: !appWindow.compact
            }

            MiniPlayer {
                Layout.fillWidth: true
                visible: appWindow.compact
                onExpandRequested: appWindow.showNowPlaying = true
            }

            BottomNav {
                Layout.fillWidth: true
                visible: appWindow.compact
                currentPage: appWindow.currentPage
                onPageRequested: page => appWindow.currentPage = page
            }
        }
    }

    NowPlayingScreen {
        anchors.fill: parent
        visible: appWindow.compact && appWindow.showNowPlaying
        onCloseRequested: appWindow.showNowPlaying = false
    }
}
