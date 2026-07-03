import QtQuick
import Qt5Compat.GraphicalEffects
import StreamBeats

// Rounded cover image with a themed placeholder fallback.
Item {
    id: root

    property string source: ""
    property real radius: Theme.dp(Theme.radiusCover)
    property bool circular: false

    Image {
        id: img
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        smooth: true
        visible: false
        source: root.source && root.source.length > 0 ? root.source : "qrc:/assets/images/placeholder-square.svg"
        onStatusChanged: if (status === Image.Error) source = "qrc:/assets/images/placeholder-square.svg"
    }

    Rectangle {
        id: maskShape
        anchors.fill: parent
        radius: root.circular ? width / 2 : root.radius
        visible: false
    }

    OpacityMask {
        anchors.fill: parent
        source: img
        maskSource: maskShape
    }
}
