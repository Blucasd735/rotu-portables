#!/bin/bash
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

GAMEDIR="/$directory/ports/rotu"
mkdir -p "$GAMEDIR/config" "$GAMEDIR/cache/mesa" "$GAMEDIR/cache/progbin" "$GAMEDIR/gamedata"

export XDG_CACHE_HOME="$GAMEDIR/cache"
export MESA_SHADER_CACHE_DIR="$GAMEDIR/cache/mesa"
export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
export DISPLAY_WIDTH
export DISPLAY_HEIGHT

cd "$GAMEDIR"

find_rotu_assets() {
  for adir in "$GAMEDIR/disc/files" "$GAMEDIR/gamedata/files" "$GAMEDIR/gamedata" "$GAMEDIR/disc"; do
    if [ -f "$adir/IN2.INI" ] || [ -f "$adir/in2.ini" ] || [ -f "$adir/boot.hip" ] || [ -f "$adir/BOOT.HIP" ] || [ -f "$adir/font.hip" ] || [ -f "$adir/FONT.HIP" ]; then
      printf "%s" "$adir"
      return 0
    fi
  done
  return 1
}

if [ -z "${ROTU_ASSETS:-}" ]; then
  ROTU_ASSETS="$(find_rotu_assets || true)"
  export ROTU_ASSETS
fi

if [ -z "${ROTU_ASSETS:-}" ]; then
  EXTRACT_BIN="$GAMEDIR/runtime/nxextract/rotu-extract"
  UI_BIN="$GAMEDIR/runtime/nxextract/nxextract-ui"
  if [ ! -f "$EXTRACT_BIN" ]; then
    pm_message "Missing game data in $GAMEDIR/gamedata and extractor not found."
    sleep 5
    pm_finish
    exit 1
  fi
  if [ ! -x "$EXTRACT_BIN" ]; then
    cp "$EXTRACT_BIN" /tmp/rotu-extract && chmod +x /tmp/rotu-extract && EXTRACT_BIN="/tmp/rotu-extract"
  fi
  if [ -f "$UI_BIN" ] && [ ! -x "$UI_BIN" ]; then
    cp "$UI_BIN" /tmp/rotu-nxextract-ui && chmod +x /tmp/rotu-nxextract-ui && UI_BIN="/tmp/rotu-nxextract-ui"
  fi

  if [ -f "$UI_BIN" ]; then
    "$EXTRACT_BIN" --game-dir "$GAMEDIR" --ui "$UI_BIN" --title "The Incredibles: Rise of the Underminer" --version "v1.0"
  else
    "$EXTRACT_BIN" --game-dir "$GAMEDIR" --title "The Incredibles: Rise of the Underminer" --version "v1.0"
  fi

  ROTU_ASSETS="$(find_rotu_assets || true)"
  export ROTU_ASSETS
  if [ -z "${ROTU_ASSETS:-}" ]; then
    pm_message "Extraction failed. Place GameCube .rvz/.iso (GIQE78/GIQX78/GIQY78/GIQJ8P) in gamedata/."
    sleep 5
    pm_finish
    exit 1
  fi
fi

BIN="$GAMEDIR/rotu"
if [ ! -x "$BIN" ]; then
  cp "$BIN" /tmp/rotu_r36s && chmod +x /tmp/rotu_r36s && BIN="/tmp/rotu_r36s"
fi

$GPTOKEYB "rotu" &
pm_platform_helper "$BIN"
"$BIN"
RET=$?

pm_finish
exit $RET
