## Abyssal for PortMaster v0.1.2 — Abyssal 1.31.0 (Godot 4.8) (pre-release)

PortMaster package for the **[Abyssal](https://github.com/TheWWWorm/abyssal)** engine (*Deep 3D: Submarine Odyssey*) on 64-bit ARM handhelds, updated with **Abyssal 1.31.0 (Linux ARM64)**.

**Tested:** Anbernic RG34XX SP (Stock OS MOD + PortMaster) on v1.30.0; v1.31.0 is updated and ready for hardware verification. **Other devices: untested predictions** (see `DEVICES.txt`).

### What's new in v0.1.2 (Abyssal 1.31.0)
- **Pre-bundled Abyssal 1.31.0 Linux ARM64 engine** inside `Abyssal-PortMaster.zip` (stock Godot 4.8, embedded `.pck` — no separate engine download needed).
- **615 English character voice lines** included by default, with a new **Options → Audio → Dialogue volume** slider (set to `0%` to mute).
- **Major native gamepad improvements** from upstream Abyssal 1.31.0: D-pad dropdown wrapping/scrolling, scrollable long radio transmissions, chart/station card pad navigation, and equipment shop bumper tabs — worth re-testing **Abyssal Setup Native**.
- Upstream fix for the opening fishing objective when docking immediately and 18 English dialogue typo fixes.

### Upgrading from v0.1.1 / Abyssal 1.30.0 (IMPORTANT)
1. **Delete** these two old files from your SD card if present:
   - `abyssal/abyssal.pck` *(now embedded inside `abyssal.arm64` — leaving the old `.pck` causes Godot to load stale 1.30.0 data or crash)*
   - `abyssal/libabyssal_accel.linux.arm64.so` *(not used by 1.31.0)*
2. Copy the new files from `Abyssal-PortMaster.zip` over your existing folder.
3. **Keep** your existing `abyssal/conf/` (saves) and `abyssal/pack/deep.abyss` — both remain 100% compatible.

### Fresh install
1. Download `Abyssal-PortMaster.zip` below and unzip. Copy `Abyssal.sh`, `Abyssal Setup.sh`, `Abyssal Setup Native.sh`, and the `abyssal` folder into your Ports folder.
2. On a PC, convert your own legally obtained DEEP 3D `.jar` with the PC importer from https://github.com/TheWWWorm/abyssal/releases and copy `deep.abyss` into `abyssal/pack/`.
3. Run **Abyssal Setup** (or **Abyssal Setup Native**) once, then launch **Abyssal**.
Full guide: `README_FIRST.txt` inside the zip.

### Not included
**No original game JAR and no converted `.abyss` pack.** You must supply your own legally obtained copy of *Deep 3D: Submarine Odyssey*.

### Compatibility & known notes
- **`glibc >= 2.34` required (Godot 4.8):** Works on Anbernic H700 (**Stock OS MOD** `glibc 2.35`, **muOS**, **Knulli**). Older glibc firmwares like **ArkOS (RK3326, glibc 2.30)** and **TrimUI Stock OS / CrossMix / NextUI (glibc 2.33)** will fail with `GLIBC_2.34 not found` — use a `glibc >= 2.34` CFW (Knulli / muOS / ROCKNIX) or replace `abyssal/abyssal.arm64` with upstream [Abyssal 1.30.0](https://github.com/TheWWWorm/abyssal/releases/tag/v1.30.0).
- **Performance tip:** Upstream `v1.31.0` Linux ARM64 omits the compiled C helper (`libabyssal_accel.linux.arm64.so`) and uses its GDScript fallback. Turn **Graphics → Engine trails = Off** if FPS dips on H700/RK3326.
- `sticks` profile is experimental; some devices (TrimUI, RG Vita Pro) may need a different line in `abyssal/weston_mode.txt`.

### Credits
ROARPTHEGREAT (port), TheWWWorm (Abyssal engine), Fishlabs (original game), PortMaster, binarycounter (Westonpack), cbepx-me and kai4man (StockOS MOD), muOS. See `CREDITS.md`.
