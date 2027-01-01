<div align="center">

**English** · [Español](README.es.md) · [Русский](README.ru.md)

`Project Zomboid B42.23+` · `v0.1.0` · [Changes](CHANGELOG.md) · `CC0`

</div>

# LX Bandits Vehicles: split-screen and gamepads

Split-screen (splitscreen, local co-op) patch for [Bandits Vehicles](https://steamcommunity.com/sharedfiles/filedetails/?id=3844209065), on Project Zomboid Build 42: 1 to 4 players, one PC, a controller each.

Bandits Vehicles is made for one player per PC. In split-screen the cars near the second player vanished or never came back, both players were chased along one mixed-up route, and the shots were drawn on the wrong half of the screen.

> [!NOTE]
> **Early version.** So far tested outside the game, with 1, 2, 3 and 4 players. If something fails, tell me what the car was doing and which player it was after.

## What it does

- **Everybody gets chased properly.** Each player has their own route, so a car follows the one it is after and not a mix of both.
- **Cars near player 2 do not vanish.** The edge of the map is measured on the map of whoever is next to the car, and a car that left can come back near any player.
- **They do not dither.** A crew sticks to whoever it is chasing, unless somebody else is much closer. The gunner too.
- **They keep going if player 1 dies.** The closest living player takes over.
- **Each player has their own wait between attacks.** If you travel together, one attack counts for both.
- **Shots on every screen.** Each player nearby sees them on their own part, with their own zoom. This covers all Bandits, on foot too.
- **Controllers.** The mod has no controls to learn. Its test menu, which shows in debug mode, now opens well with a controller: the car appears ahead of you, not on top of you.
- **A quiet log.** The original writes down everything bandits decide. Now it only does if you ask for it, in **Options**, **MODS**.
- **Nothing of Bandits Vehicles is redistributed.** Its files are read from your installed copy and patched in memory. If an update changes a snippet, that patch is skipped and you are told on screen when the game starts.

## Installation

**Needs:** [Bandits Vehicles](https://steamcommunity.com/sharedfiles/filedetails/?id=3844209065), [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204), [ZombieBuddy](https://steamcommunity.com/sharedfiles/filedetails/?id=3619862853) and [LX Bandits Split](https://steamcommunity.com/sharedfiles/filedetails/?id=3831311369).

1. Copy the folder to `C:\Users\<you>\Zomboid\mods\` (Linux: `~/Zomboid/mods/`, macOS: `~/Library/Application Support/Zomboid/mods/`).
2. Under **Mods** in the main menu, enable them all and keep this one after Bandits Vehicles. Saves keep their own list: change it there too.
3. The first time, ZombieBuddy asks whether it can load the Java part of this mod. Say yes: without it, cars only chase player 1 properly, and a notice on screen says so.

Made for Bandits Vehicles 1.0.0. Works on existing saves.

## Known limits

- On an online server everything stays as in the original.
- If you play alone it changes very little: only the log, the texts and the test menu.
- With Project Viewpoint in 3D, shots are drawn by Bandits Vehicles as always.

## License

CC0 1.0, public domain, for this mod's code. Bandits Vehicles belongs to its author and states no license: ask them before using its files.
