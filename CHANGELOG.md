# Changelog

## v0.1.1 (pre-release)
- Credits added (CREDITS.md, CREDITS.txt, README).
- Works on RG34XX SP (Stock OS MOD + PortMaster) - confirmed.
- Weston mode now editable in `abyssal/weston_mode.txt`; default `headless noop kiosk crusty_x11egl`
  (fixes "Can't get a valid initial EGL display").
- Launchers find their own folder, so any Ports location works.
- Button profiles: `dpad` (default), `sticks` (experimental), `auto` via `abyssal/profile.txt`.
- New "Abyssal Setup Native" launcher (game reads the pad directly; test for fast menu scrolling).
- 64-bit ARM check, device info printed to log.txt.
- DEVICES.txt compatibility notes for H700, RK3326 and TrimUI devices (mostly untested).

## v0.1.0
- First test release.
