# Changelog

## v0.1.2 (pre-release)
- Updated release package to bundle upstream **Abyssal 1.31.0** (Linux ARM64, stock Godot 4.8).
- Includes 615 synthesized English character voice lines (embedded inside `abyssal.arm64`, with independent **Options -> Audio -> Dialogue volume** control), improved native gamepad navigation (D-pad dropdown wrapping, chart/station card controls, scrollable radio transmissions, equipment shop bumper tabs), and upstream catch-and-dock objective fix.
- Embedded PCK migration: removed obsolete `abyssal.pck` and `libabyssal_accel.linux.arm64.so` (upgrading users must delete old `abyssal.pck` from their SD card).
- Documented new `glibc >= 2.34` requirement for Godot 4.8 in `DEVICES.txt`, `README_FIRST.txt`, and `README.md` (H700 StockOS MOD / muOS / Knulli supported; ArkOS RK3326 and TrimUI Stock/CrossMix need a newer CFW or Abyssal 1.30.0).
- Added performance note to disable **Graphics -> Engine trails** on low-power ARM CPUs (v1.31.0 falls back to GDScript accel helpers).
- Added `port/abyssal/conf/.keep` and `port/abyssal/pack/.keep` placeholders.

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
