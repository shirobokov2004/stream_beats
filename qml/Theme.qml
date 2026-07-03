pragma Singleton
import QtQuick
import StreamBeats

// Single source of truth for every visual token in the app. All values
// derive from the Settings backend singleton so appearance changes apply
// live, everywhere, without restart. No component should ever write a
// literal color/font/size — everything routes through this object.
QtObject {
    id: root

    readonly property var _presets: ({
        "Dark": {
            backgroundBase: "#121212",
            backgroundSidebar: "#0A0A0A",
            surface: "#1A1A1A",
            surfaceElevated: "#242424",
            textPrimary: "#EDEAE0",
            textSecondary: "#A0A0A0",
            textMuted: "#6E6E6E"
        },
        "Midnight": {
            backgroundBase: "#10141C",
            backgroundSidebar: "#080B11",
            surface: "#181D28",
            surfaceElevated: "#222838",
            textPrimary: "#E9ECF4",
            textSecondary: "#9AA4B8",
            textMuted: "#5C6577"
        },
        "Amoled": {
            backgroundBase: "#000000",
            backgroundSidebar: "#000000",
            surface: "#0B0B0B",
            surfaceElevated: "#171717",
            textPrimary: "#F4F4F0",
            textSecondary: "#9E9E9E",
            textMuted: "#5A5A5A"
        }
    })

    readonly property var _preset: _presets[Settings.themePreset] !== undefined
        ? _presets[Settings.themePreset] : _presets["Dark"]

    // --- Colors -----------------------------------------------------------
    readonly property color backgroundBase: _preset.backgroundBase
    readonly property color backgroundSidebar: _preset.backgroundSidebar
    readonly property color surface: _preset.surface
    readonly property color surfaceElevated: _preset.surfaceElevated
    readonly property color border: Qt.rgba(1, 1, 1, 0.08)
    readonly property color textPrimary: _preset.textPrimary
    readonly property color textSecondary: _preset.textSecondary
    readonly property color textMuted: _preset.textMuted

    readonly property color accent: Settings.accentColor
    readonly property color accentHover: Qt.lighter(Settings.accentColor, 1.14)
    readonly property color accentPressed: Qt.darker(Settings.accentColor, 1.16)
    readonly property color accentText: "#1A1600"
    readonly property color genreText: "#FFFFFF"

    // Fixed brand palette for genre cards — intentionally not themeable.
    readonly property color genrePop: "#EC2891"
    readonly property color genreRock: "#F0801E"
    readonly property color genreHipHop: "#A855E0"
    readonly property color genreElectronic: "#2E7FF0"
    readonly property color genreJazz: "#16C55A"
    readonly property color genreClassical: "#E8A400"

    function genreColor(name) {
        switch (name) {
        case "Pop": return root.genrePop
        case "Rock": return root.genreRock
        case "Hip-Hop": return root.genreHipHop
        case "Electronic": return root.genreElectronic
        case "Jazz": return root.genreJazz
        case "Classical": return root.genreClassical
        default: return root.accent
        }
    }

    // --- Typography ---------------------------------------------------------
    readonly property string fontFamily: Settings.fontFamily

    readonly property int weightRegular: Font.Normal
    readonly property int weightMedium: Font.Medium
    readonly property int weightBold: Font.Bold
    readonly property int weightExtraBold: Font.ExtraBold

    readonly property int fontSizeDisplay: 56
    readonly property int fontSizeH1: 32
    readonly property int fontSizeH2: 22
    readonly property int fontSizeBody: 15
    readonly property int fontSizeCaption: 12
    readonly property int fontSizeMetadata: 13

    // --- Shape & spacing (base, unscaled — pass through dp()/sp()) --------
    readonly property int radiusCard: 8
    readonly property int radiusCover: 6
    readonly property int radiusPill: 999
    readonly property int radiusControl: 6

    readonly property int spacingXs: 4
    readonly property int spacingSm: 8
    readonly property int spacingMd: 12
    readonly property int spacingLg: 16
    readonly property int spacingXl: 24
    readonly property int spacingXxl: 32

    readonly property int sidebarWidth: 240
    readonly property int playerBarHeight: 88
    readonly property int mobileNavHeight: 56
    readonly property int compactBreakpoint: 720

    // --- Scale --------------------------------------------------------------
    readonly property real scale: Settings.uiScale

    function sp(px) { return px * root.scale }
    function dp(px) { return px * root.scale }
}
