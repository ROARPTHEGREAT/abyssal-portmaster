ABYSSAL (DEEP 3D) - PortMaster package for H700 / RK3326 / TrimUI handhelds
(see DEVICES.txt for which devices are expected to work)
=============================================================
STATUS: community / UNTESTED. I could not run it on a real RG34XXSP.
The engine author says PortMaster handhelds are not verified yet.
Expect to maybe need small fixes. Check abyssal/log.txt if it fails.

YOU NEED
 1. RG34XXSP running muOS (or Knulli), with PortMaster installed.
 2. Wi-Fi on the device ONCE (PortMaster downloads "Weston" runtime).
 3. Your OWN copy of the game: DEEP 3D Submarine Odyssey .jar (Sony Ericsson 1.0.8 is best).
 4. The engine ARM64 download:
    https://github.com/TheWWWorm/abyssal/releases  ->  file ending  -linux-arm64.tar.gz
 5. A PC to prepare the game pack (the handheld is slow/low on RAM for converting).

ANBERNIC STOCK OS MOD (cbepx-me) USERS - READ THIS FIRST
 - Your firmware must be StockOS MOD v3.9.8 or newer (PortMaster patch included), and
   PortMaster must be installed and opened once (Wi-Fi on).
 - Look at how an existing port is stored on your game card (TF2): the "xxx.sh" file and the
   game's folder sit side by side in the same Ports folder (often Roms/PORTS).
   Put "Abyssal.sh", "Abyssal Setup.sh" and the "abyssal" folder in THAT same place.
   The launchers find the "abyssal" folder next to themselves, so any location works.
 - Refresh the game list (or reboot) so "Abyssal" shows under Ports.

STEP 1 - Put this package on the SD card
 muOS:   copy  "Abyssal.sh" and "Abyssal Setup.sh"  ->  [SD]/ROMS/Ports/
         copy folder  "abyssal"                       ->  [SD]/ports/
   (On some muOS setups: /mnt/mmc/ROMS/Ports and /mnt/mmc/ports. Use the SD where your other ports are.)
 Knulli: .sh files -> roms/ports/ ,  folder abyssal -> roms/ports/abyssal

STEP 2 - Add the engine (on PC)
 Unpack the -linux-arm64.tar.gz. Open the AbyssalEngine folder.
 Copy EVERYTHING inside it (abyssal.arm64, .pck if present, importer folder, etc.)
 into  ports/abyssal/   so that  ports/abyssal/abyssal.arm64  exists.

STEP 3 - Make the game pack (on PC, one time)
 Use the PC package of the same release (Windows/Linux/Mac), unzip it, then run:
   Windows PowerShell:  .\importer\bin\windows\node.exe .\importer\import.js "C:\path\DEEP.jar" "C:\path\deep.abyss"
   Linux x86-64:        ./importer/bin/linux/node importer/import.js "/path/DEEP.jar" "/path/deep.abyss"
 Copy deep.abyss into  ports/abyssal/pack/   (or copy the .jar there instead and let the device convert; slow, may crash).
 Never share the .jar or .abyss with anyone.

STEP 4 - First run (setup)
 Boot the handheld -> Ports -> "Abyssal Setup".
 In this mode the D-pad = arrows, A = Enter, B = Esc.
 - Choose your pack/JAR when asked (browse to ports/abyssal/pack). Wait until import finishes. Do not power off.
 - Settings:
     Controls -> Steering -> "Left/right keys and stick"  = Always turn   (IMPORTANT)
     Graphics -> Preset = Classic or Low
     Display  -> Resolution lower (e.g. 480p) if it is slow; Show FPS on to check.
 Quit via pause menu, or Select+Start.

STEP 5 - Play
 Ports -> "Abyssal"  (flight layout)
   D-pad Up/Down  pitch      D-pad Left/Right  turn
   A fire / select           B pause / back
   X switch weapon           Y dock / gate
   L1 slower  R1 faster      L2 boost   R2 autopilot to objective
   Start map                 Select+Start quit
 If a menu needs left/right sliders, quit and open "Abyssal Setup" instead.

TROUBLESHOOTING
 - Menu selection moves too fast: try "Abyssal Setup Native" (game reads the pad directly).
   If nothing responds there, go back to "Abyssal Setup" and tap the D-pad briefly instead of holding it.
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
 - Slow: Graphics preset Classic, 3D resolution 50-70%.
 - Game quits when you import: out of RAM. Make the .abyss pack on the PC (step 3).


CREDITS
 Port by ROARPTHEGREAT - https://github.com/ROARPTHEGREAT
 Engine: Abyssal by TheWWWorm - https://github.com/TheWWWorm/abyssal
 Original game: Deep 3D: Submarine Odyssey by Fishlabs
 Also: PortMaster, Westonpack (binarycounter), StockOS MOD (cbepx-me, kai4man), muOS.
