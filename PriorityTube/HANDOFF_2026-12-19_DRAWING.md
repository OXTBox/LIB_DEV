# HANDOFF 19 Dec 2026, third (Opus): drawing scripts apart from the game, Bat Duel first

Branch `drawing-scripts` in LIB_ig3d, xt3D_Raylib_Livecode_Bridge, LIB_DEV, LIB_EDITOR, LIB_GAMES, LIB_CONFIG, LIB_PUBLIC, LIB_SYSTEM, checked
out in the real folders. Merge them together. `shape-tab` is merged (19 Dec, his word). NOTHING of 19 Dec is pushed: click-to-pick, shape-tab, this.

## The owner's words
- The path: "I'd prefer Data/Scripts/Wireframe/Kind_Name/shape_name_001.txt I think. On one hand I like clear order of files, on the other
  hand AI might be the only eyes that see the file directory at all so it's overkill. *shrug*"
- "yes bat duel is a good test", "yes merge".

## What is there (how it works: LIB_EDITOR/entity_editor/README.md, "Drawing scripts")
- `Mesh.Drawn(pKind, w, h, d)` (contract, section 3). The game gives the size its rules use, the script draws in it. Bat Duel looks as before.
- The Game Player: `Player.ShapeLoad` (the user's over the game's, any game), `Player.SaveGame`, `Player.SaveGameAs`, `Player.AskName`.
- LIB_CONFIG: `Config.GamesFolder / SavedGames / BaseGame`. Launcher and GAME_Browser open and list saved games; `... > Saved games` in the window.
  GAME_Browser.livecode holds a script built 18 Nov: it lists them only after tools/build_game_browser.lc is run again (not done).

## Decided by me, to tell or ask him
- THE FOLDER: Documents/My Games/Vibecode3D/Games/<Game>/, beside the settings. His words of 18 Nov (LIB_PUBLIC/install/LAYOUT.md): saves in
  Documents/My Games/<Game>/, game edits in Documents/Vibecode3D/Data/Games/. Asked 19 Dec; one function to change: Config.GamesFolder.
- A saved script, or any file put in that folder, now runs at every start. Never text from the settings file.
- A saved game holds no copy of the script, only which game it is made from: it gets that game's fixes. Changing the RULES of a copy
  needs a copy of the script: not there.
- The user's files are in Documents, not in the game's folder (LIB_GAMES is public, an install is read-only).
- Own scripts wait for Save game; effects, models and simple shapes are kept at once, also on the first game when one then saves as another.

## Not done, not known
- Not seen in a real window: the two menu lines, the name field, the lock of the Shape tab.
- Only Bat Duel has drawing scripts. Python window: Bat Duel plays, no script errors (19 Dec); saving not tried there. xRay not run; the xt3d bench has its own player, without overrides. The installed launcher (V:) does not list saved games; V: not refreshed.
- No way to rename, delete or pick an older number in the window. A script that never ends hangs the game, once saved at every start:
  delete its file.

## Tests
LIB_EDITOR/tests/drawing_scripts_headless.txt; entity_editor_headless.txt (the notes on saving); the rest as in HANDOFF_2026-12-19_SHAPE.md.
