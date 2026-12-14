# BigFireWatch Dynamic and BigBeachWatch Dynamic

Two pixel-art watchfaces for the **Pebble Time 2** that follow your day: dawn, day, dusk and night, each with its own clear, partly cloudy, cloudy, rain and snow scene. Same features, two places:

- **BigFireWatch Dynamic:** a fire-lookout tower in the mountains.
- **BigBeachWatch Dynamic:** a tropical bay.

<p>
<img src="store/emery_hero_BigFireWatch-Dynamic.gif" width="200" alt="BigFireWatch Dynamic: eight scenes, changing every 3 seconds">
<img src="store/emery_hero_BigBeachWatch-Dynamic.gif" width="200" alt="BigBeachWatch Dynamic: eight scenes, changing every 3 seconds">
</p>

Both are forks of [FireWatch Dynamic](https://github.com/satvikmaurya/FireWatchDynamic) by satvikmaurya, with all-new scene art and status indicators.

## Features

- **The scene shows your watch's status.** BigFireWatch: smoke rises from the tower while your phone is connected. BigBeachWatch: palm trees stand on the point while it's connected. In both, the light is green when the battery is fine, red when it's low, and blinks blue while charging.
- **Weather with no API keys.** It uses the Pebble app's built-in weather: your first weather location and the provider you chose. °C/°F follows the Pebble app's units, and 12/24-hour follows the watch.
- **Settings page** (Pebble app → the face → Settings):
  - Type style for the big, tall time: Classic, Digital, Digital Large (default), Rounded Large or Rounded
  - Show temperature, Show steps, Show heart rate, Show battery (all on by default): the ones you keep get bigger
  - Temperature shows: Feels like (default) or Actual
  - Smoke shows Bluetooth / Palms show Bluetooth (on/off; off: always shown)
  - Light shows battery (on/off; off: the light stays red), with a low-battery level from 10% to 90%
  - Carousel: shows every time of day and weather in turn, 3 s each; Include status tests adds the smoke or palms and each light colour
- The date, plus up to four complications: temperature, steps, heart rate and battery.

## Install

Download from the [latest release](../../releases/latest) and open the file with the Pebble app on your phone:

- `PebbleSnrklFirewatch.pbw`: BigFireWatch Dynamic
- `PebbleSnrklBeachwatch.pbw`: BigBeachWatch Dynamic

You can install both. If asked, allow Location. Weather needs a weather location set in the Pebble app.

Both are also on the Pebble appstore: [BigFireWatch Dynamic](https://apps.repebble.com/bigfirewatch-dynamic_bebba97cf158462aa7db80f5) and [BigBeachWatch Dynamic](https://apps.repebble.com/8648c48d3ba747b1a3441048).

Pebble Time 2 only for now. If you'd like it on another Pebble model, open an issue: I will build it if you agree to test it!

## Building

With the Pebble SDK (4.x) and `pebble-tool`, build one face at a time:

```
tooling/build_face.sh fire  BigFireWatch.pbw
tooling/build_face.sh beach BigBeachWatch.pbw
pebble install --emulator emery BigBeachWatch.pbw
```

## Credits and licence

- Original watchface and code: satvikmaurya, [FireWatch Dynamic](https://github.com/satvikmaurya/FireWatchDynamic). Published here with the author's permission.
- Scene art (both faces), status overlays and changes: snrkl-labs.

All rights reserved: see [LICENSE](LICENSE). Changes are listed in [CHANGELOG.md](CHANGELOG.md).
