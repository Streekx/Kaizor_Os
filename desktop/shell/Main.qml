import QtQuick
import QtQuick.Controls
import QtQuick.Window

ApplicationWindow {
    visible: true
    width: 1920
    height: 1080
    title: "Kaizor OS"

    Rectangle {
        anchors.fill: parent
        color: "#101820"

        Text {
            text: "Kaizor OS"
            anchors.centerIn: parent
            color: "white"
            font.pixelSize: 48
        }

        Rectangle {
            id: taskbar
            width: parent.width
            height: 70
            color: "#1b1f2a"
            anchors.bottom: parent.bottom

            Row {
                anchors.centerIn: parent
                spacing: 25

                Repeater {
                    model: ["Launcher", "Browser", "Files", "Store", "Settings"]

                    delegate: Rectangle {
                        width: 120
                        height: 42
                        radius: 14
                        color: "#2d3445"

                        Text {
                            anchors.centerIn: parent
                            text: modelData
                            color: "white"
                        }
                    }
                }
            }
        }
    }
}
