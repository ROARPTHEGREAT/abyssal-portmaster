## Abyssal for PortMaster v0.1.3 — Abyssal 1.33.0 (3D Cockpits + M.A.I. Voice Commentary) (pre-release)

PortMaster package for the **[Abyssal](https://github.com/TheWWWorm/abyssal)** engine (*Deep 3D: Submarine Odyssey*) on 64-bit ARM handhelds, updated with **Abyssal 1.33.0 (Linux ARM64, stock Godot 4.8)**.

**Tested:** Anbernic RG34XX SP (Stock OS MOD + PortMaster) on v1.30.0; v1.33.0 is updated and ready for hardware verification. **Other devices: untested predictions** (see `DEVICES.txt`).

### What's new in v0.1.3 (Abyssal 1.33.0 + 1.31.1)

#### From [Abyssal 1.33.0](https://github.com/TheWWWorm/abyssal/releases/tag/v1.33.0)
- **Pre-bundled Abyssal 1.33.0 Linux ARM64 engine** inside `Abyssal-PortMaster.zip` (stock Godot 4.8, embedded `.pck` — no separate engine download needed).
- **3D Cockpits for all 11 submarines:** Hull-matched bridge windows, dedicated M.A.I. CRT display (showing her portrait from your imported game, matching gray/blue rippled CRT screens, and separate objective display), animated throttle/stick, seat shift on turns, pitch cabin lighting, and right-screen fishing progress. Switch to Cockpit view via **Pause menu → Camera** *(or D-pad Left = `C` in the `sticks` profile; on keyboard `V` toggles cockpit and `Alt` + mouse looks around)*.
- **655 bundled English voice clips** (up from 615): all 106 existing M.A.I. story/radio/tutorial lines re-recorded with a lighter radio effect, plus **40 new non-blocking in-flight M.A.I. warnings & reactions** (low hull integrity, radiation, excessive pressure, full hold, close calls, big fights, fish caught/lost, rescues, salvage, safe depth, and quiet stretches; story dialogue takes priority). Adjust or mute under **Options → Audio → Dialogue volume**.

#### Also included from [Abyssal 1.31.1](https://github.com/TheWWWorm/abyssal/releases/tag/v1.31.1) *(rolled into this release)*
- Wildlife now swims outside the station after docking, and harpoons / other flight effects clear cleanly as the station opens.
- Small fish schools turn gradually when reversing direction instead of snapping.
- Voice polish: M.A.I. now pronounces "careful" correctly, and the pirate, Raoul, and Jack now have separately performed cries/grunts while keeping each character's speaking voice for the words that follow.
- Local voice generator refreshes the four revised cues when resuming a bake *(note: any older local `voices-en-v2` pack overrides bundled dialogue — move it aside or regenerate it to hear the new 1.31.1 / 1.33.0 recordings)*.

### Upgrading from v0.1.2 (1.31.0) or v0.1.1 (1.30.0)
1. **Upgrading from v0.1.2 (1.31.0):** Simply overwrite `abyssal/` with the new files from `Abyssal-PortMaster.zip`.
2. **Upgrading from v0.1.1 (1.30.0) — IMPORTANT:** Delete these two old files from your SD card if present:
   - `abyssal/abyssal.pck` *(now embedded inside `abyssal.arm64` — leaving the old `.pck` loads stale 1.30.0 data or crashes)*
   - `abyssal/libabyssal_accel.linux.arm64.so` *(not used in 1.31.0+)*
3. **Keep** your existing `abyssal/conf/` (saves) and `abyssal/pack/deep.abyss` — both remain **100% compatible**.

### Fresh install & beginner guide to `deep.abyss`

1. Download `Abyssal-PortMaster.zip` below and unzip. Copy `Abyssal.sh`, `Abyssal Setup.sh`, `Abyssal Setup Native.sh`, and the `abyssal` folder into your Ports folder.
2. **Convert your own `.jar` into `deep.abyss` (on a PC, one time):**
   - **Windows (easiest — no software to install):**
     1. Download `abyssal-engine-1.33.0-windows.zip` from https://github.com/TheWWWorm/abyssal/releases and extract it.
     2. Copy your own legally obtained *Deep 3D: Submarine Odyssey* `.jar` (Sony Ericsson `1.0.8` recommended) into the extracted `AbyssalEngine` folder and rename it to **`DEEP.jar`** (no spaces).
     3. Inside `AbyssalEngine`, hold **Shift + Right-click** on an empty space → **Open PowerShell window here** (or **Open in Terminal**).
     4. Paste this one line and press **Enter**:
        ```powershell
        .\importer\bin\windows\node.exe .\importer\import.js .\DEEP.jar .\deep.abyss
        ```
     5. Wait 30–60 seconds until it prints `.\deep.abyss`.
   - **Linux x86-64:** `./importer/bin/linux/node ./importer/import.js ./DEEP.jar ./deep.abyss`
   - **macOS (Apple Silicon):** `./Abyssal.app/Contents/Resources/importer/bin/macos-arm64/node ./Abyssal.app/Contents/Resources/importer/import.js ./DEEP.jar ./deep.abyss`
3. **Copy `deep.abyss` onto your SD card** inside `abyssal/pack/`:
   - **Anbernic Stock OS MOD (cbepx-me):** `Roms/PORTS/abyssal/pack/deep.abyss`
   - **muOS:** `[SD]/ports/abyssal/pack/deep.abyss`
   - **Knulli:** `roms/ports/abyssal/pack/deep.abyss`
4. **Import `deep.abyss` on your handheld (one time):**
   1. Go to **Ports** and launch **Abyssal Setup** *(or **Abyssal Setup Native**)*.
   2. On the title screen, select **`Choose JAR / content pack…`** and press **A**.
   3. Open the **`pack`** folder → highlight **`deep.abyss`** → press **A**.
   4. Wait 10–30 seconds for **`Installing local content…`** to finish (do not power off).
   5. In **Settings**, set **Controls → Steering → Left/right keys and stick = `Always turn`**, **Graphics → Preset = `Classic`** (and **Engine trails = `Off`**), and adjust **Audio → Dialogue volume**.
   6. Quit (**Select + Start**). From now on, launch **Abyssal** directly to play!

Full guide: `README_FIRST.txt` inside the zip.

### Compatibility & known notes
- **`glibc >= 2.34` required (Godot 4.8):** Works on Anbernic H700 (**Stock OS MOD** `glibc 2.35`, **muOS**, **Knulli**). Older glibc firmwares like **ArkOS (RK3326, glibc 2.30)** and **TrimUI Stock OS / CrossMix / NextUI (glibc 2.33)** will fail with `GLIBC_2.34 not found` — use a `glibc >= 2.34` CFW (Knulli / muOS / ROCKNIX) or replace `abyssal/abyssal.arm64` with upstream [Abyssal 1.30.0](https://github.com/TheWWWorm/abyssal/releases/tag/v1.30.0).
- **Performance tip:** Upstream `v1.31.0+` Linux ARM64 omits the compiled C helper (`libabyssal_accel.linux.arm64.so`) and uses its GDScript fallback. Turn **Graphics → Engine trails = Off** if FPS dips, and use Chase view if the new 3D cockpit lowers FPS on H700/RK3326.
- `sticks` profile is experimental; some devices (TrimUI, RG Vita Pro) may need a different line in `abyssal/weston_mode.txt`.

### Copyright & Legal Disclaimer
- **Original Game:** *Deep 3D: Submarine Odyssey* (and all original game assets, text, graphics, models, and audio) is © **Fishlabs** (Deep Silver FISHLABS / PLAION). All rights belong to their respective owners.
- **No Copyrighted Game Data Included:** This release contains **only** PortMaster launcher scripts, controller mappings, documentation, and the open-source **Abyssal** engine runtime. **No original `.jar` files and no converted `.abyss` content packs are included, hosted, or linked here.**
- **Bring Your Own Game (BYOG):** You must legally obtain and supply your own copy of *Deep 3D: Submarine Odyssey* (`.jar`) to generate a private `deep.abyss` pack for personal use. Do not share or redistribute your `.jar` or converted `.abyss` files.
- **Third-Party Software:** The Abyssal engine by [TheWWWorm](https://github.com/TheWWWorm/abyssal) is licensed under Apache-2.0. Launcher scripts and docs here are MIT-licensed. Not affiliated with Fishlabs, Anbernic, PortMaster, or TheWWWorm.

### Credits
ROARPTHEGREAT (port), TheWWWorm (Abyssal engine), Fishlabs (original game), PortMaster, binarycounter (Westonpack), cbepx-me and kai4man (StockOS MOD), muOS. See `CREDITS.md`.
