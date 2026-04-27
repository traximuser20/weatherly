import Quickshell
import QtQuick 2.15

ShellRoot {
    FloatingWindow {
        id: window
        implicitWidth: view.implicitWidth
        implicitHeight: 800
        title: "Google Weather Liquid"
        color: "transparent"
        
        WeatherView {
            id: view
            anchors.fill: parent
        }

        MouseArea {
            anchors.fill: parent
            z: -1
            property point lastMousePos: Qt.point(0, 0)
            onPressed: lastMousePos = Qt.point(mouseX, mouseY)
            onPositionChanged: {
                if (pressed) {
                    window.x += mouseX - lastMousePos.x
                    window.y += mouseY - lastMousePos.y
                }
            }
        }
    }
}
