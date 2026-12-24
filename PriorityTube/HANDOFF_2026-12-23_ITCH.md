# START HERE: it-01, the two itch.io downloads (23 December 2026, night, Opus)

BUILT on branches, waits for the owner's try. Not merged, not pushed, nothing uploaded. Branch **itch-downloads** in LIB_PUBLIC, LIB_DEV, LIB_COMFY,
LIB_PORTS, LIB_SYSTEM and the bridge, LIB_GAMES, LIB_BIT, LIB_EDITOR and Vibecode3D.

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
- `python3 -I LIB_PUBLIC/itch/sweep.py FOLDER play|bench|tool` starts everything as the real .exe. 23 Dec: 63 of 63 games in both, the tools in both, 0 script errors. At most 6 at once: with 8 and leftovers of its own the last third failed. It writes into the owner's Documents: copy
  `My Games/Vibecode3D` first and put it back after.
- Firefly Jar: written, started, played and photographed only through the port. In both zips since the evening (the owner missed it in the raylib one).

## The owner's first try (23 Dec, evening): asked and done
- The November window is out of the downloads and removed from Vibecode3D/livecode (two copies of one file; git keeps them). `...647PM.livecodescript` is the engine's source: it stays.
- Game Browser: no Feedback / Submit; the details are the whole right side; 34 pixels taller with "Right Click or Enter to Run Selected"; Enter and Return run the
  selected line from anywhere; it follows the window's size. In the script (GB.Layout, GB.Place), so the build and the launcher both get it.
- A saved game is listed only if its own game is here: My_ComfyPhoton... (its base is a Comfy game) is not listed. RockFieldCrates is (next section).
- BitEditor: menu words white on dark in OXT-Beyond, dark on light in LiveCode (Ed.MenuInk); rebuilt.

## LIB_DATA carries the shared data (23 Dec, night, the owner's word)
- iGame3D XT's Data (Levels, Models, Scripts, Text) is copied loose into LIB_DATA, as if LIB_DATA were called "Data"; the makers (v3d_props, v3d_buildings,
  v3d_figures) into LIB_DATA/Tools: the crates come from there, not from XT's Data. `LIB_DATA/tests/same_as_xt.py` (`--copy`) keeps the copies equal.
- Looked for in LIB_DATA/Tools first: the Game Player, the raylib engine, Dead Days, Meadow Marsh. The downloads had no makers before, so those two games drew
  plain boxes there.
- The raylib bench plays a game saved in the Game Player, with its shapes (xbSavedShapes); its glow effects and marker looks stay the Game Player's.
- Both folders and zips in V:\itch_test have this (checked in the Entity Editor's Shape tab there: Made models lists its groups).
- Windows: every program start waited 10.0 s that night, also inside cmd.exe; the WSL folders themselves answered in 0.01 s. Cause not found; the owner saw Windows' network access question waiting, sometimes behind other windows. Test from the same
  folder each time: a new copy of a program that opens a port makes Windows ask again.
- The release plan is LIB_DEV/PresentationTube (PLAN.md); it stays there (owner).

## Not done
- After the window X on a raylib bench the program once had not ended after 20 s on a busy PC: look again.
- LIB_DEV/livecode/GAME_Browser.livecode is rebuilt; the owner's GAME_Browser.exe on the desk still holds the older script: save it as a standalone once more.
- Double-clicked inside the zip, the .exe says "nothing named Vibecode3D beside it"; "Extract all" would need a new build of Script_Launcher.
- Not tried: a PC without raylib-xtalk's Visual C++ runtime, a PC that is not this one, "Make a new one" in the zip.
- The AI port writes its password file and error log in C:\LIB_MCP, also on a stranger's PC.
- The itch.io pages: texts and picked pictures (tg-16).

Next in the tube: fa-01 LIB_FACE in Python, em-01 the Energy Editor in Python.
