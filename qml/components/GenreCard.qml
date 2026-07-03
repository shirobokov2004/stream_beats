import QtQuick
import StreamBeats

// Colored genre card with a rotated album thumbnail in the bottom-right corner.
Rectangle {
    id: root

    property string label: ""
    property color baseColor: Theme.accent
    property string thumbnailUrl: ""
    signal clicked()

    implicitWidth: Theme.dp(160)
    implicitHeight: Theme.dp(100)
    radius: Theme.dp(Theme.radiusCard)
    color: root.baseColor
    clip: true

    Text {
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.margins: Theme.dp(Theme.spacingMd)
        width: parent.width * 0.68
        text: root.label
        color: Theme.genreText
        font.family: Theme.fontFamily
        font.pixelSize: Theme.sp(Theme.fontSizeH2)
        font.weight: Theme.weightBold
        wrapMode: Text.WordWrap
    }

    CoverArt {
        width: Theme.dp(64)
        height: Theme.dp(64)
        radius: Theme.dp(4)
        source: root.thumbnailUrl
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.rightMargin: -Theme.dp(10)
        anchors.bottomMargin: -Theme.dp(10)
        rotation: 25
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
