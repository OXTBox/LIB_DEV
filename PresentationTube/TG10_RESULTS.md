# tg-10: the first pages followed from a fresh download, 23 Dec 2026 (Opus)

How: all 58 public repos cloned without a login; Windows copy made with Git for Windows in `C:\tg10_fresh`. In the test copies this PC's projects
address was swapped for one that does not exist. The log of the engine's own file search shows nothing taken from outside the test folder (some games also have a search of
their own, not logged). The .exe runs did use this PC's real Documents folder. Games ran as real .exe files, six seconds each, and took a picture of
their own window. Libraries and stacks ran in OXT-Beyond's hidden Linux engine; that is not the Windows IDE a stranger uses.

## To fix (nothing published was changed)
1. **LIB_CITY/CityEditor.exe reads the owner's own projects folder** (built 29 Nov, before the launcher fix of 30 Nov). On another PC it cannot find its scripts.
   A renamed copy of today's LIB_SCREENS/games/GameList.exe works in its place (tried). ISSUES 0097.
2. **LIB_SCRIPTBLOCKS stops half-built**: ScriptBlocks.livecodescript line 86 multiplies true/false by 40 (error 594, both engines). ISSUES 0098.
3. **LIB_GENERICA is not public**, but LIB_SCRIPTBLOCKS (cannot be followed at all), LIB_BUILD and LIB_GAD (its old prototype) send people to it, and it has a draft page.
   Owner's decision.
4. **Nine games need more than the four projects**: Vector Toss, Photon Ball, Amazing Couple, Corridor Lab and Face show only a "not found" line; Dot Maze Lean has no
   walls; Meadow Marsh and Cone Probe 3D play without their powers / power bar; Dead Days draws boxes for people and houses (it needs LIB_EDITOR). Tried again with the
   extra parts the page now names: all nine play. Photon Ball and Vector Toss also look for LIB_DATA, and play without it. Draft of LIB_GAMES corrected.
5. **Scripts for the terminal break when cloned with Git for Windows** (line endings: `bash\r`): LIB_MCP's `tools/lcmcp` seen; every .sh is open to it.
   Cure: a `.gitattributes` line `*.sh text eol=lf` (and lcmcp). No repo looked at has one.
6. **get_everything.bat** works (54 projects, 50 s) but leaves out LIB_CONFIG, LIB_FACE, LIB_FONT, LIB_GIF, and uses raylib-xtalk's old address (GitHub still forwards it).
7. Long "not found" lines run off the right side of the game window, so the file name cannot be read whole.

## Corrected in the drafts (branch first-pages)
LIB_SCREENS (`Screens.ClearMenu` needs the card, else it does nothing), xtalk_py (Ubuntu needs `python3-venv`), LIB_GAMES (the extra parts, point 4).

## Page by page
- **Followed, works**: LIB_GAMES players (67 games opened with the four projects; 61 show a real game; Escape pauses, tried in Canyon and Rock Field), LIB_DEV players (the ... menu not clicked), LIB_BAT, LIB_VectorMap (both programs), LIB_BIT,
  LIB_CONFIG, LIB_DATA, LIB_GUI, LIB_INPUT, LIB_MAP, LIB_POWERBAR, LIB_RAYCAST, LIB_THEME, LIB_TRACE, LIB_UNICODE, LIB_USERS, LIB_FACE (library), LIB_MOCAP,
  LIB_GLOBALS, LIB_PORTS (the script lines), LIB_XTJSON (own script), LIB_COMFY developers step 2, LIB_SCREENS developers (after the correction).
- **Works past the missing step**: xtalk_py (`42`; three examples hidden, 0 script errors. The packages were put in another way, and the shown window was not opened).
- **Opened only, buttons not pressed**: Comfy Games, Menu Screen Maker, BitEditor, Energy Editor, face_studio, GAD_Battles, HOWTO, Ports, UnicodePicker, TTRPG_Studio,
  RTS_Demo, LIB_BUILD collector, XTJSON_Batch, Vibecode3D (Game.Select and Game.Play answered), LIB_AUDIO (no sound files), LIB_LOADING_SCREEN (loads), LIB_MENU (title made; no click).
- **Fails**: LIB_CITY (1), LIB_SCRIPTBLOCKS (2, 3).
- **Not fully followed**: LIB_TEST (play_report.py ran, but it read the owner's own record), raylib-xtalk (release zip downloads and unpacks, the .lce is inside; installing it needs the Extension Manager), LIB_MCP (server starts; ping needs the
  Windows IDE), LIB_SFX (needs Visual Studio), LIB_SHADERS (needs the extension), LIB_TTRPG (needs LM Studio), LIB_COMFY step 3 (ComfyUI), LIB_GIF recording, LIB_BVH step 3,
  LIB_FONT step 3, LIB_EDITOR players (Entities... not clicked), the "developers" Message Box lines of LIB_GAMES / LIB_DEV, LIB_ARRAY as one run (its parts work).
- **Reading only** (files named are there; words not judged): the rest.
- Not seen here: the Windows "not signed" warning (this copy was cloned, not downloaded by a browser), and a PC without raylib-xtalk, OXT-Beyond or Documents folders.

## Traces on this PC
The test plays wrote 32 lines into the owner's play_record.txt (23 Dec, 3:34 to 3:36 PM) and new last.state files (last level and time) for 16 games. Not removed. Next time: set the
games' Documents folder aside first. Test copies and pictures: C:\tg10_fresh (sheets: out/sheet0.png, out/sheet1.png); safe to delete.
