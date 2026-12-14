# Abyssal for PortMaster (community port)

Launcher files that let the **[Abyssal](https://github.com/TheWWWorm/abyssal)** engine
(a Godot engine edition for *Deep 3D: Submarine Odyssey*) run on handhelds through
**[PortMaster](https://portmaster.games)**.

> **Status: experimental.** Confirmed running on an Anbernic **RG34XX SP** (Stock OS MOD with PortMaster).
> Other devices are predictions. See [`port/DEVICES.txt`](port/DEVICES.txt).

## What is NOT in this repo (or release ZIP)
- **No game files:** You must supply **your own legally obtained DEEP 3D JAR**.
- **No converted `.abyss` packs:** Never upload or share these.
- **Git source vs. GitHub Release ZIP:** The engine binary (`abyssal.arm64`) and `importer/` are excluded from Git (exceed GitHub's 100 MB per-file limit), but starting in **v0.1.2** the **GitHub Release `Abyssal-PortMaster.zip`** bundles the open-source **Abyssal 1.31.0 (Linux ARM64)** engine for one-step installation.

## Quick install (for players)
1. Download `Abyssal-PortMaster.zip` from the **Releases** page of this repo (v0.1.2 already includes the Abyssal 1.31.0 Linux ARM64 engine).
2. Unzip and copy `Abyssal.sh`, `Abyssal Setup.sh`, `Abyssal Setup Native.sh`, and the `abyssal` folder into the same Ports folder as your other ports.
   - **Upgrading from v0.1.1 / Abyssal 1.30.0?** Delete the old `abyssal/abyssal.pck` and `abyssal/libabyssal_accel.linux.arm64.so` on your SD card! In v1.31.0 the `.pck` is embedded inside `abyssal.arm64`. Keep your `abyssal/conf/` saves and `abyssal/pack/deep.abyss`.
3. On a PC, convert your own JAR using the matching PC release from <https://github.com/TheWWWorm/abyssal/releases>, then copy `deep.abyss` into `abyssal/pack/`.
   Full beginner steps are in [`port/README_FIRST.txt`](port/README_FIRST.txt).
4. Run **Abyssal Setup** (or **Abyssal Setup Native**) once, then play with **Abyssal**.

## Requirements
- 64-bit ARM handheld with PortMaster installed and working
- **`glibc >= 2.34`** for Abyssal 1.31.0 (Godot 4.8):
  - **Compatible:** Anbernic H700 (Stock OS MOD `glibc 2.35`, muOS, Knulli).
  - **Older glibc CFWs:** RK3326 ArkOS (`glibc 2.30`) and TrimUI Stock OS / CrossMix / NextUI (`glibc 2.33`) will hit `GLIBC_2.34 not found` — use a `glibc >= 2.34` CFW (Knulli / muOS / ROCKNIX) or replace `abyssal/abyssal.arm64` with upstream **Abyssal 1.30.0** (`glibc 2.28`).
- Weston runtime `weston_pkg_0.2` (PortMaster downloads it automatically with Wi-Fi)
- OpenGL ES 3 GPU, about 1 GB RAM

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

## Legal
Not affiliated with Anbernic, PortMaster, Fishlabs, or the Abyssal author. No game content is distributed here.
