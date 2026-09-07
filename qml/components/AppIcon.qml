import QtQuick
import StreamBeats

// Renders a bundled SVG icon (:/assets/icons/<icon>.svg) tinted with a Theme
// color. The SVG source uses "currentColor" as a fill/stroke placeholder;
// this component substitutes it at load time and feeds the result to Image
// as a data URI, avoiding any extra Qt module dependency for colorization.
Item {
    id: root

    property string icon: "home"
    property color color: Theme.textPrimary
    property real size: 20

    implicitWidth: size
    implicitHeight: size

    property string _svgText: ""

    onIconChanged: _load()
    Component.onCompleted: _load()

    function _load() {
        var xhr = new XMLHttpRequest()
        xhr.onreadystatechange = function () {
            if (xhr.readyState === XMLHttpRequest.DONE)
                root._svgText = xhr.responseText
        }
        xhr.open("GET", "qrc:/assets/icons/" + root.icon + ".svg")
        xhr.send()
    }

    Image {
        anchors.fill: parent
        fillMode: Image.PreserveAspectFit
        smooth: true
        sourceSize: Qt.size(Math.ceil(root.size * 2), Math.ceil(root.size * 2))
        source: root._svgText
            ? "data:image/svg+xml;utf8," + encodeURIComponent(root._svgText.replace(/currentColor/g, root.color.toString()))
            : ""
    }
}
