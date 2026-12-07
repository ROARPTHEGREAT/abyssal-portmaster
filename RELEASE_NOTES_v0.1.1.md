## Abyssal for PortMaster v0.1.1 (pre-release)

Launcher package for the **Abyssal** engine (*Deep 3D: Submarine Odyssey*) on PortMaster handhelds.

**Tested:** Anbernic RG34XX SP, Stock OS MOD + PortMaster. **Other devices: untested predictions** (see DEVICES.txt).

### Install
1. Download `Abyssal-PortMaster.zip` below and copy `Abyssal.sh`, `Abyssal Setup.sh`, `Abyssal Setup Native.sh` and the `abyssal` folder into your Ports folder.
2. Download the engine `...-linux-arm64.tar.gz` from https://github.com/TheWWWorm/abyssal/releases and copy the contents of `AbyssalEngine` into `abyssal/`.
3. On a PC, convert your own JAR with the engine importer; put `deep.abyss` in `abyssal/pack/`.
4. Run **Abyssal Setup** once, then **Abyssal**.
Full beginner guide: `README_FIRST.txt` inside the zip.

### Not included
No engine binary, no game, no converted packs. You must own the game.

### Known issues
- Menu D-pad can scroll too fast (try Abyssal Setup Native, or tap instead of hold).
- `sticks` profile is experimental.
- Some devices (TrimUI, RG Vita Pro) may need a different Weston mode or may not work.

### Credits
ROARPTHEGREAT (port), TheWWWorm (engine), Fishlabs (game), PortMaster, binarycounter (Westonpack), cbepx-me and kai4man (StockOS MOD), muOS. See CREDITS.md.
