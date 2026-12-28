<div align="center">

<img src="https://raw.githubusercontent.com/TheWWWorm/abyssal/61e700fce5bac36065c9a1143732c5bff08a2a74/game/ui/abyssal-icon.png" alt="Abyssal icon" width="128" height="128">

# Abyssal

**The Abyssal engine for Deep 3D: Submarine Odyssey, on your handheld**

A [PortMaster](https://portmaster.games) port by [ROARPTHEGREAT](https://github.com/ROARPTHEGREAT)

[![Latest release](https://img.shields.io/github/v/release/ROARPTHEGREAT/abyssal-portmaster?style=flat-square&label=release&color=2ea44f)](https://github.com/ROARPTHEGREAT/abyssal-portmaster/releases/latest) [![Downloads](https://img.shields.io/github/downloads/ROARPTHEGREAT/abyssal-portmaster/total?style=flat-square&color=1f6feb)](https://github.com/ROARPTHEGREAT/abyssal-portmaster/releases) ![Tested on RG34XXSP](https://img.shields.io/badge/tested_on-RG34XXSP-8957e5?style=flat-square) [![License: MIT](https://img.shields.io/badge/license-MIT-6e7681?style=flat-square)](LICENSE)

[**Download**](https://github.com/ROARPTHEGREAT/abyssal-portmaster/releases/latest) &nbsp;·&nbsp; [**Install**](#quick-install-for-players) &nbsp;·&nbsp; [**Wiki guide**](https://github.com/ROARPTHEGREAT/ROARPTHEGREAT/wiki/Abyssal) &nbsp;·&nbsp; [**Report a problem**](https://github.com/ROARPTHEGREAT/abyssal-portmaster/issues) &nbsp;·&nbsp; [**More ports**](#more-ports)

</div>

## Screenshots

<table>
  <tr>
    <td width="50%"><a href="https://raw.githubusercontent.com/TheWWWorm/abyssal/61e700fce5bac36065c9a1143732c5bff08a2a74/docs/screenshots/nodal-red-water.jpg"><img src="https://raw.githubusercontent.com/TheWWWorm/abyssal/61e700fce5bac36065c9a1143732c5bff08a2a74/docs/screenshots/nodal-red-water.jpg" alt="Abyssal screenshot 1" width="100%"></a></td>
    <td width="50%"><a href="https://raw.githubusercontent.com/TheWWWorm/abyssal/61e700fce5bac36065c9a1143732c5bff08a2a74/docs/screenshots/plasma-fight.jpg"><img src="https://raw.githubusercontent.com/TheWWWorm/abyssal/61e700fce5bac36065c9a1143732c5bff08a2a74/docs/screenshots/plasma-fight.jpg" alt="Abyssal screenshot 2" width="100%"></a></td>
  </tr>
  <tr>
    <td width="50%"><a href="https://raw.githubusercontent.com/TheWWWorm/abyssal/61e700fce5bac36065c9a1143732c5bff08a2a74/docs/screenshots/headlights-blue-water.jpg"><img src="https://raw.githubusercontent.com/TheWWWorm/abyssal/61e700fce5bac36065c9a1143732c5bff08a2a74/docs/screenshots/headlights-blue-water.jpg" alt="Abyssal screenshot 3" width="100%"></a></td>
    <td width="50%"><a href="https://raw.githubusercontent.com/TheWWWorm/abyssal/61e700fce5bac36065c9a1143732c5bff08a2a74/docs/screenshots/gurevich-station.jpg"><img src="https://raw.githubusercontent.com/TheWWWorm/abyssal/61e700fce5bac36065c9a1143732c5bff08a2a74/docs/screenshots/gurevich-station.jpg" alt="Abyssal screenshot 4" width="100%"></a></td>
  </tr>
</table>

<sub>Screenshots and icon come from the [Abyssal engine](https://github.com/TheWWWorm/abyssal) by TheWWWorm and belong to their owners.</sub>

## About

Launcher files that let the **[Abyssal](https://github.com/TheWWWorm/abyssal)** engine
(a Godot engine edition for *Deep 3D: Submarine Odyssey*) run on handhelds through
**[PortMaster](https://portmaster.games)**.

> [!NOTE]
> **Status: experimental.** Confirmed running on an Anbernic **RG34XX SP** (Stock OS MOD with PortMaster).
> Other devices are predictions. See [`port/DEVICES.txt`](port/DEVICES.txt).

## What is NOT in this repo (or release ZIP)
- **No game files:** You must supply **your own legally obtained DEEP 3D JAR**.
- **No converted `.abyss` packs:** Never upload or share these.
- **Git source vs. GitHub Release ZIP:** The engine binary (`abyssal.arm64`) and `importer/` are excluded from Git (exceed GitHub's 100 MB per-file limit), but starting in **v0.1.2** the **GitHub Release `Abyssal-PortMaster.zip`** bundles the open-source **Abyssal 1.33.0 (Linux ARM64)** engine for one-step installation.

## Quick install (for players)
1. Download `Abyssal-PortMaster.zip` from the **Releases** page of this repo (v0.1.3 already includes the **Abyssal 1.33.0** Linux ARM64 engine with 3D cockpits and 655 English voice lines).
2. Unzip and copy `Abyssal.sh`, `Abyssal Setup.sh`, `Abyssal Setup Native.sh`, and the `abyssal` folder into the same Ports folder as your other ports.
   - **Upgrading from v0.1.2 (Abyssal 1.31.0)?** Simply overwrite `abyssal/` with the new files — your `abyssal/conf/` saves and `abyssal/pack/deep.abyss` stay 100% compatible.
   - **Upgrading from v0.1.1 (Abyssal 1.30.0)?** Also delete the old `abyssal/abyssal.pck` and `abyssal/libabyssal_accel.linux.arm64.so` on your SD card! Since v1.31.0 the `.pck` is embedded inside `abyssal.arm64`.
3. Follow the step-by-step **`deep.abyss` guide** below (also in [`port/README_FIRST.txt`](port/README_FIRST.txt)).

## How to create & import `deep.abyss` (beginner step-by-step)

Because this port does **not** include copyrighted game files, you need to convert your own legally obtained copy of **Deep 3D: Submarine Odyssey (`.jar`)** (Sony Ericsson `1.0.8` recommended) into a `deep.abyss` file once on a PC, then import it on your handheld.

### Part 1 — Convert your `.jar` into `deep.abyss` (on a PC, one time)

**Windows (easiest — no software to install):**
1. Download `abyssal-engine-1.33.0-windows.zip` from <https://github.com/TheWWWorm/abyssal/releases> and **extract** it (for example, to your Desktop).
2. Open the extracted `AbyssalEngine` folder.
3. Copy your own *Deep 3D* `.jar` file into that `AbyssalEngine` folder and **rename it to `DEEP.jar`** (no spaces).
4. Inside that folder, hold **Shift + Right-click** on an empty space → select **Open PowerShell window here** (or **Open in Terminal**).
5. Copy & paste this one line and press **Enter**:
   ```powershell
   .\importer\bin\windows\node.exe .\importer\import.js .\DEEP.jar .\deep.abyss
   ```
6. Wait 30–60 seconds until the window finishes and prints `.\deep.abyss`. You will now see a new **`deep.abyss`** file inside that folder.

<details>
<summary>Linux / macOS one-liner</summary>

- **Linux x86-64** (extract `abyssal-engine-1.33.0-linux.tar.gz`, put `DEEP.jar` inside `AbyssalEngine/`):
  ```bash
  ./importer/bin/linux/node ./importer/import.js ./DEEP.jar ./deep.abyss
  ```
- **macOS (Apple Silicon)** (extract `abyssal-engine-1.33.0-macos.zip`, put `DEEP.jar` next to `Abyssal.app`):
  ```bash
  ./Abyssal.app/Contents/Resources/importer/bin/macos-arm64/node ./Abyssal.app/Contents/Resources/importer/import.js ./DEEP.jar ./deep.abyss
  ```
</details>

*(Converting directly on the handheld from a `.jar` is slow and can crash on 1 GB RAM devices — doing Part 1 on a PC avoids that.)*

### Part 2 — Copy `deep.abyss` onto your handheld SD card

Put your `deep.abyss` file into the **`abyssal/pack/`** folder on your SD card:
- **Anbernic Stock OS MOD (cbepx-me):** `Roms/PORTS/abyssal/pack/deep.abyss` *(same Ports folder where `Abyssal.sh` is)*
- **muOS:** `[SD]/ports/abyssal/pack/deep.abyss`
- **Knulli:** `roms/ports/abyssal/pack/deep.abyss`

### Part 3 — Import `deep.abyss` on your handheld (one time)

1. Put the SD card back in your handheld and boot up.
2. Go to **Ports** and launch **Abyssal Setup** *(or **Abyssal Setup Native**)*.
   - Controls in **Abyssal Setup**: **D-pad** = move cursor, **A** = select / Enter, **B** = back / Esc.
3. On the title screen, select **`Choose JAR / content pack…`** and press **A**.
4. The file browser opens inside `abyssal/`. Highlight the **`pack`** folder and press **A** to open it.
5. Highlight **`deep.abyss`** and press **A**.
6. Wait for **`Installing local content…`** to finish (usually 10–30 seconds — do not power off).
7. Once the game loads to the main menu, go to **Settings** and set:
   - **Controls → Steering → Left/right keys and stick = `Always turn`** *(important for D-pad play)*
   - **Graphics → Preset = `Classic`** (or `Low`) and **Engine trails = `Off`** *(best FPS on H700/RK3326)*
   - **Audio → Dialogue volume** *(adjust or set to `0%` to mute the 655 bundled English voices & M.A.I. flight commentary)*
   - **3D Cockpit view (new in 1.33.0):** Switch between Cockpit and Chase view in the **Pause menu → Camera** (or D-pad Left = `C` in the `sticks` profile). If 3D cockpit lowers FPS on your handheld, stay in Chase view.
8. Quit (**Select + Start** or via menu). From now on, launch **Abyssal** directly to play — you never need to import `deep.abyss` again!

## Requirements
- 64-bit ARM handheld with PortMaster installed and working
- **`glibc >= 2.34`** for Abyssal 1.31.0+ / 1.33.0 (Godot 4.8):
  - **Compatible:** Anbernic H700 (Stock OS MOD `glibc 2.35`, muOS, Knulli).
  - **Older glibc CFWs:** RK3326 ArkOS (`glibc 2.30`) and TrimUI Stock OS / CrossMix / NextUI (`glibc 2.33`) will hit `GLIBC_2.34 not found` — use a `glibc >= 2.34` CFW (Knulli / muOS / ROCKNIX) or replace `abyssal/abyssal.arm64` with upstream **Abyssal 1.30.0** (`glibc 2.28`).
- Weston runtime `weston_pkg_0.2` (PortMaster downloads it automatically with Wi-Fi)
- OpenGL ES 3 GPU, about 1 GB RAM

## Launchers — what's the difference?

All three `.sh` scripts launch the **exact same game** (`abyssal/abyssal.arm64` inside `weston_pkg_0.2`, sharing the same saves in `abyssal/conf/` and display settings in `abyssal/weston_mode.txt`). The only difference is which `gptokeyb` controller profile (`.gptk`) each launcher loads:

| Launcher | `.gptk` profile | How controls work | When to use it |
|---|---|---|---|
| **`Abyssal.sh`** | Reads `abyssal/profile.txt` → `abyssal_dpad.gptk` or `abyssal_sticks.gptk` | Maps buttons to **in-flight keyboard controls** (D-pad Left/Right = `A`/`D` to turn, `A` = `Space` to fire, `L1`/`R1` = throttle, `L2` = boost, `R2` = autopilot, `Start` = map). Supports `dpad`, `sticks`, or `auto` dual-stick detection. | **Normal gameplay** (flying, combat, docking). Menu sliders that expect real Left/Right arrows won't work well in `dpad` mode. |
| **`Abyssal Setup.sh`** | `abyssal_menu.gptk` | Maps buttons to **real menu/keyboard navigation keys** (D-pad = `Up`/`Down`/`Left`/`Right` arrows, `A`/`Start` = `Enter`, `B` = `Esc`, `L1`/`R1` = `PageUp`/`PageDown`, `L2`/`R2` = `Left`/`Right`). | **First-time `deep.abyss` import** and adjusting **Settings sliders**. *(Can double-press / scroll too fast on devices where Godot also reads the gamepad natively.)* |
| **`Abyssal Setup Native.sh`** | `abyssal_native.gptk` *(intentionally empty)* | **No key remapping** — Godot reads your handheld's gamepad natively; `gptokeyb` only stays loaded so **Select + Start** can quit. | Use if **Abyssal Setup** scrolls too fast or double-registers buttons (improved in Abyssal 1.31.0+ for native D-pad dropdowns, menus, and chart controls). |

## How it works
- `Abyssal.sh` finds its own folder, mounts the Weston runtime, starts `gptokeyb` (buttons to keyboard),
  then launches `abyssal.arm64` with `--rendering-driver opengl3_es` inside Weston.
- `abyssal/weston_mode.txt` selects the Weston mode (the default avoids the Xwayland EGL failure).
- `abyssal/profile.txt` selects the button layout: `dpad`, `sticks` or `auto`.
- Saves and imported content live in `abyssal/conf/` (via `XDG_DATA_HOME`).

## Repo layout
```
port/                 <- everything that goes onto the handheld
  Abyssal.sh
  Abyssal Setup.sh
  Abyssal Setup Native.sh
  README_FIRST.txt
  DEVICES.txt
  abyssal/            (gptk button maps, port.json, weston_mode.txt, profile.txt, conf/, pack/)
build.sh              <- makes dist/Abyssal-PortMaster.zip
```

## Contributing
Tested a device? Open an issue with: device name, firmware, `abyssal/log.txt`, and what happened.

## Credits
- **Port** by **[ROARPTHEGREAT](https://github.com/ROARPTHEGREAT)** (packaging, RG34XX SP testing, GitHub release)
- **Abyssal engine** by **Deniss ([TheWWWorm](https://github.com/TheWWWorm))**: <https://github.com/TheWWWorm/abyssal>
- **Deep 3D: Submarine Odyssey** by **Fishlabs**: the original game (not distributed here; you must own it)
- **[PortMaster](https://portmaster.games)** team: the framework that makes ports run on handhelds
- **[Westonpack](https://github.com/binarycounter/Westonpack)** by **binarycounter**: Weston runtime used to open the game window
- **[Anbernic H700 StockOS Modification](https://github.com/cbepx-me/Anbernic-H700-RG-xx-StockOS-Modification)** by **cbepx-me**
- **[PortMaster for StockOS MOD](https://github.com/kai4man/PortMaster-for-StockOS-MOD)** by **kai4man**
- **[muOS](https://muos.dev)** community: device list and handheld documentation

More detail in [CREDITS.md](CREDITS.md).

## Copyright & Legal Disclaimer
- **Original Game:** *Deep 3D: Submarine Odyssey* (and all original game assets, text, graphics, models, and audio) is © **Fishlabs** (Deep Silver FISHLABS / PLAION). All rights belong to their respective owners.
- **No Copyrighted Game Data Included:** This repository and its releases contain **only** PortMaster launcher scripts, controller mappings, documentation, and (in GitHub Release packages starting with v0.1.2) the open-source **Abyssal** engine runtime. **No original `.jar` files and no converted `.abyss` content packs are included, hosted, or linked here.**
- **Bring Your Own Game (BYOG):** You must legally obtain and supply your own copy of *Deep 3D: Submarine Odyssey* (`.jar`) to generate a private `deep.abyss` pack for personal use. Do not share or redistribute your `.jar` or converted `.abyss` files.
- **Third-Party Software:** The Abyssal engine by [TheWWWorm](https://github.com/TheWWWorm/abyssal) is licensed under the Apache License 2.0 (see `abyssal/LICENSE.md`, `abyssal/GODOT_LICENSES.txt`, and `abyssal/THIRD_PARTY_NOTICES.md`). Launcher scripts and documentation in this repository are licensed under the MIT License. Not affiliated with Fishlabs, Anbernic, PortMaster, or TheWWWorm.

## Main contributor

<table>
  <tr>
    <td align="center"><a href="https://github.com/ROARPTHEGREAT"><img src="https://github.com/ROARPTHEGREAT.png?size=160" alt="ROARPTHEGREAT" width="80" height="80"><br><b>ROARPTHEGREAT</b></a><br><sub>Port creator and maintainer</sub></td>
  </tr>
</table>

Want to help? Read the [contributing guide](https://github.com/ROARPTHEGREAT/.github/blob/main/CONTRIBUTING.md).

## More ports

<table>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/altos-adventure-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/6c/59/e8/6c59e8a7-4f22-b9be-1845-90068e9d3416/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Alto's Adventure</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/altos-odyssey-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/c7/ab/8b/c7ab8bfc-54af-0115-f322-fcc09edeb2b0/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Alto's Odyssey</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/portmaster-altocollection"><img src="https://cdn.cloudflare.steamstatic.com/steam/apps/2837600/header.jpg" alt="" height="56"><br><sub><b>The Alto Collection</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/darkside-detective-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/a3/20/28/a3202848-ec1c-7442-0029-b85c649d07b4/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>The Darkside Detective</b></sub></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/darkside-detective-2-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/b8/10/a9/b810a9d2-15d1-09cf-684d-09a332c7f67d/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>The Darkside Detective 2</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/gtasa-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/c0/02/f2/c002f295-cf73-0278-8e73-d8d1f9e7a9af/AppIcon-0-0-1x_U007emarketing-0-7-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Grand Theft Auto: San Andreas</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/happywheels-portmaster"><img src="https://play-lh.googleusercontent.com/1kcsMeVcPtBj6bV3wQWuLBcpfdWekxjMt3eXo5dRXr9NfEt2i5lIe-mKSLrPwyfTt40Fctysl-jZnZdsiB9CkQ=s256" alt="" height="56"><br><sub><b>Happy Wheels</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/lasthorizon-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple69/v4/55/6c/6c/556c6c7f-bb08-b9d9-2821-0781a730be15/mzl.gkcplfbf.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Last Horizon</b></sub></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/portmaster-mutazione"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/ab/cc/d3/abccd300-0a6c-426f-15d7-b6bf43b70bce/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Mutazione</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/pikuniku-portmaster"><img src="https://cdn.cloudflare.steamstatic.com/steam/apps/572890/header.jpg" alt="" height="56"><br><sub><b>Pikuniku</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/spacegrunts-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/a9/35/21/a9352153-73f2-292c-7a5e-002e3a1881d2/AppIcon-1x_U007emarketing-0-11-0-85-220-0.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Space Grunts</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/spacegrunts2-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/30/c8/c8/30c8c883-0025-c6aa-c382-020ff0be6798/AppIcon-1x_U007emarketing-0-11-0-85-220-0.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Space Grunts 2</b></sub></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/galaxyonfire-portmaster"><img src="https://raw.githubusercontent.com/TheWWWorm/galaxian/61cabf492fb54c1655cbba8ab10a94c80fc6fc0b/docs/branding/icon.png" alt="" height="56"><br><sub><b>Galaxy on Fire</b></sub></a></td>
  </tr>
</table>

<div align="center">

### Follow me

[![Facebook](https://img.shields.io/badge/Facebook-1877F2?style=for-the-badge&logo=facebook&logoColor=white)](https://www.facebook.com/rafiqurrahmanpriyam) [![Instagram](https://img.shields.io/badge/Instagram-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/rafiqurrahmanpriyam) [![Reddit profile](https://img.shields.io/badge/Reddit-FF4500?style=for-the-badge&logo=reddit&logoColor=white)](https://www.reddit.com/user/Dull-Gate-9567/) [![r/RG34XXSP community](https://img.shields.io/badge/r%2FRG34XXSP-FF4500?style=for-the-badge&logo=reddit&logoColor=white)](https://www.reddit.com/r/RG34XXSP/)

If this port works for you, a star helps other players find it.

</div>
