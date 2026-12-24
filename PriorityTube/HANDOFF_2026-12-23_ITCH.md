# START HERE: it-01, the two itch.io downloads (23 December 2026, night, Opus)

BUILT on branches, waits for the owner's try. Not merged, not pushed, nothing uploaded. Branch **itch-downloads** in LIB_PUBLIC, LIB_DEV, LIB_COMFY,
LIB_PORTS, LIB_SYSTEM and the bridge; **firefly-jar** in LIB_GAMES.

## The owner's answers (23 Dec)
The front window is our Game Browser, opened from a launcher script; it leads to games and tools. raylib's examples stay out (their page: https://xaction.itch.io/raylib-xtalk).
Second zip `raylib-xtalk-games-0.2.1.zip`, a page of its own with links to the others. The AI port: an option to turn on, and to change its number. He wants to see
how much can be made entirely from these programs. Ray closed raylib 6505 and 6506 (ISSUES 0084); the owner goes on posting bugs as we find them.

## What there is
- V:\itch_test: both zips and both unzipped folders, `xt.jpg` and `ray.jpg` (every game's picture).
- One .exe each: LIB_DEV's Script_Launcher.exe renamed. It opens the script of the same name beside it (LIB_PUBLIC/itch/launcher.livecodescript), which opens
  GAME_Browser.livecode with today's game_browser.livecodescript. Games, tools, the bench and Comfy Games are second copies of the same .exe (play, bench, tool, comfy).
- Game Browser: TOOLS from browser_tools.txt, AI port (8771, a game: +1), global gVibeKit = one-program mode.
- `python3 -I LIB_PUBLIC/itch/make_itch.py vibecode3d|raylib --out /mnt/v/itch_test` builds from git (main; `--ref itch-downloads` until merged).
- `python3 -I LIB_PUBLIC/itch/sweep.py FOLDER play|bench|tool` starts everything as the real .exe. 23 Dec: 63 of 63 games in both, 6 of 6 tools (tools tried in the
  Vibecode3D zip only), 0 script errors. At most 6 at once: with 8 and leftovers of its own the last third failed. It writes into the owner's Documents: copy
  `My Games/Vibecode3D` first and put it back after.
- Firefly Jar: written, started, played and photographed only through the port. In V:\itch_test\Vibecode3D-0.9 and on LIB_GAMES firefly-jar; not in the zips.

## Not done
- The owner's own GAME_Browser.livecode / .exe still hold the older script: build once more (LIB_DEV/README.md) to get the tools there.
- Double-clicked inside the zip, the .exe says "nothing named Vibecode3D beside it"; "Extract all" would need a new build of Script_Launcher.
- Not tried: a PC without raylib-xtalk's Visual C++ runtime, a PC that is not this one, "Make a new one" in the zip, the tools in the raylib zip.
- The AI port writes its password file and error log in C:\LIB_MCP, also on a stranger's PC.
- The itch.io pages: texts and picked pictures (tg-16).

Next in the tube: fa-01 LIB_FACE in Python, em-01 the Energy Editor in Python.
