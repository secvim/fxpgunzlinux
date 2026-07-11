## Launch Script

This repository includes `FXPGunZ.sh`, a convenience launcher that:

- Uses your Steam Proton Wine prefix
- Launches the FxpGunZ Launcher
- Applies the required Wine environment variables
- Enables DXVK shader caching
- Reduces Wine debug output
- Waits for the game to start before continuing

### Before using the script

You **must** edit the script to match your installation.

Update the following variables:

```bash
GAME_DIR="$HOME/.local/share/Steam/steamapps/compatdata/<YOUR_COMPATDATA_ID>/pfx/drive_c/Program Files (x86)/FxpGunZ"

export WINEPREFIX="$HOME/.local/share/Steam/steamapps/compatdata/<YOUR_COMPATDATA_ID>/pfx"
```

Replace `<YOUR_COMPATDATA_ID>` with the ID of your Steam Proton prefix.

If your game is installed somewhere else, update `GAME_DIR` to point to your FxpGunZ installation.

### Finding the correct Proton prefix

Your Proton prefixes are located in:

```text
~/.local/share/Steam/steamapps/compatdata/
```

If you're unsure which one contains FxpGunZ, run:

```bash
find ~/.local/share/Steam/steamapps/compatdata \
-type d \
-name FxpGunZ
```

The command will return the directory containing your installation. Use that path to update both `GAME_DIR` and `WINEPREFIX`.

### Make the script executable

```bash
chmod +x FXPGunZ.sh
```

### Launch the game

```bash
./FXPGunZ.sh
```

Once configured, the script will launch FxpGunZ using your Steam Proton Wine prefix with the required environment variables already applied.
