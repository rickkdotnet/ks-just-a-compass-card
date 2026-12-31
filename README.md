# Just a Compass Card

[![Install in Kiosk Satellite](https://img.shields.io/badge/Install%20in-Kiosk%20Satellite-blue)](https://kiosksatellite.com/redirect/plugin/?repository=rickkdotnet/ks-just-a-compass-card)

Requires [Kiosk Satellite](https://kiosksatellite.com/) 2026.12.45+, Android 8+ and a connected [Home Assistant](https://www.home-assistant.io/) instance. The card reads entity data through the kiosk and makes no external requests.

A native Kiosk Satellite compass for any Home Assistant bearing in degrees clockwise from north. Select a numeric entity, or enter the exact attribute name of a non-numeric entity. For example, select `sun.sun` and enter `azimuth` to point toward the sun. For wind direction, select a wind-bearing sensor and set the arrow to Inward. A secondary entity can show a value with its own unit, such as wind speed. Missing bearings show a dash without an arrow.

Build with `JAVA_HOME` pointing at JDK 17+ and `ANDROID_HOME` pointing at the Android SDK, then run `sh build.sh`. Install the ZIP through Plugin Manager → Developer Tools. The plugin identifier stays `ks-wind-compass` for in-place upgrades.