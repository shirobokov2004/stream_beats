import QtQuick
import QtQuick.Layouts
import StreamBeats

// Desktop global player bar, docked full-width at the bottom of the shell.
Rectangle {
    id: root
    color: Theme.backgroundSidebar
    implicitHeight: Theme.dp(Theme.playerBarHeight)

    Rectangle {
        width: parent.width
        height: 1
        color: Theme.border
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: Theme.dp(Theme.spacingLg)
        anchors.rightMargin: Theme.dp(Theme.spacingLg)
        spacing: Theme.dp(Theme.spacingLg)

        RowLayout {
            Layout.preferredWidth: Theme.dp(280)
            spacing: Theme.dp(Theme.spacingMd)
            visible: PlayerController.hasTrack

            CoverArt {
                Layout.preferredWidth: Theme.dp(56)
                Layout.preferredHeight: Theme.dp(56)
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
                icon: PlayerController.isLiked ? "heart-filled" : "heart"
                active: PlayerController.isLiked
                onClicked: PlayerController.toggleLike()
            }
        }

        Text {
            visible: !PlayerController.hasTrack
            Layout.preferredWidth: Theme.dp(280)
            text: "Select a song to start playing"
            color: Theme.textMuted
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeMetadata)
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignVCenter
            spacing: Theme.dp(Theme.spacingXs)

            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: Theme.dp(Theme.spacingMd)

                IconButton {
                    icon: "shuffle"
                    active: PlayerController.shuffle
                    onClicked: PlayerController.toggleShuffle()
                }
                IconButton {
                    icon: "previous"
                    onClicked: PlayerController.previous()
                }
                AccentButton {
                    diameter: Theme.dp(36)
                    icon: PlayerController.isPlaying ? "pause" : "play"
                    onClicked: PlayerController.toggle()
                }
                IconButton {
                    icon: "next"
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

                Text {
                    text: PlayerController.positionText
                    color: Theme.textSecondary
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(11)
                }

                Item {
                    Layout.fillWidth: true
                    Layout.preferredHeight: Theme.dp(4)

                    Rectangle {
                        anchors.fill: parent
                        radius: height / 2
                        color: Theme.surfaceElevated
                    }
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

                Text {
                    text: PlayerController.durationText
                    color: Theme.textSecondary
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.sp(11)
                }
            }
        }

        RowLayout {
            Layout.preferredWidth: Theme.dp(160)
            spacing: Theme.dp(Theme.spacingSm)

            IconButton {
                icon: PlayerController.volume <= 0 ? "volume-muted" : "volume"
                onClicked: PlayerController.setVolume(PlayerController.volume > 0 ? 0 : 0.75)
            }

            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: Theme.dp(4)

                Rectangle {
                    anchors.fill: parent
                    radius: height / 2
                    color: Theme.surfaceElevated
                }
                Rectangle {
                    width: parent.width * PlayerController.volume
                    height: parent.height
                    radius: height / 2
                    color: Theme.textPrimary
                }

                MouseArea {
                    id: volumeSlider
                    anchors.fill: parent
                    onClicked: mouse => PlayerController.setVolume(mouse.x / volumeSlider.width)
                }
            }
        }
    }
}
