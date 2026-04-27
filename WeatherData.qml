import QtQuick 2.15

Item {
    property string city: "Locating..."
    property string temperature: "--"
    property string highTemp: "--"
    property string lowTemp: "--"
    property string feelsLike: "--"
    property string humidity: "--"
    property string windSpeed: "--"
    property string visibility: "--"
    property string uvIndex: "--"
    property string description: "Clear Skies"
    property string emoji: "✨"
    property bool isDay: true
    property int weatherCode: 0
    property bool loading: true
    property string error: ""

    function fetch() {
        loading = true;
        error = "";
        getLocation();
    }

    function getLocation() {
        var xhr = new XMLHttpRequest();
        xhr.onreadystatechange = function() {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                if (xhr.status === 200) {
                    var response = JSON.parse(xhr.responseText);
                    city = response.city;
                    getWeather(response.lat, response.lon);
                } else {
                    error = "Connection Error";
                    loading = false;
                }
            }
        };
        xhr.open("GET", "http://ip-api.com/json/");
        xhr.send();
    }

    function getWeather(lat, lon) {
        var xhr = new XMLHttpRequest();
        xhr.onreadystatechange = function() {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                if (xhr.status === 200) {
                    var response = JSON.parse(xhr.responseText);
                    var current = response.current;
                    var daily = response.daily;
                    
                    temperature = Math.round(current.temperature_2m) + "°";
                    highTemp = Math.round(daily.temperature_2m_max[0]) + "°";
                    lowTemp = Math.round(daily.temperature_2m_min[0]) + "°";
                    feelsLike = Math.round(current.apparent_temperature) + "°";
                    humidity = current.relative_humidity_2m + "%";
                    windSpeed = Math.round(current.wind_speed_10m) + " km/h";
                    visibility = (current.visibility / 1000).toFixed(1) + " km";
                    uvIndex = current.uv_index.toFixed(1);
                    isDay = current.is_day === 1;
                    weatherCode = current.weather_code;

                    var info = interpretWeatherCode(weatherCode, isDay);
                    description = info.desc;
                    emoji = info.emoji;
                    
                    loading = false;
                } else {
                    error = "Weather Unavailable";
                    loading = false;
                }
            }
        };
        
        var url = "https://api.open-meteo.com/v1/forecast?latitude=" + lat + "&longitude=" + lon + 
                  "&current=temperature_2m,relative_humidity_2m,apparent_temperature,is_day,weather_code,wind_speed_10m,visibility,uv_index" +
                  "&daily=temperature_2m_max,temperature_2m_min&timezone=auto";
        xhr.open("GET", url);
        xhr.send();
    }

    function interpretWeatherCode(code, day) {
        switch (code) {
            case 0: return { desc: "Clear Sky", emoji: day ? "☀️" : "🌙" };
            case 1: 
            case 2: return { desc: "Partly Cloudy", emoji: day ? "⛅" : "☁️" };
            case 3: return { desc: "Overcast", emoji: "☁️" };
            case 45:
            case 48: return { desc: "Foggy", emoji: "🌫️" };
            case 51:
            case 53:
            case 55: return { desc: "Drizzle", emoji: "🌦️" };
            case 61:
            case 63:
            case 65: return { desc: "Rainy", emoji: "🌧️" };
            case 71:
            case 73:
            case 75: return { desc: "Snowy", emoji: "❄️" };
            case 80:
            case 81:
            case 82: return { desc: "Showers", emoji: "🌦️" };
            case 95: return { desc: "Stormy", emoji: "⛈️" };
            default: return { desc: "Unknown", emoji: "❓" };
        }
    }

    Component.onCompleted: fetch()
}
