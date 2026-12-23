ABYSSAL (DEEP 3D) - PortMaster package for H700 / RK3326 / TrimUI handhelds
Engine version: Abyssal 1.33.0 (Godot 4.8 + 3D cockpits + 655 English voice clips)
(see DEVICES.txt for which devices & firmwares are expected to work)
=============================================================
STATUS: community / experimental. Confirmed working on Anbernic RG34XX SP
(Stock OS MOD + PortMaster). Other devices are untested predictions.
Check abyssal/log.txt if it fails.

YOU NEED
 1. A 64-bit ARM handheld with PortMaster and glibc >= 2.34 (H700 StockOS MOD, muOS, Knulli).
    (Older glibc CFWs like RK3326 ArkOS or TrimUI Stock/CrossMix need upstream Abyssal 1.30.0;
     see DEVICES.txt.)
 2. Wi-Fi on the device ONCE (PortMaster downloads the "weston_pkg_0.2" runtime).
 3. Your OWN copy of the game: DEEP 3D Submarine Odyssey .jar (Sony Ericsson 1.0.8 is best).
    No game JAR or converted .abyss pack is included in this package.
 4. A PC to prepare the deep.abyss pack (the handheld is slow/low on RAM for converting).
    (The Abyssal 1.33.0 Linux ARM64 engine is ALREADY bundled inside the GitHub Release zip!
     If you downloaded raw source from GitHub instead, get abyssal-engine-1.33.0-linux-arm64.tar.gz
     from https://github.com/TheWWWorm/abyssal/releases and copy AbyssalEngine/* into ports/abyssal/.)

ANBERNIC STOCK OS MOD (cbepx-me) USERS - READ THIS FIRST
 - Your firmware must be StockOS MOD v3.9.8 or newer (PortMaster patch included), and
   PortMaster must be installed and opened once (Wi-Fi on).
 - Look at how an existing port is stored on your game card (TF2): the "xxx.sh" file and the
   game's folder sit side by side in the same Ports folder (often Roms/PORTS).
   Put "Abyssal.sh", "Abyssal Setup.sh", "Abyssal Setup Native.sh" and the "abyssal" folder
   in THAT same place.
   The launchers find the "abyssal" folder next to themselves, so any location works.
 - Refresh the game list (or reboot) so "Abyssal" shows under Ports.

UPGRADING FROM v0.1.2 (1.31.0) OR v0.1.1 (1.30.0) - IMPORTANT!
 - Upgrading from v0.1.2 (Abyssal 1.31.0): just copy the new files over ports/abyssal/.
 - Upgrading from v0.1.1 (Abyssal 1.30.0): DELETE these two old files from your SD card if present:
     ports/abyssal/abyssal.pck
     ports/abyssal/libabyssal_accel.linux.arm64.so
   Since Abyssal 1.31.0, the .pck is embedded inside abyssal.arm64. Leaving an old abyssal.pck
   beside abyssal.arm64 makes Godot load old 1.30.0 data or crash.
 - KEEP your existing ports/abyssal/conf/ (saves) and ports/abyssal/pack/deep.abyss -
   existing saves and converted packs remain 100% compatible!

STEP 1 - Put this package on the SD card
 muOS:   copy "Abyssal.sh", "Abyssal Setup.sh", "Abyssal Setup Native.sh" -> [SD]/ROMS/Ports/
         copy folder "abyssal"                                             -> [SD]/ports/
   (On some muOS setups: /mnt/mmc/ROMS/Ports and /mnt/mmc/ports. Use the SD where your other ports are.)
 Knulli: .sh files -> roms/ports/ ,  folder abyssal -> roms/ports/abyssal

STEP 2 - Convert your .jar into deep.abyss (on a PC, one time)
 Windows (easiest - no software to install):
  1. Download abyssal-engine-1.33.0-windows.zip from:
       https://github.com/TheWWWorm/abyssal/releases
     and extract it (e.g. to your Desktop).
  2. Open the extracted "AbyssalEngine" folder.
  3. Copy your own DEEP 3D .jar file into that folder and rename it to:  DEEP.jar  (no spaces).
  4. Hold Shift + Right-click on empty space inside that folder -> "Open PowerShell window here"
     (or "Open in Terminal").
  5. Copy & paste this one line and press Enter:
       .\importer\bin\windows\node.exe .\importer\import.js .\DEEP.jar .\deep.abyss
  6. Wait 30-60 seconds until it finishes and prints ".\deep.abyss".
     You now have a "deep.abyss" file right inside that folder!

 Linux x86-64:
   ./importer/bin/linux/node ./importer/import.js ./DEEP.jar ./deep.abyss
 macOS (Apple Silicon):
   ./Abyssal.app/Contents/Resources/importer/bin/macos-arm64/node ./Abyssal.app/Contents/Resources/importer/import.js ./DEEP.jar ./deep.abyss

 Copy deep.abyss into your handheld SD card's  abyssal/pack/  folder:
   - Anbernic Stock OS MOD:  Roms/PORTS/abyssal/pack/deep.abyss
   - muOS:                   [SD]/ports/abyssal/pack/deep.abyss
   - Knulli:                 roms/ports/abyssal/pack/deep.abyss
 (Converting directly on the handheld from a .jar is slow and can crash on 1 GB RAM devices.)
 Never share or redistribute your .jar or deep.abyss file.

STEP 3 - Import deep.abyss on your handheld (one time)
 1. Boot the handheld -> Ports -> launch "Abyssal Setup" (or "Abyssal Setup Native", which
    has improved D-pad dropdowns, chart navigation, and radio text scrolling in 1.31.0).
    In "Abyssal Setup": D-pad = arrows, A = Enter / select, B = Esc / back.
 2. On the title screen, select "Choose JAR / content pack..." and press A.
 3. The file browser opens inside abyssal/. Highlight the "pack" folder and press A.
 4. Highlight "deep.abyss" and press A.
 5. Wait 10-30 seconds for "Installing local content..." to finish. Do not power off.
 6. Once the main menu appears, open Settings and set:
      Controls -> Steering -> "Left/right keys and stick" = Always turn   (IMPORTANT)
      Graphics -> Preset = Classic or Low
      Graphics -> Engine trails = Off (recommended for FPS in 1.31.0+)
      Display  -> Resolution lower (e.g. 480p) if slow; Show FPS on to check.
      Audio    -> Dialogue volume: 655 English voice lines + M.A.I. flight commentary play by default; set to 0% to mute.
 7. Quit via pause menu, or Select+Start. Next time just launch "Abyssal" directly!

WHICH LAUNCHER SHOULD I OPEN?
 All three .sh scripts launch the EXACT same game and share the same saves (abyssal/conf/).
 The only difference is how your buttons are mapped:
  - Abyssal.sh              -> Normal gameplay (flight controls via abyssal_dpad.gptk or
                               abyssal_sticks.gptk, selected by abyssal/profile.txt).
  - Abyssal Setup.sh        -> Menus & first-time import (maps D-pad to real arrow keys via
                               abyssal_menu.gptk so sliders and file dialogs work).
  - Abyssal Setup Native.sh -> Same as Setup, but with NO key remapping (abyssal_native.gptk
                               is empty; Godot reads the gamepad directly while Select+Start
                               still quits). Use this if Abyssal Setup scrolls too fast or
                               double-registers buttons.

STEP 4 - Play
 Ports -> "Abyssal"  (flight layout)
   D-pad Up/Down  pitch      D-pad Left/Right  turn
   A fire / select           B pause / back
   X switch weapon           Y dock / gate
   L1 slower  R1 faster      L2 boost   R2 autopilot to objective
   Start map                 Select+Start quit
 3D Cockpit view (new in 1.33.0): choose Cockpit in the Pause menu -> Camera
 (or press D-pad Left = C in the "sticks" profile). Use Chase view if FPS dips.
 If a menu needs left/right sliders, quit and open "Abyssal Setup" or "Abyssal Setup Native" instead.

TROUBLESHOOTING
 - Still shows 1.30.0 or crashes right after updating: delete leftover ports/abyssal/abyssal.pck
   (and libabyssal_accel.linux.arm64.so) from your SD card.
 - "GLIBC_2.34 not found" in abyssal/log.txt: your firmware's glibc is older than 2.34
   (common on RK3326 ArkOS [2.30] and TrimUI Stock/CrossMix [2.33]). Switch to a glibc 2.34+
   CFW (Knulli / muOS / ROCKNIX) or replace abyssal/abyssal.arm64 with upstream Abyssal 1.30.0.
 - Menu selection moves too fast: try "Abyssal Setup Native" (game reads the pad directly;
   improved in 1.31.0). If nothing responds, use "Abyssal Setup" and tap the D-pad briefly.
 - "Can't get a valid initial EGL display" / "video drivers do not support OpenGL ES 3.0":
   edit abyssal/weston_mode.txt (any text editor on PC). Put another mode on the FIRST line.
   Options are listed inside that file. Try them one by one.
 - "engine missing": abyssal.arm64 is not in ports/abyssal/.
 - Black screen then back to menu: open ports/abyssal/log.txt. Send it to whoever helps you.
   Things to try (edit the last command in the .sh file):
     * change  --rendering-driver opengl3_es  to  opengl3
     * change  "drm gl kiosk system"  to  "drm gl kiosk"
 - Weston error: connect Wi-Fi, open PortMaster, install runtime "weston_pkg_0.2", try again.
 - Buttons act twice: the game is also seeing the gamepad. Tell me and I will add a workaround.
 - Slow: Graphics preset Classic, Engine trails Off, 3D resolution 50-70%.
 - Game quits when you import: out of RAM. Make the .abyss pack on the PC (step 2).


COPYRIGHT & LEGAL DISCLAIMER
 - Deep 3D: Submarine Odyssey (and all original game assets, text, graphics, models, and audio)
   is copyright Fishlabs (Deep Silver FISHLABS / PLAION). All rights belong to their respective owners.
 - NO copyrighted game data (.jar or converted .abyss packs) is included, hosted, or linked here.
 - Bring Your Own Game (BYOG): you must legally obtain and supply your own copy of the game .jar
   to generate a private deep.abyss pack for personal use. Do not share or redistribute it.
 - The Abyssal engine by TheWWWorm is licensed under Apache-2.0 (see abyssal/LICENSE.md and
   abyssal/THIRD_PARTY_NOTICES.md). Launcher scripts and docs here are MIT-licensed.
 - Not affiliated with Fishlabs, Anbernic, PortMaster, or TheWWWorm.

CREDITS
 Port by ROARPTHEGREAT - https://github.com/ROARPTHEGREAT
 Engine: Abyssal by TheWWWorm - https://github.com/TheWWWorm/abyssal
 Original game: Deep 3D: Submarine Odyssey by Fishlabs
 Also: PortMaster, Westonpack (binarycounter), StockOS MOD (cbepx-me, kai4man), muOS.
