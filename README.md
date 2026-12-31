<img src="assets/icon.png" alt="Compass icon" width="80" align="right">

# Just a Compass Card

Show wind direction, solar azimuth, or any Home Assistant bearing on a native [Kiosk Satellite](https://kiosksatellite.com/) dashboard. The card displays the bearing in degrees and as one of 16 compass directions.

Requires Kiosk Satellite 2026.12.45 or later, Android 8.0 (API 26) or later, and a working [Home Assistant](https://www.home-assistant.io/) connection in Kiosk Satellite.

![Two native compass cards: wind direction with an inward arrow and speed, and solar azimuth with an outward arrow](docs/screenshot.jpg)

## Installation

[![Install in Kiosk Satellite](https://kiosksatellite.com/img/badges/plugin-add.svg)](https://kiosksatellite.com/redirect/plugin/?repository=rickkdotnet/ks-just-a-compass-card)

Alternatively, open **Plugin Manager → Add Plugin** and paste `https://github.com/rickkdotnet/ks-just-a-compass-card`. Review and trust the plugin, then enable it. Install it on every kiosk that needs to display the card on a shared dashboard.

The plugin ID is `ks-wind-compass`. The native card type is `plugin:ks-wind-compass/compass`.

## Setup

1. Edit a native dashboard and add **Just a Compass Card**.
2. Select a **Bearing entity**. Use a numeric state in degrees clockwise from north, or enter the exact **Bearing attribute** name if the angle is stored in an attribute.
3. Set **Arrow direction**. Choose **Inward** for a direction something comes from, or **Outward** for a direction something points toward.
4. Optionally select a **Secondary value entity**. The card displays its numeric state and unit below the bearing.
5. Optionally set a **Title**, **Title color**, **Title size (%)**, or **Arrow color**. The title defaults to “Compass” and uses the theme’s text color and size. Title size ranges from 50% to 200% of the default. The arrow uses the theme’s primary color unless you set an override.

6. Turn off **Show entity icon** to hide the bearing entity’s icon in the top-right corner. The icon is on by default. Use **Icon override** to select a different icon, or leave it empty to use the entity’s icon.

7. Adjust **Header padding (px)** to set the top and side spacing around the title and icon. The default (`-1`) uses the same theme-scaled inset as the native Mini graph. Choose `0` to `40` for fixed logical pixels. This does not change the compass drawing’s own padding.

| Example | Bearing entity | Bearing attribute | Arrow direction | Secondary value |
| --- | --- | --- | --- | --- |
| Wind direction | Your wind direction sensor | Leave blank | Inward | Your wind speed sensor |
| Sun azimuth | `sun.sun` | `azimuth` | Outward | Leave blank |
| Device heading | Your numeric heading sensor | Leave blank | Outward | Leave blank |

## Data and behavior

North is 0°, east is 90°, south is 180°, and west is 270°. The card wraps numeric bearings into a full turn. It does not interpret text such as `NW` or convert radians. If the bearing is missing, unavailable, or non-numeric, the card shows a dash instead of an arrow.

Kiosk Satellite reads the selected entities through its existing Home Assistant connection. The plugin needs no separate account, token, helper, or external service. It does not change any Home Assistant state.

## Build and test

Install Python 3, JDK 17 or later, and Android SDK platform 35 with build-tools. Set `JAVA_HOME` and `ANDROID_HOME`, then run:

```sh
sh build.sh
```

The script uses the pinned Kiosk Satellite SDK and writes the plugin ZIP, manifest, and checksum to `dist/`. To test the ZIP on a kiosk, use **Plugin Manager → Developer Tools → Install from ZIP**. The GitHub release workflow requires a stable `v<version>` tag matching the version in `kiosk-satellite-plugin.json`.

## About

I vibe-coded this hobby project for my own setup. I’m sharing it mainly for inspiration and so other people don’t have to reinvent the wheel.

I’ll consider issues and pull requests, but I’m a chaotic hobbyist, not a professional developer. Please don’t count on quick replies, fixes, or regular releases.

## License

Licensed under the [Apache License 2.0](LICENSE). This is an independent plugin, not an official Kiosk Satellite or Home Assistant project.
