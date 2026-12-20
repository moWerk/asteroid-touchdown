# Changelog: Touchdown for SailfishOS

Newest first. The watch versions are on the `main` branch.

## 1.2.1 (2026-12-20)

- Removed a test hook that waited for a C++ property no longer set.
- The level cyclers hold level numbers and add "Level " only for the
  label, instead of parsing the number back out of the shown text. The
  same text is on screen.
- CHANGELOG, README Credits, the watch-only README sections grouped
  under their own heading, review hints brought up to date;
  tests/test_static.py.

## 1.2.0 (2026-10-14)

- Cover art on the title screen, dimmed to half on the game over screen.
- The death ring is centred on the ship.
- Jolla Store listing and assets in `store/`.

## 1.1.0 (2026-10-06)

- Pure QML: one noarch package for every SailfishOS device from 3.4 up,
  run by `sailfish-qml`. Progress moves to dconf; older progress is not
  carried over.
- Camera permission instead of Sensors, which the Jolla Store refuses.

## 1.0.1 (2026-10-05)

- Launcher icon with the coloured AsteroidOS logo as the ship's body.

## 1.0.0 (2026-10-05)

- First SailfishOS version of the 1.0 watch game: the world sized from
  a fixed reference so the physics feel as on the watch, a camera that
  blends the watch view with the tall screen, the landing close-up,
  sandboxed, haptics through QtFeedback, a live cover.
