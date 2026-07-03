import QtQuick
import QtQuick.Layouts
import StreamBeats

// One settings list row: label (+ optional description) on the left, an
// arbitrary control appended by the caller as an extra child on the right.
RowLayout {
    id: root

    property string label: ""
    property string description: ""

    Layout.fillWidth: true
    spacing: Theme.dp(Theme.spacingLg)

    ColumnLayout {
        Layout.fillWidth: true
        spacing: Theme.dp(2)

        Text {
            text: root.label
            color: Theme.textPrimary
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeBody)
            font.weight: Theme.weightMedium
        }

        Text {
            visible: root.description.length > 0
            Layout.fillWidth: true
            text: root.description
            color: Theme.textSecondary
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeMetadata)
            wrapMode: Text.WordWrap
        }
    }
}
