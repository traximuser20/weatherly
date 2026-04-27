# 🌦️ Weatherly

<p align="center">
  <img src="https://img.shields.io/badge/Quickshell-Required-blue?style=for-the-badge&logo=linux" alt="Quickshell">
  <img src="https://img.shields.io/badge/Qt-5.15+-41CD52?style=for-the-badge&logo=qt" alt="Qt">
  <img src="https://img.shields.io/badge/Platform-Linux-lightgrey?style=for-the-badge&logo=linux" alt="Platform">
</p>

**Weatherly** is a stunning, minimalist desktop weather widget built for [Quickshell](https://github.com/outfoxxed/quickshell). Inspired by the "Google Weather Liquid" aesthetic, it brings a clean, modern, and highly functional weather experience directly to your Linux desktop.

<p align="center">
  <img src="./assets/preview.png" alt="Weatherly Preview" width="400">
</p>

## ✨ Features

- 🌓 **Dynamic Day/Night Modes**: Automatically switches themes based on the sun's position.
- 🌧️ **Atmospheric Particles**: Minimalist, sharp-edged particle systems for rain, snow, and clear skies.
- 📍 **Auto-Location**: Uses IP-based geolocation to find your weather instantly—no setup required.
- 🧪 **Staggered Animations**: Cards enter the screen with a beautiful, synchronized slide-in effect.
- 🖱️ **Interactive Detail Cards**: Hover-responsive cards with pulsing icons and high-precision metrics.
- 💎 **Liquid UI**: A sharp, high-contrast interface with smooth QML animations and a monolith-inspired search bar.
- 🚀 **Lightweight**: Built with QML and Quickshell for minimal resource usage.

## 🚀 Getting Started

### Prerequisites

You must have **Quickshell** installed on your system.
- [Install Quickshell](https://quickshell.outfoxxed.me/getting-started/installation.html)
- Ensure you have `qt5-graphicaleffects` and `qt5-compat` (if using Qt6) installed.

### Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/traximuser20/weatherly.git
   cd weatherly
   ```

2. Run it with Quickshell:
   ```bash
   quickshell -f shell.qml
   ```

## 🎮 Usage

- **Move**: Click and drag anywhere on the widget to reposition it.
- **Refresh**: Click the ↻ icon in the top right to sync with the latest sky data.
- **Scroll**: Scroll within the widget to see more detailed weather cards.

## 🛠️ Architecture

- **`shell.qml`**: Entry point and window management.
- **`WeatherData.qml`**: Data fetching logic via Open-Meteo API.
- **`WeatherView.qml`**: Main layout and visual components.
- **`WeatherParticles.qml`**: Custom particle system for atmospheric effects.
- **`WeatherDetailCard.qml`**: Reusable components for weather metrics.

## 🌐 Data Sources

- **Location**: [ip-api.com](http://ip-api.com/)
- **Weather**: [Open-Meteo](https://open-meteo.com/)

---

<p align="center">
  Made with Qt and QML
</p>
