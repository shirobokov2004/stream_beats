import QtQuick
import QtQuick.Layouts
import StreamBeats

// Mobile full-screen now-playing surface, opened by tapping the MiniPlayer.
Rectangle {
    id: root
    color: Theme.backgroundBase

    signal closeRequested()

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.dp(Theme.spacingLg)
        spacing: Theme.dp(Theme.spacingLg)

        RowLayout {
            Layout.fillWidth: true

            IconButton {
                icon: "chevron-down"
                onClicked: root.closeRequested()
            }

            Text {
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter
                text: "NOW PLAYING"
                color: Theme.textSecondary
                font.family: Theme.fontFamily
                font.pixelSize: Theme.sp(Theme.fontSizeCaption)
                font.weight: Theme.weightMedium
            }

            IconButton {
                icon: "more"
            }
        }

        Item { Layout.fillHeight: true }

        CoverArt {
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredWidth: Math.min(root.width - Theme.dp(Theme.spacingXxl) * 2, Theme.dp(320))
            Layout.preferredHeight: Layout.preferredWidth
            radius: Theme.dp(Theme.radiusCard)
            source: PlayerController.coverUrl
        }

        Item { Layout.fillHeight: true }

        RowLayout {
            Layout.fillWidth: true

            ColumnLayout {
                Layout.fillWidth: true
                spacing: Theme.dp(4)

                Text {
                    Layout.fillWidth: true
                    text: PlayerController.title
                    color: Theme.textPrimary
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(Theme.fontSizeH2)
                    font.weight: Theme.weightBold
                    elide: Text.ElideRight
                }
                Text {
                    Layout.fillWidth: true
                    text: PlayerController.artist
                    color: Theme.textSecondary
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(Theme.fontSizeBody)
                    elide: Text.ElideRight
                }
            }

            IconButton {
                icon: PlayerController.isLiked ? "heart-filled" : "heart"
                active: PlayerController.isLiked
                onClicked: PlayerController.toggleLike()
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingXs)

            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: Theme.dp(4)

                Rectangle { anchors.fill: parent; radius: height / 2; color: Theme.surfaceElevated }
                Rectangle {
                    width: parent.width * PlayerController.progress
                    height: parent.height
                    radius: height / 2
                    color: Theme.accent
                }
                MouseArea {
                    anchors.fill: parent
                    onClicked: mouse => PlayerController.seek(mouse.x / width)
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Text {
                    Layout.fillWidth: true
                    text: PlayerController.positionText
                    color: Theme.textSecondary
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(11)
                }
                Text {
                    text: PlayerController.durationText
                    color: Theme.textSecondary
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(11)
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignHCenter
            spacing: Theme.dp(Theme.spacingLg)

            IconButton {
                icon: "shuffle"
                active: PlayerController.shuffle
                onClicked: PlayerController.toggleShuffle()
            }
            IconButton {
                icon: "previous"
                size: Theme.dp(24)
                onClicked: PlayerController.previous()
            }
            AccentButton {
                diameter: Theme.dp(64)
                icon: PlayerController.isPlaying ? "pause" : "play"
                onClicked: PlayerController.toggle()
            }
            IconButton {
                icon: "next"
                size: Theme.dp(24)
                onClicked: PlayerController.next()
            }
            IconButton {
                icon: PlayerController.repeatMode === PlayerController.One ? "repeat-one" : "repeat"
                active: PlayerController.repeatMode !== PlayerController.Off
                onClicked: PlayerController.cycleRepeat()
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingSm)

            IconButton {
                icon: PlayerController.volume <= 0 ? "volume-muted" : "volume"
                onClicked: PlayerController.setVolume(PlayerController.volume > 0 ? 0 : 0.75)
            }
            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: Theme.dp(4)
                Rectangle { anchors.fill: parent; radius: height / 2; color: Theme.surfaceElevated }
                Rectangle {
                    width: parent.width * PlayerController.volume
                    height: parent.height
                    radius: height / 2
                    color: Theme.textPrimary
                }
                MouseArea {
                    anchors.fill: parent
                    onClicked: mouse => PlayerController.setVolume(mouse.x / width)
                }
            }
        }
    }
}
