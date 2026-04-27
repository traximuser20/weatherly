import QtQuick 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: cardRoot
    property string label: ""
    property string value: ""
    property string icon: ""
    property bool isDay: true
    property int index: 0
    
    Layout.fillWidth: true
    Layout.preferredWidth: 220
    implicitHeight: 90
    radius: 0 
    
    color: isDay ? "#ccffffff" : "#1affffff"
    border.color: isDay ? "#10000000" : "#20ffffff"
    border.width: 1

    // Staggered Slide-in Animation
    opacity: 0
    transform: Translate { id: trans; y: 50 }
    
    Component.onCompleted: entranceAnim.start()

    SequentialAnimation {
        id: entranceAnim
        PauseAnimation { duration: index * 80 }
        ParallelAnimation {
            NumberAnimation { target: cardRoot; property: "opacity"; from: 0; to: 1; duration: 600; easing.type: Easing.OutQuart }
            NumberAnimation { target: trans; property: "y"; from: 50; to: 0; duration: 600; easing.type: Easing.OutQuart }
        }
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15
        
        Text {
            text: icon
            font.pixelSize: 24
            
            // Subtle pulse on the icon
            SequentialAnimation on scale {
                loops: Animation.Infinite
                NumberAnimation { from: 1; to: 1.1; duration: 2000; easing.type: Easing.InOutSine }
                NumberAnimation { from: 1.1; to: 1; duration: 2000; easing.type: Easing.InOutSine }
            }
        }

        ColumnLayout {
            spacing: 2
            Text {
                text: label
                color: isDay ? "#5f6368" : "#9aa0a6"
                font.pixelSize: 9
                font.weight: Font.Black
                font.letterSpacing: 2
            }
            Text {
                text: value
                color: isDay ? "#202124" : "white"
                font.pixelSize: 22
                font.weight: Font.Light
            }
        }
    }

    MouseArea {
        id: hoverArea
        anchors.fill: parent
        hoverEnabled: true
    }

    Behavior on scale { NumberAnimation { duration: 200 } }
    scale: hoverArea.containsMouse ? 1.05 : 1.0
}
