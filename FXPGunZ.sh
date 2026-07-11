#!/bin/bash

GAME_DIR="$HOME/.local/share/Steam/steamapps/compatdata/<YOUR_COMPATDATA_ID>/pfx/drive_c/Program Files (x86)/FxpGunZ"

export WINEPREFIX="$HOME/.local/share/Steam/steamapps/compatdata/<YOUR_COMPATDATA_ID>/pfx"
export WINEDLLOVERRIDES="d3d9=n,b"

cd "$GAME_DIR" || exit 1

wine "C:\\Program Files (x86)\\FxpGunZ\\FxpGunz Launcher.exe"
