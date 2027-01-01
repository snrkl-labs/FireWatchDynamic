# Changelog

Fork of FireWatch Dynamic 1.1.10 (satvikmaurya). Fork versions are `1.1.10-snrkl-vX.YY.ZZ`: upstream version plus fork suffix.
Baseline: satvikmaurya's commit `238343c` (FireWatch Dynamic 1.1.10), the parent of the first BigFireWatch Dynamic commit.

## Unreleased

## 1.1.10-snrkl-v0.11.00-round2-test1 — 2027-01-01 (test build, branch `round2-test`)
- **Pebble Round 2 (gabbro) test build:** both faces now also build for the round 260×260 screen (same watchfaces, same UUIDs). **Placeholder art:** the Pebble Time 2 scenes scaled to fit the circle, the edge strips mirrored; some edges (e.g. part of the sun or moon) are cut by the round screen until round art is drawn. Round layout: complications in one row across the widest part of the circle, then the time and the date, centred. The Pebble Time 2 build is unchanged.

## 1.1.10-snrkl-v0.10.00 — 2026-12-20
- **Backlight fix (both faces):** a short press of Up, Select or Down no longer switches the backlight off as the face hands over to the launcher, timeline or quick launch (seen on FW 4.48.3). The face only gives back the backlight it took for the Carousel; before, it switched the light off every time it closed.

## 1.1.10-snrkl-v0.07.00 — 2026-12-14
Two watchfaces from one codebase (build each with `tooling/build_face.sh fire|beach`): **BigFireWatch Dynamic** (the fire-lookout tower, same UUID as before) and the new **BigBeachWatch Dynamic** (a tropical bay, its own UUID). Includes everything in v0.06.00, which was never released as a final.
- **BigBeachWatch Dynamic:** 24 new pixel-art beach scenes (dawn, day, dusk, night × clear, partly cloudy, cloudy, rain, storm, snow), Bayer-dithered like FireWatch. Palm trees stand on the point while the phone is connected (in place of the tower smoke), and the light at the top left shows the battery: green, red when low, blinking blue while charging.
- **Taller time:** 47 px tall digits instead of 27–31, same width, in every type style. Classic, Digital and Digital Large extend only the straight strokes, so the bars keep their thickness; Rounded Large and Rounded are stretched as a whole. The date moved 14 px down.
- **Show temperature, Show steps, Show heart rate, Show battery** settings (all on by default). With fewer shown, the rest get bigger: three in Gothic 18 Bold, two or one in Gothic 28 Bold with the icon above (double size for one).
- **Temperature shows** setting: Feels like (default) or Actual, from the Pebble app's built-in weather. Settings saved before this version keep Actual.
- **Carousel** setting (off by default): shows every time of day and weather of the face in turn, 3 s each, with the backlight on; a wrist flick skips to the next scene. **Include status tests** (off by default) adds, for each scene, the smoke or palms with a green, red and blinking blue light, then off, 7 s each.
- Appstore hero GIFs for both faces in `store/`.

## 1.1.10-snrkl-v0.05.00 — 2026-11-24
- **Tower light blinks blue while charging:** 1 s on, 1 s off. The extra redraws only happen on the charger. With "Light shows battery" off the light stays solid red, as before.
- **Renamed BigFireWatch Dynamic** (was FireWatch snrkl): the name on the watch, in the Core app, on the settings page and in the appstore. Same UUID, so it replaces the installed face and keeps its settings.
- **Developer shown as snrkl-labs** (package.json `author`), in the Core app and the appstore, instead of upstream's "FirstPebble". Upstream is credited in the README and listing.

## 1.1.10-snrkl-v0.04.00 — 2026-11-24
Settings are back, as a page bundled inside the watchface (no Clay, no web hosting): type style and the new tower indicators. Includes everything in v0.03.00, which was never released as a final.
- **Type style** setting: Classic (upstream's fonts), Digital, Digital Large (default), Rounded Large, Rounded. Larger time and date, centred in the same boxes.
- **Tower smoke** shows while the phone is connected by Bluetooth. Setting "Smoke shows Bluetooth" (on by default); off, the smoke is always shown.
- **Tower light** shows battery: blue while charging, green at or above the low level, red below. Settings "Light shows battery" (on by default; off, the light is always red) and "Low battery level" (10–90%, default 40%).
- Scenes re-exported without the smoke and light, which are now separate overlays.
- Settings are stored on the phone and the watch, and the phone re-sends them when the face starts (e.g. after a reinstall).

## 1.1.10-snrkl-v0.03.00 — 2026-11-21
New night and day art by snrkl-labs, the first of the redrawn scene set. Includes everything in v0.02.00, which was never released as a final.
- Six new night scenes and six new day scenes (clear, partly, cloud, rain, storm, snow), Bayer-dithered to the Pebble 64-colour palette.
- Dawn now has its own scene for every condition (clear, partly, cloud, rain, storm, snow), all new art. Before, dawn reused its clear scene for partly cloudy and cloudy, and the dusk snow scene.
- Dusk now has its own scene for every condition too, all new art. Before, it shared dawn's clear and rain scenes. With this, all 24 scenes (4 times of day × 6 conditions) are snrkl-labs art.
- New night partly scene: partly cloudy at night no longer shows the clear scene.
- Night storm now uses its own art instead of the rain scene. The built-in weather has no storm condition, so storm scenes are still never selected.
- Day partly is now 200 px wide (upstream's was 201).
- Resource pack 45 KB → 150 KB, pbw 74 KB → 181 KB: dithered scenes compress less than the original flat fills, and there are seven more scenes.

## 1.1.10-snrkl-v0.02.00 — 2026-11-15
Phase 1: settings and weather come from the Pebble app instead of the face's own settings page. No art or layout changes.
- Weather from the Pebble app's built-in weather (your first weather location, provider chosen in the Pebble app). Removes upstream's four weather providers, both API keys and the custom location setting.
- °C/°F follows the Pebble app's units preference; 12/24h follows the watch's own time format.
- Removed the Clay settings page and `@rebble/clay`; the face no longer has a settings page. pbw 739 KB → 74 KB.
- Permissions: Location only (Internet and its five domains removed).
- Weather conditions map: heavy rain → rain scene, rain and snow → snow scene, unknown → keeps the last scene. The day-storm scene is no longer reachable (no thunder condition in the built-in weather).
- °C display now rounds instead of truncating.

## 1.1.10-snrkl-v0.01.00 — 2026-11-15
Phase 0: upstream 1.1.10 built on SDK 4.44 with the minimum changes. No feature or art changes; Clay settings unchanged.
- New UUID `c43624ab-91bb-46ec-a627-1f8e1db8bf6f`, so it installs alongside the store original.
- Shown on the watch as "FireWatch snrkl".
- Declares `usesPermissions` (manifest v2): Location, and Internet for the Open-Meteo, Open-Meteo geocoding, OpenWeatherMap, WeatherAPI.com and Weather.gov domains.
- package.json `version` is `0.01.00`: pebble-tool rejects `1.1.10-snrkl-v0.01.00` (max three numeric fields).
- Debug-only scene forcing for design renders (compiled out of release builds).
