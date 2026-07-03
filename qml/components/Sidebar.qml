import QtQuick
import QtQuick.Layouts
import StreamBeats

// Persistent desktop sidebar: nav items + user playlists.
Rectangle {
    id: root
    color: Theme.backgroundSidebar
    implicitWidth: Theme.dp(Theme.sidebarWidth)

    property string currentPage: "home"
    signal pageRequested(string page)
    signal playlistRequested(string id)

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.dp(Theme.spacingLg)
        spacing: Theme.dp(Theme.spacingLg)

        RowLayout {
            spacing: Theme.dp(Theme.spacingSm)

            Rectangle {
                Layout.preferredWidth: Theme.dp(28)
                Layout.preferredHeight: Theme.dp(28)
                radius: width / 2
                color: Theme.accent
            }

            Text {
                text: "StreamBeats"
                color: Theme.textPrimary
                font.family: Theme.fontFamily
                font.pixelSize: Theme.sp(18)
                font.weight: Theme.weightExtraBold
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingXs)

            NavItem {
                Layout.fillWidth: true
                icon: "home"
                label: "Home"
                active: root.currentPage === "home"
                onClicked: root.pageRequested("home")
            }
            NavItem {
                Layout.fillWidth: true
                icon: "search"
                label: "Search"
                active: root.currentPage === "search"
                onClicked: root.pageRequested("search")
            }
            NavItem {
                Layout.fillWidth: true
                icon: "library"
                label: "Your Library"
                active: root.currentPage === "library"
                onClicked: root.pageRequested("library")
            }
        }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: Theme.border
        }

        Text {
            text: "PLAYLISTS"
            color: Theme.textMuted
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeCaption)
            font.weight: Theme.weightMedium
        }

        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: Theme.dp(2)
            model: LibraryController.playlists

            delegate: Item {
                width: ListView.view.width
                height: Theme.dp(30)

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    width: parent.width
                    text: model.title
                    color: playlistArea.containsMouse ? Theme.textPrimary : Theme.textSecondary
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(Theme.fontSizeBody)
                    elide: Text.ElideRight
                }

                MouseArea {
                    id: playlistArea
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.playlistRequested(model.id)
                }
            }
        }
    }
}
