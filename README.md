# Touchdown

A precision lunar lander game for [AsteroidOS](https://asteroidos.org). Tilt your watch to thrust, hold steady to descend, and land on the pad — or at least try not to become a crater.

![shot-touchdown4](https://github.com/user-attachments/assets/52617dbf-ef6e-4754-9a88-f69f878d87f0)

[![Touchdown on YouTube](https://img.youtube.com/vi/nh-b8EAU-0Y/0.jpg)](https://www.youtube.com/watch?v=nh-b8EAU-0Y)

---

## SailfishOS

Reviewing the code? Start with [review-and-architecture-hints.md](review-and-architecture-hints.md).
The SailfishOS versions are in [CHANGELOG.md](CHANGELOG.md).

This branch is the SailfishOS version of the game. It is plain QML, so
one noarch package runs on Sailfish OS 3.4 and later. It was played on a
Jolla C2. The game is the
1.0 watch version; this section lists what is different.

### On a tall phone screen

On the watch the world was sized in screen pixels, while gravity, thrust,
landing speed and the ship are fixed numbers. On a larger screen that
gives a taller world against the same forces: on the 720 px wide C2 a
free fall to the floor took 10.5 s instead of 8.5 s and hit harder. The
world is now sized from a fixed reference of 480 px (`viewport.refSize`),
so the flight is the same on every screen and the camera zoom maps it to
the display. 480 is an assumption for the watch size the game was tuned
on.

The camera keeps the ship at a fixed fraction from the top and the floor
near the bottom, and zooms to fit the distance in between. Using the
whole tall screen would zoom in a lot and narrow the view; keeping the
watch zoom leaves the top third empty. `tallZoomBlend` (0.5) sits in
between: the ship starts at about 40 % of the screen height and is drawn
larger than on the watch. The landing close-up keeps its watch relation
to that zoom. The HUD uses the whole screen; the readouts at the top sit
below the camera notch.

### Only on SailfishOS

- **Title and game over art** (1.2): the title screen shows cover art,
  with the title centred in its sky and the level selector and ENTER
  ORBIT at the bottom; the art fades into the game during the countdown.
  The game over screen shows it dimmed to half. The art is AI-generated
  (see `qml/game/img/README`). Buttons and the level selector have the
  SailfishOS leaf shape (top-left and bottom-right corners rounded,
  `LeafPlate.qml`); the action buttons use the title font.

- **Live cover**: swipe the app away and the flight keeps running in the
  home screen tile. The game has no pause, so the tile has no button.

### Install

Download the RPM from the releases page and install it:

    devel-su pkcon install-local harbour-asteroid-touchdown-1.2.0-1.noarch.rpm

The app runs in the SailfishOS sandbox with the Camera permission, which
on SailfishOS includes the motion sensors; the camera is never used. The
first start from the app grid asks once to allow it. Without it the tilt
control does not work. The package passes Jolla's store validator.
Progress and records are stored in dconf under
`/apps/harbour-asteroid-touchdown`.

### Build

With the Sailfish Platform SDK and a 5.1.0.11 aarch64 target:

    mb2 -t SailfishOS-5.1.0.11-aarch64 build

SailfishOS is on Qt 5.6. The port draws the rocks, the pad and the UFO
on Canvas items instead of `QtQuick.Shapes`, uses an inline GLSL shader
and small stand-ins for the AsteroidOS components. Barlow, Xolonium and
Teko ship with the app.

### Disclosure for the port

The port was written by an LLM overnight. The model chose the 480 px
reference and the camera approach. The author flew an earlier build on
his Jolla C2 and found the top of the screen unused, which led to the
camera blend; the current build is checked through window grabs only.
He has not read the port's code.

```
Disclosure: LLMGD-3 · origin O0 (LLM-ported; the author flew an earlier build on one Jolla C2 and steered the camera; current build checked through window grabs; code not read; self-graded)
LLMGD: v0.2; assurance=A3; flags=U,T; origin={O0:.75,O1:.25}; origin_headline=O0; scope=port(code+assets+packaging+docs); graded-by=claude-opus-5-5; retrieval=author-side
```

## Gameplay

Your ship spawns above a procedurally generated rocky surface. Tilt the watch toward you to fire the main engine and arrest your descent. Tilt away to fire the retro thrusters. Lean left or right to drift laterally.

The goal is to touch down with a low enough vertical speed and a shallow enough angle. Landing on the yellow target pad advances you to the next level. Landing anywhere else on the surface is a valid (if humbling) touchdown that saves your time but does not unlock the next level.

Crash into a rock or hit the surface too fast or too tilted and the mission ends.

![shot-touchdown3](https://github.com/user-attachments/assets/306cae85-cce0-453f-b002-b7f517cc5006)

From level 10 onward a UFO appears. It tracks your altitude with sinusoidal enthusiasm and will nudge your ship off course if it makes contact. It does not stop coming.

---

## Controls

Touchdown uses only the accelerometer — there are no buttons.

**Calibration:** when you press ENTER ORBIT the game counts down three seconds. Hold the watch at the angle you intend to play at. That pose becomes your neutral position. Tilting away from neutral in any direction produces thrust or lateral movement. If you calibrate at an extreme angle (wrist fully raised, face toward you) the available thrust range will be compressed — calibrate at a comfortable, natural playing angle.

![shot-touchdown7](https://github.com/user-attachments/assets/dbf77609-53d1-4de2-91d3-8089791a93a6)

**Main engine:** tilt the watch face toward you (raise the bottom edge). The further you tilt the more thrust. Fuel cuts when propellant is exhausted.

**Retro thrusters:** tilt the watch face away from you (lower the bottom edge). Useful for braking on final approach and reducing g-load.

![shot-touchdown8](https://github.com/user-attachments/assets/255c47d2-a527-45e7-8029-6eb31f3ba8cd)

**Lateral movement:** lean the watch left or right. The ship drifts in the direction it points. The tilt bar at the top of the HUD shows how far you are from a safe landing angle.

---

## HUD

![shot-touchdown2](https://github.com/user-attachments/assets/f1b19ab6-0946-4e30-a09d-b236e8fbd280)

All indicators are visible during flight and fade in during the calibration countdown so you can orient yourself before the game starts.

**Top centre — g-force readout:** current vertical acceleration in multiples of in-game gravity. Spikes during hard braking manoeuvres.

**Top centre — tilt bar:** horizontal bar split at centre. Each half fills outward as the ship angles away from vertical. Colour runs gold → orange → red as the angle approaches the crash threshold.

**Left edge — AGL bar:** Above Ground Level. Fills from the bottom, shrinks as you descend. The cyan bar draining to nothing is your final warning.

**Right edge — PROP bar:** propellant remaining. Fills from the bottom in amber, shifts to orange and then red as reserves run low. Tick marks at 10% intervals dim as the level drops below them.

**Left side — speed danger bar:** vertical bar that fills upward as your descent speed increases. Green when survivable, orange when marginal, red when a contact would be fatal.

**Right side — thrust bar:** bidirectional. The pivot point reflects the force ratio between the main engine and retro thrusters. Amber fills rightward from the pivot for main thrust, blue fills leftward for retro. Wider bar means more thrust.

**Bottom centre — level indicator:** current level number. The combo stash score floats above it when a chain is active.

---

## Scoring and progression

Each level completed records a best time. Lower is better.

Landing on the target pad unlocks the next level. Landing off-pad saves a best time but does not advance progression.

![shot-touchdown6](https://github.com/user-attachments/assets/6f021177-4c98-46c3-a176-0283b9ab84ca)

**Combo system:** landing successfully on successive levels without crashing builds a combo stash. The stash accumulates your run scores — each run scores 0 to 1000 points based on time (faster is better, ceiling one minute) and propellant remaining. The stash persists after closing the app. To continue a chain, you must play the next level in sequence — the start screen and game over screen both highlight the continuation level in gold and show a COMBO STREAK button when your stash is active.

![shot-touchdown5](https://github.com/user-attachments/assets/6254a51c-4dc9-4c2e-a3d6-defcf5f4d119)

Crashing while a combo is active saves the stash to your all-time combo high score if it is a new record. The combo high score appears at the top of the game over scores list.

---

## Levels

The world gets harder as levels increase. The target pad moves progressively further from your starting position and shrinks with each level. Rock count and roughness increase. From level 10, a UFO patrols the surface at your altitude and becomes faster with each successive level.

---

## Watch (AsteroidOS)

The sections below describe the watch app on the `main` branch. On this
SailfishOS branch the game is `qml/game/main.qml` (the same three tuning
blocks at its top), the package is the noarch RPM above, and progress is
kept in dconf under `/apps/harbour-asteroid-touchdown`.

### IPK Sideload

Check the releases tab for the latest release including installable binary .ipk

---

### Building

Touchdown is built with the [AsteroidOS SDK](https://asteroidos.org/wiki/building-asteroidos/) using the standard CMake Qt5 workflow.

```bash
source /usr/local/oecore-x86_64/environment-setup-armv7vehf-neon-oe-linux-gnueabi
cmake -B build
cmake --build build
```

To build and deploy via Yocto:

```bash
bitbake asteroid-touchdown
scp tmp/deploy/ipk/armv7vehf-neon/asteroid-touchdown_+git-r1_armv7vehf-neon.ipk root@192.168.2.15:/home/root
ssh root@192.168.2.15 "opkg install --force-reinstall /home/root/asteroid-touchdown_+git-r1_armv7vehf-neon.ipk && systemctl restart user@1000"
```

The watch connects over USB at `192.168.2.15` via RNDIS. Run `sudo dhclient <interface>` on the host if the address is not assigned automatically.

---

### Tuning

All physics, viewport, and world generation constants are documented inline in the three QtObjects at the top of `src/main.qml`:

- `physics` — gravity, thrust forces, fuel drain rates, sensor smoothing, landing tolerances, UFO behaviour
- `viewport` — world dimensions, camera anchor positions, zoom limits
- `world` — rock count and geometry, pad sizing, landing gear offset

Changing any of these values requires a rebuild. No tuning values are hardcoded outside these blocks.

---

### Persistent data

Save data is stored at `~/.config/asteroid-touchdown/game.ini` on the watch. It contains highest unlocked level, per-level best times, combo high score, and active combo stash state. Delete this file to reset all progress.

---

## License

GPL-3.0-only. See [LICENSE](LICENSE).

© 2026 Timo Könnecke — [github.com/moWerk](https://github.com/moWerk)

### Pure QML, one package for every phone (1.1.0)

App developer poetaster pointed out in the forum that these ports need no
compiled code. Since 1.1.0 the app is QML only: the system's `sailfish-qml`
launcher runs it, and one `noarch` package serves aarch64, 32 bit ARM and
x86, SailfishOS 3.4 to 5.1. Install with
`devel-su pkcon install-local harbour-asteroid-touchdown-1.1.0-1.noarch.rpm`;
pkcon brings in the launcher (libsailfishapp-launcher) if it is missing.
The package is compressed with xz, because rpm on SailfishOS 3.4 cannot
unpack the zstd that newer SDKs use by default.

Unlocked levels, best times and the combo record moved from a QSettings file (C++) to dconf under `/apps/harbour-asteroid-touchdown` (Nemo.Configuration, QML), and the fonts are loaded by QML FontLoaders. Progress from earlier versions is not carried over.

Checked: installed and started without QML warnings on a Jolla C2 (5.1),
the Jolla Tablet (4.6) and a Jolla 1 (3.4).

```
Disclosure: LLMGD-3 · origin O1 (idea from a forum reply and the author's go; LLM-converted; start-checked by log on three devices; self-graded)
LLMGD: v0.2; assurance=A3; flags=T; origin={O0:.7,O1:.3}; origin_headline=O0; scope=packaging+code; graded-by=claude-opus-5-5; retrieval=author-side
```

### Why it asks for the camera

On first start the app asks to use the **camera**. It never uses it. It
needs the accelerometer, and the Jolla Store does not allow the Sensors
permission that would say so; SailfishOS's Camera permission includes
sensor access, so that is the one a store app can ask for. App developer
poetaster pointed this out in the forum (his spirit level does the same),
and a sandboxed test on a Jolla C2 confirmed that the tilt works with
only Camera. With Sensors, the store's validator rejected the game; with
Camera, nothing else stands in the way.

## Credits

- The game is the AsteroidOS watch app Touchdown by moWerk
  (Timo Könnecke); this branch is its SailfishOS port. The ship and
  thruster artwork comes from the watch version.
- App developer poetaster, in the SailfishOS forum: the idea to ship pure
  QML in one noarch package, and the Camera permission that gives the
  accelerometer to a Jolla Store app.
- Barlow by Jeremy Tribby, Xolonium by Severin Meyer and Teko by the Teko
  Project Authors, all SIL Open Font License 1.1, taken from AsteroidOS's
  asteroid-fonts (`qml/game/fonts/`).
- The title art is AI-generated with Grok (xAI), see `qml/game/img/README`.
