import QtQuick
import QtQuick.Layouts
import StreamBeats

// Section title + optional "Show all" action, used above card rows.
RowLayout {
    id: root

    property string title: ""
    property bool showAction: true
    property string actionText: "Show all"
    signal actionClicked()

    Layout.fillWidth: true

    Text {
        Layout.fillWidth: true
        text: root.title
        color: Theme.textPrimary
        font.family: Theme.fontFamily
        font.pixelSize: Theme.sp(Theme.fontSizeH2)
        font.weight: Theme.weightBold
    }

    Text {
        visible: root.showAction
        text: root.actionText
        color: actionArea.containsMouse ? Theme.textPrimary : Theme.textSecondary
        font.family: Theme.fontFamily
        font.pixelSize: Theme.sp(Theme.fontSizeMetadata)
        font.weight: Theme.weightMedium

        MouseArea {
            id: actionArea
            anchors.fill: parent
            anchors.margins: -Theme.dp(Theme.spacingXs)
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: root.actionClicked()
        }
    }
}
