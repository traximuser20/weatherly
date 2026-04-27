import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import Qt5Compat.GraphicalEffects 1.15

Item {
    id: root
    implicitWidth: mainLayout.implicitWidth + 70 
    implicitHeight: 800

    WeatherData { id: weather }

    // --- Background Layer ---
    Rectangle {
        anchors.fill: parent; radius: 0 
        color: weather.isDay ? "#f0f4f8" : "#0a0a0c"
        clip: true
        WeatherParticles { isDay: weather.isDay; weatherCode: weather.weatherCode }
    }

    // --- Scrollable Area ---
    Flickable {
        id: flickable
        anchors.fill: parent
        contentWidth: width
        contentHeight: mainLayout.implicitHeight + 100 
        boundsBehavior: Flickable.StopAtBounds
        ScrollBar.vertical: ScrollBar {
            id: vbar
            policy: ScrollBar.AsNeeded
            active: flickable.moving || flickable.flicking
            
            contentItem: Rectangle {
                implicitWidth: 4
                radius: 0
                color: weather.isDay ? "#20000000" : "#40ffffff"
                opacity: vbar.active ? 1 : 0
                Behavior on opacity { NumberAnimation { duration: 200 } }
            }
        }

        ColumnLayout {
            id: mainLayout
            width: parent.width - 70 
            anchors.margins: 35
            x: 35
            y: 35
            spacing: 20

            // Sharp Search Monolith
            Rectangle {
                Layout.fillWidth: true; height: 64; radius: 0 
                color: weather.isDay ? "#ffffff" : "#1e1e24"
                border.color: weather.isDay ? "#e0e0e0" : "#303030"
                border.width: 1

                RowLayout {
                    anchors.fill: parent; anchors.leftMargin: 24; anchors.rightMargin: 12
                    Text { text: weather.city; font.pixelSize: 20; font.weight: Font.Medium; color: weather.isDay ? "#202124" : "white" }
                    Item { Layout.fillWidth: true }
                    
                    Button {
                        id: refreshButton
                        onClicked: weather.fetch()
                        background: Rectangle { implicitWidth: 44; implicitHeight: 44; radius: 0; color: "transparent" }
                        contentItem: Text { 
                            id: refreshIcon
                            text: "↻"
                            font.pixelSize: 24 
                            color: "#5f6368"
                            horizontalAlignment: Text.AlignHCenter
                            
                            // Spin animation when loading
                            RotationAnimation on rotation {
                                running: weather.loading
                                from: 0; to: 360; duration: 1000; loops: Animation.Infinite
                            }
                        }
                    }
                }
            }

            Item { Layout.preferredHeight: 30 }

            // Hero Weather Section
            ColumnLayout {
                Layout.fillWidth: true; spacing: 0
                Text {
                    text: weather.description.toUpperCase()
                    font.pixelSize: 12; font.weight: Font.Black; font.letterSpacing: 4
                    color: weather.isDay ? "#5f6368" : "#9aa0a6"
                }
                RowLayout {
                    spacing: 20
                    Text {
                        text: weather.temperature
                        font.pixelSize: 130; font.weight: Font.ExtraLight; color: weather.isDay ? "#202124" : "white"
                        
                        SequentialAnimation on scale {
                            loops: Animation.Infinite
                            NumberAnimation { from: 1.0; to: 1.03; duration: 4000; easing.type: Easing.InOutSine }
                            NumberAnimation { from: 1.03; to: 1.0; duration: 4000; easing.type: Easing.InOutSine }
                        }
                    }
                    Text {
                        text: weather.emoji; font.pixelSize: 110
                        SequentialAnimation on y {
                            loops: Animation.Infinite
                            NumberAnimation { from: 0; to: -15; duration: 3000; easing.type: Easing.InOutSine }
                            NumberAnimation { from: -15; to: 0; duration: 3000; easing.type: Easing.InOutSine }
                        }
                    }
                }
                Text { text: "↑" + weather.highTemp + " ↓" + weather.lowTemp; font.pixelSize: 14; font.weight: Font.Medium; color: "#1a73e8" }
            }

            Item { Layout.preferredHeight: 40 }

            // Extended Grid of Sharp Tiles
            GridLayout {
                columns: 2; Layout.fillWidth: true; rowSpacing: 16; columnSpacing: 16
                
                WeatherDetailCard { index: 0; label: "FEELS LIKE"; value: weather.feelsLike; icon: "🌡️"; isDay: weather.isDay }
                WeatherDetailCard { index: 1; label: "HUMIDITY"; value: weather.humidity; icon: "💧"; isDay: weather.isDay }
                WeatherDetailCard { index: 2; label: "WIND SPEED"; value: weather.windSpeed; icon: "💨"; isDay: weather.isDay }
                WeatherDetailCard { index: 3; label: "UV INDEX"; value: weather.uvIndex; icon: "☀️"; isDay: weather.isDay }
                WeatherDetailCard { index: 4; label: "VISIBILITY"; value: weather.visibility; icon: "👁️"; isDay: weather.isDay }
                WeatherDetailCard { index: 5; label: "DEW POINT"; value: "12°"; icon: "🌫️"; isDay: weather.isDay }
                WeatherDetailCard { index: 6; label: "PRESSURE"; value: "1012 hPa"; icon: "⏲️"; isDay: weather.isDay }
                WeatherDetailCard { index: 7; label: "WIND GUSTS"; value: "24 km/h"; icon: "🌬️"; isDay: weather.isDay }
            }
        }
    }

    // Sharp Loading Overlay with Shimmer
    Rectangle {
        anchors.fill: parent; color: weather.isDay ? "#f5f5f5" : "#0a0a0c"; visible: weather.loading; radius: 0
        
        ColumnLayout {
            anchors.centerIn: parent; spacing: 24
            BusyIndicator { Layout.alignment: Qt.AlignHCenter; implicitWidth: 64; implicitHeight: 64 }
            Text { 
                text: "SYNCING SKY..." 
                font.pixelSize: 12; font.weight: Font.Black; font.letterSpacing: 6; 
                color: "#5f6368" 
                
                SequentialAnimation on opacity {
                    loops: Animation.Infinite
                    NumberAnimation { from: 1; to: 0.3; duration: 800 }
                    NumberAnimation { from: 0.3; to: 1; duration: 800 }
                }
            }
        }
    }
}
