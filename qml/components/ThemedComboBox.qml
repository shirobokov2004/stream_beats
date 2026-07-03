import QtQuick
import QtQuick.Controls
import StreamBeats

// Dark-themed ComboBox used for the various Settings selectors.
ComboBox {
    id: control
    implicitHeight: Theme.dp(40)
    implicitWidth: Theme.dp(180)

    background: Rectangle {
        radius: Theme.dp(Theme.radiusControl)
        color: Theme.surfaceElevated
        border.width: 1
        border.color: Theme.border
    }

    contentItem: Text {
        text: control.displayText
        color: Theme.textPrimary
        font.family: Theme.fontFamily
        font.pixelSize: Theme.sp(Theme.fontSizeBody)
        verticalAlignment: Text.AlignVCenter
        leftPadding: Theme.dp(Theme.spacingMd)
        rightPadding: Theme.dp(Theme.spacingXl)
        elide: Text.ElideRight
    }

    indicator: AppIcon {
        x: control.width - width - Theme.dp(Theme.spacingSm)
        y: (control.height - height) / 2
        icon: "chevron-down"
        size: Theme.dp(14)
        color: Theme.textSecondary
    }

    popup: Popup {
        y: control.height + Theme.dp(4)
        width: control.width
        implicitHeight: listView.contentHeight + Theme.dp(8)
        padding: Theme.dp(4)

        background: Rectangle {
            color: Theme.surface
            radius: Theme.dp(Theme.radiusControl)
            border.width: 1
            border.color: Theme.border
        }

        contentItem: ListView {
            id: listView
            clip: true
            implicitHeight: contentHeight
            model: control.delegateModel
            currentIndex: control.highlightedIndex
        }
    }

    delegate: ItemDelegate {
        width: control.width
        highlighted: control.highlightedIndex === index

        contentItem: Text {
            text: modelData
            color: Theme.textPrimary
            font.family: Theme.fontFamily
            font.pixelSize: Theme.sp(Theme.fontSizeBody)
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
        }

        background: Rectangle {
            color: parent.highlighted ? Theme.surfaceElevated : "transparent"
            radius: Theme.dp(Theme.radiusControl)
        }
    }
}
