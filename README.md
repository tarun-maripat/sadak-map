# Sadak (सड़क): Bengaluru & India Maps

A single-page map and navigation app for India that opens on Bengaluru.

## Features

- **Map of all of India.** Uses TomTom's street map when you add a key, and Esri's free street map without one.
- **Search for your start and destination,** with Bengaluru results first. Use your current location, or tap the map to drop pins.
- **Popular Bengaluru places** as one-tap buttons: Kempegowda Airport, Majestic, Koramangala, Whitefield, Electronic City and more.
- **Vehicle modes: Car, Motorcycle, Bus, Truck.** Travel times are adjusted for each vehicle, with warnings for two-wheelers on expressways and for city truck no-entry hours.
- **Real routes from OSRM,** with alternatives, toll and expressway labels, and turn-by-turn steps.
- **Lane guidance** wherever OpenStreetMap has turn-lane data.
- **Traffic signals along the route,** from OpenStreetMap via Overpass, for routes under 80 km.
- **GPS navigation** that finds a new route if you leave it, and a **preview drive** that stops at red lights with a countdown.
- **TomTom live traffic** (optional, free key): traffic colours on roads, incident icons, and a travel time with live traffic for your chosen vehicle.

## Run it

Open `index.html` in Chrome or Edge. Your current location and GPS navigation need the page served from `localhost` or `https`:

```bash
python -m http.server 8000
```

Then open http://localhost:8000.

## TomTom key (optional)

1. Create a free key at [developer.tomtom.com](https://developer.tomtom.com).
2. In the app, open **Live traffic & settings**, paste the key, and click **Save**. The key is stored only in your browser.

Don't commit your key to this repository. If you set `TOMTOM_KEY` in `index.html`, keep that copy private.

## Limitations

- Live red/green signal status isn't published in India, so signal colours during the drive are **simulated**.
- The public router has no truck or bus profile. Truck and bus routes follow car roads with adjusted times, and don't check height or weight limits or follow public bus routes. With a key, the TomTom travel time accounts for the vehicle you chose.
- The free public services (OSRM, Photon, Nominatim, Overpass, Esri) are for light, personal use.
- Map borders follow each provider's own conventions. Before publishing in India, use a map provider whose maps follow Indian rules, such as Mappls or Bhuvan.

Map data © OpenStreetMap contributors.
