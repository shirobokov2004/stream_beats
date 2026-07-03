import QtQuick
import QtQuick.Layouts
import StreamBeats

// Mobile bottom navigation: Home / Search / Library.
Rectangle {
    id: root
    color: Theme.backgroundSidebar
    implicitHeight: Theme.dp(Theme.mobileNavHeight)

    property string currentPage: "home"
    signal pageRequested(string page)

    readonly property var _tabs: [
        { page: "home", icon: "home", label: "Home" },
        { page: "search", icon: "search", label: "Search" },
        { page: "library", icon: "library", label: "Library" }
    ]

    Rectangle {
        anchors.top: parent.top
        width: parent.width
        height: 1
        color: Theme.border
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        Repeater {
            model: root._tabs

            delegate: Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                ColumnLayout {
                    anchors.centerIn: parent
                    spacing: Theme.dp(2)

                    AppIcon {
                        Layout.alignment: Qt.AlignHCenter
                        icon: modelData.icon
                        size: Theme.dp(22)
                        color: root.currentPage === modelData.page ? Theme.accent : Theme.textSecondary
                    }

                    Text {
                        Layout.alignment: Qt.AlignHCenter
                        text: modelData.label
                        color: root.currentPage === modelData.page ? Theme.accent : Theme.textSecondary
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.sp(10)
                        font.weight: Theme.weightMedium
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.pageRequested(modelData.page)
                }
            }
        }
    }
}
