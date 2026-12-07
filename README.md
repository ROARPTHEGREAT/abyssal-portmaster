# Abyssal for PortMaster (community port)

Launcher files that let the **[Abyssal](https://github.com/TheWWWorm/abyssal)** engine
(a Godot engine edition for *Deep 3D: Submarine Odyssey*) run on handhelds through
**[PortMaster](https://portmaster.games)**.

> **Status: experimental.** Confirmed running on an Anbernic **RG34XX SP** (Stock OS MOD with PortMaster).
> Other devices are predictions. See [`port/DEVICES.txt`](port/DEVICES.txt).

## What is NOT in this repo
- The Abyssal engine binary (download the `linux-arm64` release from the engine's releases page)
- The game itself. You must supply **your own legally obtained JAR**
- Any converted `.abyss` pack. Never upload or share these

## Quick install (for players)
1. Download `Abyssal-PortMaster.zip` from the **Releases** page of this repo.
2. Unzip. Copy `Abyssal.sh`, `Abyssal Setup.sh`, `Abyssal Setup Native.sh` and the `abyssal` folder
   into the same Ports folder as your other ports.
3. Download the engine's `...-linux-arm64.tar.gz` from <https://github.com/TheWWWorm/abyssal/releases>
   and copy everything inside `AbyssalEngine` into `abyssal/` (so `abyssal/abyssal.arm64` exists).
4. On a PC, convert your JAR with the engine's importer, then put `deep.abyss` in `abyssal/pack/`.
   Full beginner steps are in [`port/README_FIRST.txt`](port/README_FIRST.txt).
5. Run **Abyssal Setup** once, then play with **Abyssal**.

## Requirements
- 64-bit ARM handheld with PortMaster installed and working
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
