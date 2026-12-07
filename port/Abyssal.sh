#!/bin/bash
# Abyssal (play) - PortMaster launcher (best-effort, UNTESTED on real hardware)
XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

# Find the abyssal folder: next to this script first (works on StockOS MOD, muOS, Knulli...)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -d "$SCRIPT_DIR/abyssal" ]; then GAMEDIR="$SCRIPT_DIR/abyssal"
elif [ -d "/$directory/ports/abyssal" ]; then GAMEDIR="/$directory/ports/abyssal"
else GAMEDIR="$SCRIPT_DIR/abyssal"; fi
CONFDIR="$GAMEDIR/conf/"
GAME_BIN="abyssal.arm64"
# Button layout: "dpad" (default, safe everywhere), "sticks" (needs right analog stick), or "auto".
PROFILE="dpad"
if [ -f "$GAMEDIR/profile.txt" ]; then
  PROFILE="$(grep -v '^#' "$GAMEDIR/profile.txt" | head -n1 | tr -d ' \r')"
fi
if [ "$PROFILE" = "auto" ]; then
  if [ "${ANALOG_STICKS:-0}" -ge 2 ] 2>/dev/null; then PROFILE="sticks"; else PROFILE="dpad"; fi
fi
GPTK_FILE="abyssal_${PROFILE}.gptk"
[ -f "$GAMEDIR/$GPTK_FILE" ] || GPTK_FILE="abyssal_dpad.gptk"
echo "Device: ${DEVICE_NAME:-?} ${DISPLAY_WIDTH}x${DISPLAY_HEIGHT} sticks=${ANALOG_STICKS:-?} profile=$PROFILE"

mkdir -p "$CONFDIR"
cd "$GAMEDIR" || exit 1
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1

# ---- this engine build is 64-bit ARM only ----
if [ "$(uname -m)" != "aarch64" ]; then
  echo "Not an aarch64 device ($(uname -m)); this port cannot run here."
  command -v pm_message >/dev/null 2>&1 && pm_message "This port needs a 64-bit ARM device."
  sleep 6; pm_finish 2>/dev/null; exit 1
fi

# ---- sanity check: did the user copy the engine in? ----
if [ ! -f "$GAMEDIR/$GAME_BIN" ]; then
  MSG="Abyssal engine missing. Copy the contents of AbyssalEngine (linux-arm64 release) into ports/abyssal/ . See README."
  echo "$MSG"
  command -v pm_message >/dev/null 2>&1 && pm_message "$MSG"
  sleep 8
  pm_finish 2>/dev/null
  exit 1
fi
chmod +x "$GAMEDIR/$GAME_BIN"
[ -d "$GAMEDIR/importer/bin/linux-arm64" ] && chmod -R +x "$GAMEDIR/importer/bin/linux-arm64" 2>/dev/null

# ---- Weston (Wayland compositor) runtime: Godot 4 has no direct KMS/DRM output ----
weston_dir=/tmp/weston
$ESUDO mkdir -p "${weston_dir}"
weston_runtime="weston_pkg_0.2"
if [ ! -f "$controlfolder/libs/${weston_runtime}.squashfs" ]; then
  if [ ! -f "$controlfolder/harbourmaster" ]; then
    pm_message "This port needs the Weston runtime. Install it from PortMaster (needs Wi-Fi)." 2>/dev/null
    exit 1
  fi
  $ESUDO $controlfolder/harbourmaster --quiet --no-check runtime_check "${weston_runtime}.squashfs"
fi
if [[ "$PM_CAN_MOUNT" != "N" ]]; then
  $ESUDO umount "${weston_dir}" 2>/dev/null
fi
$ESUDO mount "$controlfolder/libs/${weston_runtime}.squashfs" "${weston_dir}"

# ---- environment ----
export XDG_DATA_HOME="$CONFDIR"      # saves + imported game content stay inside the port folder
export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"

# ---- start button->keyboard mapper ----
$GPTOKEYB "$GAME_BIN" -c "$GAMEDIR/$GPTK_FILE" &

pm_platform_helper "$GAMEDIR/$GAME_BIN" >/dev/null 2>&1

# ---- run the game inside Weston ----
# The Weston mode is read from weston_mode.txt (edit that file to try other modes).
WESTON_MODE="headless noop kiosk crusty_x11egl"
if [ -f "$GAMEDIR/weston_mode.txt" ]; then
  WESTON_MODE="$(grep -v '^#' "$GAMEDIR/weston_mode.txt" | head -n1)"
fi
echo "Weston mode: $WESTON_MODE"
# (WESTON_MODE is intentionally unquoted so it splits into words)
$ESUDO env $weston_dir/westonwrap.sh $WESTON_MODE \
  XDG_DATA_HOME="$CONFDIR" \
  "$GAMEDIR/$GAME_BIN" --rendering-driver opengl3_es --audio-driver ALSA \
  --resolution ${DISPLAY_WIDTH:-720}x${DISPLAY_HEIGHT:-480} -f

# ---- cleanup ----
if [[ "$PM_CAN_MOUNT" != "N" ]]; then
  $ESUDO umount "${weston_dir}" 2>/dev/null
fi
pm_finish
