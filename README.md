# Wind Katana

Fabric mod for **Minecraft 1.18.2**, built for **Java 17**.

## Build manually

GitHub Actions automation is intentionally not included. Build the project on your own computer.

### Windows
1. Install a 64-bit JDK 17.
2. Extract this ZIP.
3. Double-click `build.bat` (or run it from Command Prompt).

### Linux / macOS
1. Install a 64-bit JDK 17 and `curl`/`unzip`.
2. From this folder run:

   ```bash
   chmod +x build.sh
   ./build.sh
   ```

The build script downloads Gradle 8.1.1 into `.gradle-dist/` on the first run, then builds the mod. You do not need to install Gradle globally.

The output JAR is created in `build/libs/`.

## Controls

Use the Wind Katana in your main hand:
- Hold left mouse button for 2 seconds, then release: charged slash.
- Shift + left mouse button: launch and dash attack.
- `G`: wind tornado.
- `H`: wind blast.

The mod must be installed on both client and server for multiplayer use.

## Requirements
- Minecraft 1.18.2
- Fabric Loader 0.14.25 or newer
- Fabric API 0.77.0+1.18.2
- Java 17

This is a Fabric mod, not a Paper/Spigot plugin.
