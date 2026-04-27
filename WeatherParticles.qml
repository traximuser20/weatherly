import QtQuick 2.15

Item {
    id: root
    anchors.fill: parent
    property int weatherCode: 0
    property bool isDay: true

    // --- Layer 1: Sharp Material Blocks ---
    Repeater {
        model: 3
        Rectangle {
            id: block
            width: 400; height: 400; radius: 0 // Sharp
            color: root.isDay ? "#81d4fa" : "#311b92"
            opacity: 0.05
            x: Math.random() * root.width - 200
            y: Math.random() * root.height - 200
            rotation: 45 // Diamond look
            
            SequentialAnimation on x {
                loops: Animation.Infinite
                NumberAnimation { from: block.x; to: block.x + 50; duration: 20000; easing.type: Easing.InOutSine }
                NumberAnimation { from: block.x + 50; to: block.x; duration: 20000; easing.type: Easing.InOutSine }
            }
        }
    }

    // --- Layer 2: Weather Effects (Sharp) ---
    Repeater {
        model: (weatherCode >= 51) ? 50 : 0
        Rectangle {
            width: (weatherCode >= 71) ? 6 : 1
            height: (weatherCode >= 71) ? 6 : 20
            radius: 0 // Sharp
            color: "white"
            opacity: 0.3
            x: Math.random() * root.width
            SequentialAnimation on y {
                loops: Animation.Infinite
                NumberAnimation { from: -20; to: root.height + 20; duration: (weatherCode >= 71) ? 6000 : 800 }
            }
        }
    }
}
