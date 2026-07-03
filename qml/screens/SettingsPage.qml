import QtQuick
import QtQuick.Layouts
import StreamBeats

Flickable {
    id: root

    property bool compact: false

    readonly property var _accentSwatches: ["#E9D24B", "#EC2891", "#2E7FF0", "#16C55A", "#A855E0", "#F0801E"]
    readonly property var _audioQualities: ["Low", "Normal", "High", "Lossless"]

    contentWidth: width
    contentHeight: column.implicitHeight + Theme.dp(Theme.spacingXl) * 2
    boundsBehavior: Flickable.StopAtBounds
    clip: true

    ColumnLayout {
        id: column
        x: Theme.dp(Theme.spacingXl)
        y: Theme.dp(Theme.spacingXl)
        width: Math.min(root.width - Theme.dp(Theme.spacingXl) * 2, Theme.dp(640))
        spacing: Theme.dp(Theme.spacingXxl)

        Text {
            Layout.fillWidth: true
            text: "Settings"
            color: Theme.textPrimary
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeH1)
            font.weight: Theme.weightBold
        }

        // --- Appearance --------------------------------------------------
        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingMd)

            Text {
                text: "Appearance"
                color: Theme.textPrimary
                font.family: Theme.fontFamily
                font.pixelSize: Theme.sp(Theme.fontSizeH2)
                font.weight: Theme.weightBold
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: appearanceCard.implicitHeight + Theme.dp(Theme.spacingLg) * 2
                radius: Theme.dp(Theme.radiusCard)
                color: Theme.surface

                ColumnLayout {
                    id: appearanceCard
                    anchors.fill: parent
                    anchors.margins: Theme.dp(Theme.spacingLg)
                    spacing: Theme.dp(Theme.spacingLg)

                    SettingsRow {
                        label: "Theme"
                        description: "Overall color scheme"

                        ThemedComboBox {
                            model: Settings.availableThemes()
                            Component.onCompleted: currentIndex = model.indexOf(Settings.themePreset)
                            onActivated: Settings.themePreset = model[currentIndex]
                        }
                    }

                    SettingsRow {
                        label: "Accent color"
                        description: "Used for play controls, progress, and highlights"

                        RowLayout {
                            spacing: Theme.dp(Theme.spacingSm)

                            Repeater {
                                model: root._accentSwatches
                                delegate: Rectangle {
                                    width: Theme.dp(28)
                                    height: Theme.dp(28)
                                    radius: width / 2
                                    color: modelData
                                    border.width: Qt.colorEqual(Settings.accentColor, modelData) ? 2 : 0
                                    border.color: Theme.textPrimary

                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: Settings.accentColor = modelData
                                    }
                                }
                            }
                        }
                    }

                    SettingsRow {
                        label: "Font"
                        description: "Applies to the whole app"

                        ThemedComboBox {
                            model: Settings.availableFonts()
                            Component.onCompleted: currentIndex = model.indexOf(Settings.fontFamily)
                            onActivated: Settings.fontFamily = model[currentIndex]
                        }
                    }

                    SettingsRow {
                        label: "UI scale"
                        description: Math.round(Settings.uiScale * 100) + "%"

                        ThemedSlider {
                            Layout.preferredWidth: Theme.dp(180)
                            from: 0.8
                            to: 1.5
                            value: Settings.uiScale
                            onMoved: value => Settings.uiScale = value
                        }
                    }
                }
            }
        }

        // --- Playback ------------------------------------------------------
        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingMd)

            Text {
                text: "Playback"
                color: Theme.textPrimary
                font.family: Theme.fontFamily
                font.pixelSize: Theme.sp(Theme.fontSizeH2)
                font.weight: Theme.weightBold
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: playbackCard.implicitHeight + Theme.dp(Theme.spacingLg) * 2
                radius: Theme.dp(Theme.radiusCard)
                color: Theme.surface

                ColumnLayout {
                    id: playbackCard
                    anchors.fill: parent
                    anchors.margins: Theme.dp(Theme.spacingLg)
                    spacing: Theme.dp(Theme.spacingLg)

                    SettingsRow {
                        label: "Default volume"
                        description: Math.round(Settings.defaultVolume * 100) + "%"

                        ThemedSlider {
                            Layout.preferredWidth: Theme.dp(180)
                            value: Settings.defaultVolume
                            onMoved: value => Settings.defaultVolume = value
                        }
                    }

                    SettingsRow {
                        label: "Crossfade"
                        description: Settings.crossfadeEnabled ? Settings.crossfadeSeconds + "s" : "Off"

                        ToggleSwitch {
                            checked: Settings.crossfadeEnabled
                            onToggled: value => Settings.crossfadeEnabled = value
                        }
                    }

                    SettingsRow {
                        label: "Crossfade length"
                        visible: Settings.crossfadeEnabled
                        description: Settings.crossfadeSeconds + " seconds"

                        ThemedSlider {
                            Layout.preferredWidth: Theme.dp(180)
                            from: 0
                            to: 12
                            value: Settings.crossfadeSeconds
                            onMoved: value => Settings.crossfadeSeconds = Math.round(value)
                        }
                    }

                    SettingsRow {
                        label: "Normalize volume"
                        description: "Keep consistent loudness between tracks"

                        ToggleSwitch {
                            checked: Settings.normalizeVolume
                            onToggled: value => Settings.normalizeVolume = value
                        }
                    }

                    SettingsRow {
                        label: "Audio quality"

                        ThemedComboBox {
                            model: root._audioQualities
                            Component.onCompleted: currentIndex = Settings.audioQuality
                            onActivated: Settings.audioQuality = currentIndex
                        }
                    }
                }
            }
        }

        // --- General ------------------------------------------------------
        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingMd)

            Text {
                text: "General"
                color: Theme.textPrimary
                font.family: Theme.fontFamily
                font.pixelSize: Theme.sp(Theme.fontSizeH2)
                font.weight: Theme.weightBold
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: generalCard.implicitHeight + Theme.dp(Theme.spacingLg) * 2
                radius: Theme.dp(Theme.radiusCard)
                color: Theme.surface

                ColumnLayout {
                    id: generalCard
                    anchors.fill: parent
                    anchors.margins: Theme.dp(Theme.spacingLg)
                    spacing: Theme.dp(Theme.spacingLg)

                    SettingsRow {
                        label: "Language"

                        ThemedComboBox {
                            model: Settings.availableLanguages()
                            Component.onCompleted: currentIndex = model.indexOf(Settings.language)
                            onActivated: Settings.language = model[currentIndex]
                        }
                    }

                    SettingsRow {
                        label: "Launch at startup"

                        ToggleSwitch {
                            checked: Settings.launchAtStartup
                            onToggled: value => Settings.launchAtStartup = value
                        }
                    }

                    SettingsRow {
                        label: "Close to tray"
                        description: "Keep StreamBeats running in the background when closed"

                        ToggleSwitch {
                            checked: Settings.closeToTray
                            onToggled: value => Settings.closeToTray = value
                        }
                    }
                }
            }
        }

        // --- About ----------------------------------------------------------
        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.dp(Theme.spacingMd)

            Text {
                text: "About"
                color: Theme.textPrimary
                font.family: Theme.fontFamily
                font.pixelSize: Theme.sp(Theme.fontSizeH2)
                font.weight: Theme.weightBold
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: aboutCard.implicitHeight + Theme.dp(Theme.spacingLg) * 2
                radius: Theme.dp(Theme.radiusCard)
                color: Theme.surface

                ColumnLayout {
                    id: aboutCard
                    anchors.fill: parent
                    anchors.margins: Theme.dp(Theme.spacingLg)
                    spacing: Theme.dp(Theme.spacingSm)

                    Text {
                        text: "StreamBeats"
                        color: Theme.textPrimary
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.sp(Theme.fontSizeBody)
                        font.weight: Theme.weightBold
                    }
                    Text {
                        text: "Version 1.0.0"
                        color: Theme.textSecondary
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.sp(Theme.fontSizeMetadata)
                    }
                    Text {
                        text: "Built with Qt 6 / QML"
                        color: Theme.textSecondary
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.sp(Theme.fontSizeMetadata)
                    }
                }
            }
        }

        PillButton {
            Layout.alignment: Qt.AlignLeft
            text: "Reset to Defaults"
            onClicked: Settings.resetToDefaults()
        }
    }
}
