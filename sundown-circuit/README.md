# Sundown Circuit

A pseudo-3D arcade racer set on a desert loop at sunset. Race 3 laps against 7 rivals in your browser or on Android.

## Features

- **Six cars with real differences.** Top speeds run from 197 to 300 km/h, and each car has its own acceleration curve, grip and nitro tank. Rivals drive the same cars, so a Comet pulls away on the straight and a Bolt wins the launch.
- **3D models** built with three.js: a rotating garage preview you can drag, and race sprites rendered from the same models.
- **Live track map** with every racer's position.
- **Six-speed gearbox and rev gauge**, plus launch control: rev into the green zone during the countdown for a perfect start.
- Nitro, three difficulty levels, best times saved per difficulty, and keyboard or touch controls.

## Play in a browser

Open `index.html`. It needs an internet connection the first time to load fonts and three.js from a CDN. Without three.js it falls back to flat 2D cars.

| Key | Action |
|---|---|
| ← → or A / D | Steer |
| ↑ ↓ or W / S | Throttle and brake |
| Space | Nitro |
| P or Esc | Pause |
| M | Mute |

On touch screens the throttle is automatic. Use the on-screen buttons to steer, brake and fire nitro (hold NOS during the countdown to rev).

## Build the Android app

`android/` holds a WebView app that runs the game full screen in landscape. It bundles its own copy of three.js, so the game works offline.

1. After changing `index.html`, run `android/sync-game.sh` to copy it into the app.
2. Open `android/` in Android Studio, accepting the Android SDK license when asked, and choose **Build › Build APK(s)**.
   From a terminal with the Android SDK installed, `gradle assembleDebug` (Gradle 8.9 or newer) does the same.

The debug APK appears in `android/app/build/outputs/apk/debug/`.
