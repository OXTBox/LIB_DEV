# ENGINE TABLE: what runs where (tg-01)

Written by `tools/engine_table.py` on 23 Dec 2026 03:12 from the runs below; measured again with `tools/RUN.md`.
Every run is hidden (no window on the screen). Each later TOP GOAL step names its rows here.

## What each column really ran

| Column | Engine and host | Proves | Does not prove | Measured |
|---|---|---|---|---|
| **XT engine** | the Vibecode3D source + the contract names (LIB_ig3d contract_calls, contract_aliases) in memory, its own game.update / game.render, on the OXT-Beyond Linux engine, no screen | the game plays its frames on the xTalk engine | the Game Player's own setup; the look; speed on a real screen | 22 Dec 2026 01:43 |
| **Game Player** | the Game Player as he plays it (GL.Open: the generated engine library + game_player.livecodescript, loading screen, pause menu), in the Python window, hidden (tools/play_xt.py) | the game starts and plays in the real player setup, menus included | speed; LiveCode's own drawing | 22 Dec 2026 18:41 |
| **xRay rules** | the generated xRay engine (vibe_engine_xt3d) on the OXT-Beyond Linux engine, raylib left out (as OXT-BEYOND t60b) | the game and the xRay engine's scene building run | anything raylib does (the drawing, the DLL) | 22 Dec 2026 01:50 |
| **Python** | xtalk_py: the game through the xt3d test bench host, drawn by Python's raylib 6.2 (tools/games_survey.py) | the xTalk runs in Python and raylib draws it; fps | the LiveCode + xt3d.dll path | 22 Dec 2026 18:17 |

The real xRay (LiveCode + xt3d.dll on Windows) cannot run hidden from here: it needs the IDE. That is tg-04 (the owner plays three in a window).
Speeds: runs went several at a time, so the numbers in the games table are NOT speeds; see "Re-timed one at a time".

## Games (67)

XT engine and xRay rules: script ms a frame, no screen. Python: frames a second with raylib drawing. All taken 3-4 at a time: not speeds.

| | XT engine | Game Player (Python window) | xRay rules | Python (xt3d bench) |
|---|---|---|---|---|
| **all** | ok 65, error 2 | ok 65, error 2 | ok 65, error 2 | ok 65, error 2 |
| Amazing_Couple | ok 28 ms | ok | ok 4 ms | ok 8.2 fps |
| Antack | ok 4 ms | ok | ok 1 ms | ok 10.5 fps |
| AntackFresh | ok 4 ms | ok | ok 1 ms | ok 10.8 fps |
| BankShotBounce | ok 14 ms | ok | ok 3 ms | ok 7.6 fps |
| BatDuel | ok 4 ms | ok | ok 1 ms | ok 8.4 fps |
| BigBallOfVectors | ok 14 ms | ok | ok 2 ms | ok 9.9 fps |
| BlockCityHustle | ok 30 ms | ok | ok 4 ms | ok 8.8 fps |
| BounceRally | ok 21 ms | ok | ok 4 ms | ok 9.1 fps |
| Canyon | ok 11 ms | ok | ok 2 ms | ok 9.7 fps |
| CityShield | ok 10 ms | ok | ok 2 ms | ok 9.8 fps |
| CoastRoad | ok 19 ms | ok | ok 4 ms | ok 9.5 fps |
| ComfyPong1 | ok 7 ms | ok | ok 1 ms | ok 9.9 fps |
| ConeProbe3D | ok 15 ms | ok | ok 2 ms | ok 9.7 fps |
| CorridorLab | ok 7 ms | ok | ok 3 ms | ok 8.8 fps |
| CraterCrawler | ok 19 ms | ok | ok 5 ms | ok 9.5 fps |
| CrossTraffic | ok 9 ms | ok | ok 2 ms | ok 10.4 fps |
| DeadDays | ok 111 ms | ok | ok 19 ms | ok 6.7 fps |
| DeepDive | ok 12 ms | ok | ok 2 ms | ok 10.2 fps |
| DodgeTunnel | ok 11 ms | ok | ok 2 ms | ok 10.5 fps |
| DotMaze | ok 93 ms | ok | ok 14 ms | ok 7.6 fps |
| DotMazeLean | ok 24 ms | ok | ok 1 ms | ok 10.5 fps |
| EagleDive | ok 38 ms | ok | ok 5 ms | ok 8.6 fps |
| Face | ok 19 ms | ok | ok 1 ms | ok 10.5 fps |
| FareDash | ok 29 ms | ok | ok 3 ms | ok 9.5 fps |
| FloppyFlynn | ok 24 ms | ok | ok 5 ms | ok 9.3 fps |
| FuelLine | ok 18 ms | ok | ok 4 ms | ok 9.4 fps |
| GridSprint | ok 22 ms | ok | ok 6 ms | ok 8.6 fps |
| Hunter | ok 17 ms | ok | ok 3 ms | ok 9.3 fps |
| InterceptorRun | ok 30 ms | ok | ok 6 ms | ok 8.8 fps |
| JaiAlaiBlock | ok 16 ms | ok | ok 3 ms | ok 8.7 fps |
| LanternLadders | ok 20 ms | ok | ok 4 ms | ok 8.9 fps |
| LightTrailArena | ok 9 ms | ok | ok 2 ms | ok 8.4 fps |
| LongWorm | ok 5 ms | ok | ok 1 ms | ok 9.3 fps |
| MatrixLock | ok 9 ms | ok | ok 1 ms | ok 9.0 fps |
| MeadowMarsh | ok 125 ms | ok | ok 19 ms | ok 5.7 fps |
| NeonDriftWastes | ok 28 ms | ok | ok 5 ms | ok 9.1 fps |
| NineBall | ok 25 ms | ok | ok 4 ms | ok 7.8 fps |
| PhotonBall | ok 30 ms | ok | ok 7 ms | ok 6.6 fps |
| ProbeVsCone | ok 19 ms | ok | ok 4 ms | ok 9.0 fps |
| PromptAndGlazeMaze | ok 27 ms | ok | ok 1 ms | ok 9.8 fps |
| RampRider | ok 21 ms | ok | ok 5 ms | ok 8.3 fps |
| RockField | ok 5 ms | ok | ok 1 ms | ok 9.4 fps |
| ShaftDescent | ok 21 ms | ok | ok 4 ms | ok 8.5 fps |
| Simple_Test1 | ok 7 ms | ok | ok 1 ms | ok 9.5 fps |
| Simple_Test2 | ERROR 12 ms: frame 256: rawKeyDown line 290 (game) [error 89/77/449] hint: rawKeyD… | ERROR: rawKeyDown card "Play.Simple_Test2" of stack "Play Simple_Test2" XtEr… | ERROR 2 ms: frame 256: rawKeyDown line 290 (game) [error 89/77/449] hint: rawKeyD… | ERROR 9.3 fps: ["rawKeyDown", "card id 1002 of stack \"xt3dTestBenchLibMCP\"", "XtEr… |
| SkyRaiders | ok 20 ms | ok | ok 4 ms | ok 9.3 fps |
| SoftLanding | ok 13 ms | ok | ok 3 ms | ok 9.8 fps |
| SonnetArcade | ok 9 ms | ok | ok 3 ms | ok 8.1 fps |
| SonnetGlaze | ok 5 ms | ok | ok 2 ms | ok 9.5 fps |
| SonnetPassword | ok 12 ms | ok | ok 4 ms | ok 9.2 fps |
| SonnetRain | ok 5 ms | ok | ok 2 ms | ok 9.4 fps |
| SonnetRuntime | ok 12 ms | ok | ok 2 ms | ok 9.4 fps |
| SonnetSquad | ok 6 ms | ok | ok 2 ms | ok 9.7 fps |
| SquadBuggy | ok 28 ms | ok | ok 12 ms | ok 8.3 fps |
| StackDown | ok 2 ms | ok | ok 1 ms | ok 10.9 fps |
| TabletopRacers | ok 11 ms | ok | ok 5 ms | ok 9.8 fps |
| Thrmnlra | ok 0 ms | ok | ok 1 ms | ok 11.1 fps |
| TrenchRun | ok 7 ms | ok | ok 3 ms | ok 10.4 fps |
| VectorBlobApocalypse | ok 6 ms | ok | ok 1 ms | ok 10.9 fps |
| VectorPong3D | ok 1 ms | ok | ok 1 ms | ok 11.0 fps |
| VectorToss | ok 8 ms | ok | ok 5 ms | ok 8.0 fps |
| VineRun | ok 2 ms | ok | ok 1 ms | ok 10.8 fps |
| WallBreaker | ok 8 ms | ok | ok 4 ms | ok 10.2 fps |
| WreckRing | ok 4 ms | ok | ok 2 ms | ok 10.8 fps |
| demo | ERROR 4 ms: frame 256: rawKeyDown line 290 (game) [error 89/77/449] hint: rawKeyD… | ERROR: rawKeyDown card "Play.demo" of stack "Play demo" XtError: no such obj… | ERROR 2 ms: frame 256: rawKeyDown line 290 (game) [error 89/77/449] hint: rawKeyD… | ERROR 11.9 fps: ["rawKeyDown", "card id 1002 of stack \"xt3dTestBenchLibMCP\"", "XtEr… |
| uDead | ok 12 ms | ok | ok 10 ms | ok 11.7 fps |
| uDead_CullTest | ok 12 ms | ok | ok 10 ms | ok 12.9 fps |

### Re-timed one at a time (a quiet machine, 600 frames)

| Game | XT ms a frame (step + draw) | xRay rules ms a frame | Python fps (step / scene / draw ms) |
|---|---|---|---|
| DotMaze | 34.8 (2.4 + 32.4) | 14.8 | 24.8 (1.51 / 7.53 / 29.25) |
| MeadowMarsh | 47.6 (4.9 + 42.7) | 19.1 | 17.6 (4.92 / 9.25 / 40.56) |
| DeadDays | 40.4 (3.4 + 37.0) | 18.6 | 19.8 (2.42 / 10.24 / 35.75) |
| SquadBuggy | 16.1 (3.4 + 12.7) | 12.3 | 25.9 (3.08 / 4.1 / 29.22) |
| VectorToss | - | - | 23.7 (2.71 / 1.22 / 36.23) |
| BatDuel | - | - | 38.7 (0.25 / 0.71 / 22.65) |
| uDead | 12.0 (5.2 + 6.8) | 10.2 | 26.9 (6.04 / 3.04 / 25.94) |
| StackDown | 3.1 (0.4 + 2.6) | 1.3 | 44.4 (0.33 / 0.78 / 19.06) |
| BlockCityHustle | 11.9 (0.8 + 11.1) | 3.8 | 35.2 (0.61 / 2.13 / 23.59) |
| CorridorLab | - | - | 33.6 (3.12 / 0.25 / 19.68) |
| PhotonBall | - | - | 22.1 (3.9 / 1.45 / 37.8) |
| EagleDive | 13.7 (1.2 + 12.5) | 5.3 | - |

## Our apps (11)

| | XT (OXT-Beyond, no screen) | Python |
|---|---|---|
| Vibecode3D Library | ok | ok |
| Menu Screen Maker | ok | ok |
| Project Map | ok | ok |
| Priority Tube | ok | ok |
| Comfy Games | ok | ok |
| BitEditor | ok | ok |
| Entity Editor | ok | ok |
| Sound editor / AUDIO window | ok | ok |
| iGame3D XT | ok | ok |
| Sequential Runner | ok | ok |
| Energy Editor | ok | ok |

Notes:
- Vibecode3D Library, xt: binary Vibecode3D_Launcher.livecode (its script inside); environment is "command line", so VL.Root = V:/Program Files (x86)/Vibecode3D; stack Vibecode3D_Launcher card 1/1 (card id 1002) rect 94,98,10…
- Vibecode3D Library, python: read from today's stack (harvest_own_apps.py); stack Vibecode3D_Launcher: 1 cards, 9 controls on card card id 1002; buttons: Filter/Play/Folder/Verify; value("VL.Count()", stack "Vibecode3D_Launcher"…
- Menu Screen Maker, xt: stack Menu_Screen_Maker card 1/2 (Maker) rect 200,32,1520,682, 115 controls; buttons: Layers Tab Menu/Font Renderer Tab Menu/FileMenu/OverlayLoad/OverlayNone/OverlayConsole/SizeLess/SizeMore/Style_bo…
- Menu Screen Maker, python: read from today's stack (harvest_own_apps.py); stack Menu_Screen_Maker: 2 cards, 115 controls on card Maker; buttons: Layers Tab Menu/Font Renderer Tab Menu/FileMenu/OverlayLoad/OverlayNone/OverlayCo…
- Project Map, xt: opened from a copy in apps_work/project_map (laid out like ~/projects, as t39) so its records never touch the real LIB_LLMIN; stack ProjectMap card 1/1 (card id 1002) rect -10,89,1490,989, 380 contro…
- Project Map, python: read from today's stack (harvest_own_apps.py); stack ProjectMap: 1 cards, 380 controls on card card id 1002; buttons: HUD_Popup; the effective filename of stack "ProjectMap" = OXT-BEYOND/tests/engine…
- Priority Tube, xt: opened from a copy of PriorityTube.oxtstack in apps_work/priority_tube (as t40) so PRIORITY_ORDER.txt is written there, not in the real LIB_LLMIN; stack PriorityTube card 1/1 (card id 1002) rect 740,…
- Priority Tube, python: read from today's stack (harvest_own_apps.py); stack PriorityTube: 1 cards, 62 controls on card card id 1002; buttons: TubeMenu; the effective filename of stack "PriorityTube" = OXT-BEYOND/tests/engi…
- Comfy Games, xt: stack ComfyGames card 1/1 (card id 1002) rect 200,32,1160,632, 24 controls; buttons: Play/Folder/Verify/Refresh/SortStars/SortNewest/SortName/Star1/Star2/Star3/Star4/Star5/Make/Comfy/; CG.Count 37; C…
- Comfy Games, python: read from today's stack (harvest_own_apps.py); stack ComfyGames: 1 cards, 24 controls on card card id 1002; buttons: Play/Folder/Verify/Refresh/SortStars/SortNewest/SortName/Star1/Star2/Star3/Star4/S…
- BitEditor, xt: stack BitEditor card 1/1 (card id 1002) rect 60,60,1340,728, 721 controls; buttons: File/Edit/Bit/Grid/Mesh/Scene/Tiles/View/ToolFloor/ToolCeiling/ToolBlocks/HFromFloor/HFromCeiling/HExtrude/SDirNW/S…
- BitEditor, python: read from today's stack (harvest_own_apps.py); stack BitEditor: 1 cards, 721 controls on card card id 1002; buttons: File/Edit/Bit/Grid/Mesh/Scene/Tiles/View/ToolFloor/ToolCeiling/ToolBlocks/HFromFlo…
- Entity Editor, xt: opened as the Game Player does (Player.EntityEditor) over game Simple_Test1 opened by GL.Open; stack Entity_Editor card 1/1 (card id 1002) rect 20,40,620,660, 168 controls; buttons: ; loading busy: f…
- Entity Editor, python: opened as the Game Player does (Player.EntityEditor) over game Simple_Test1 opened by GL.Open, after 400 frames (the game has started); open_ms = that dispatch, timed in Python. Waiting with `wait ..…
- Sound editor / AUDIO window, xt: as the apps open it: lib_audio, Audio.Open (AUDIO.livecode beside it), Audio.Show "Canyon"; Edit... (the Sound editor) clicked on a kit sound; stack AUDIO card 1/1 (Kit) rect 200,32,1100,632, 120 con…
- Sound editor / AUDIO window, python: AUDIO.livecode is binary: Audio.Open falls back to Audio.Build in memory; then Audio.Show "Canyon"; session 193 ms; app open 100 ms (in xTalk); stack AUDIO: 1 cards, 120 controls on card Kit; buttons…
- iGame3D XT, xt: GL.Open by name (Game_Player.exe Ig3dEditor), the Game Player around it; stack Play Ig3dEditor card 1/1 (Play.Ig3dEditor) rect 0,30,900,630, 0 controls; buttons: ; after 1 s: 45 controls on its card;…
- iGame3D XT, python: GL.Open by name (as tools/play_xt.py Ig3dEditor), game-shaped editor in the Game Player; session 182 ms; app open 1664 ms (in xTalk); stack Play Ig3dEditor: 1 cards, 45 controls on card Play.Ig3dEdit…
- Sequential Runner, xt: stack SequentialRunner card 1/1 (card id 1002) rect 200,32,1100,632, 11 controls; buttons: Start/Stop/Clear/AllMenu/OrderMenu/; CLICK ok button "Stop" of stack "SequentialRunner"; run 1.6 s
- Sequential Runner, python: script-only SequentialRunner.livecodescript (what its launcher opens); session 163 ms; app open 105 ms (in xTalk); stack SequentialRunner: 1 cards, 11 controls on card card id 1002; buttons: Start/St…
- Energy Editor, xt: Btn_Dummy not clicked: it opens a popup (Ed.Popup line 1293, popup ... at the mouseLoc), which throws 583 with no screen; Btn_Loop instead; stack energy_editor card 2/4 (Editor) rect 200,32,1400,752,…
- Energy Editor, python: script-only energy_editor.livecodescript (as t86); session 166 ms; app open 602 ms (in xTalk); stack energy_editor: 4 cards, 467 controls on card Editor; buttons: EdPopup/Btn_New/Btn_Copy/Btn_Delete/…

## The raylib examples (227)

- **xRay check** (bridge `tools/check_examples_xt.py`, 22 Dec 2026 01:27): compiles on the 9.6.3 server, every xt3d_ call matches the bridge, six frames against stand-in xt3d_ handlers. Not raylib itself.
- **Python** (`examples_python.py`, 22 Dec 2026 19:38): 60 frames each through Python's raylib 6.2, hidden, one process each; ok = no script error (the look is not judged here).

| Category | xRay check | Python |
|---|---|---|
| audio (11) | ok 11 | ok 11 |
| core (49) | ok 49 | ok 49 |
| models (32) | ok 32 | ok 32 |
| others (4) | ok 4 | ok 4 |
| shaders (36) | ok 36 | ok 36 |
| shapes (45) | ok 45 | ok 45 |
| text (17) | ok 17 | ok 17 |
| textures (33) | ok 33 | ok 33 |
| **all** | ok 227 | ok 227 |

## What this measuring found (22 Dec, written by hand: update it with each new measuring)

- **Speed**: alone, the four slow games of 26 Nov are where they were (DotMaze 21.5 fps now / 16 then, MeadowMarsh 18 / 18, DeadDays
  19 / 21, SquadBuggy 27 / 26). uDead (25) and VectorToss (24) were in the "35-60" group on 26 Nov: maybe slower now, not checked.
  The other games have no quiet-machine speed yet: the end-of-Part-1 measuring needs a Python survey with nothing else running.
- **Input differs**: the Python runs click the mouse (every 90 frames) and hold keys; the XT engine / xRay rules runs only press keys;
  the Game Player run only waits 600 frames, then Return, Space, 100 frames.
- **Games**: 65 of 67 run in all four columns. The 2 that stop (Simple_Test2, demo) are the known game-script
  bug: on Space they set the label of btn "Next Preset", which the engine deletes on purpose (GAMES_SURVEY.md, 26 Nov).
  The Vibecode3D engine deletes leftover "Next Preset" buttons (engine source, the "Next*" clean-up), so this stops in the real
  Game Player too (seen in the Game Player column). Not changed without the owner's word.
- **Keys did not reach 7 games** in the XT / xRay rules runs (no TestKeys route there): Antack, AntackFresh, Canyon, Face,
  Hunter, Simple_Test1 (none at all), Thrmnlra (presses only). Their "ok" may only mean they sat on their first screen.
- **CorridorLab and Thrmnlra end with no scene objects** in XT / xRay rules: both draw their own way (the raycaster, the
  typing lines). Not a fault.
- **Not loaded in the XT / xRay rules runs**: the loading screen, audio, the pause and title screens. The Python runs go through
  the xt3d test bench, which loads them (4 caught errors a game, all in `try` on purpose).
- **XT on the real engine needs the contract names**: the Vibecode3D source alone has no Camera.Reset and the other new names;
  the runner adds LIB_ig3d contract_calls + contract_aliases in memory, as make_vibe_xt3d.py does. The Game Player itself uses the
  generated library (vibe_engine_xt3d) with its own xTalk drawing: that is the "Game Player" column.
- **Apps in Python**: two stopped on 22 Dec (Menu Screen Maker for `group`, BitEditor for `save`), none since tg-09, 23 Dec (below).
- **Sequential Runner, Energy Editor, AUDIO** are opened by Python from their scripts, the six of tg-09 from today's stacks.
- **The real xRay (LiveCode + xt3d.dll)** was not run: it cannot run hidden. tg-04.
- **Stray writes**: XT runs of the Entity Editor and iGame3D XT add to `~/Documents/My Games/Vibecode3D/play_record.txt` in the
  Linux home (not his Windows Documents); one Prompt & Glaze game wrote `~/Documents/Data/Games/PROMPT_GLAZE/stamina.txt` there.
  For the next measuring: give the runs their own HOME.
- **Where the runners live**: OXT-BEYOND/tests/engine_table/ (engine_table_games.py, apps_run.py: not in git, as all of
  OXT-BEYOND/tests); the rest in LIB_DEV/PresentationTube/tools (RUN.md).

## tg-06 (22 Dec 2026, evening): Python, every game again

Python and Game Player columns measured again: 65 of 67 in both, Simple_Test2 / demo as before. The speed question above is answered: uDead
and VectorToss are slower than on 26 Nov because the glow is drawn now (glow off: uDead 41 fps); on the graphics card, as his launch scripts
draw: BlockCityHustle 55, uDead 34, DotMaze 33, SquadBuggy 33, VectorToss 28, DeadDays 25, MeadowMarsh 20 fps. Found and fixed: Nine Ball and Bank Shot
Bounce with the mouse off the table (20 ms a step in LiveCode, now 0.5). Details: xtalk_py/docs/GAMES_SURVEY.md.

## tg-09 (23 Dec 2026): our own apps in Python

11 of 11 open. The six of tg-09 (Library, Menu Screen Maker, Project Map, Priority Tube, Comfy Games, BitEditor) are now read from today's stacks
(`xtalk_py/tools/harvest_own_apps.py`, half a second, no window) and compared with the real engine control by control after each of 69 steps
(`xtalk_py/tools/own_apps_check.py`, part of `tests/test_own_apps.py`): the same. What is missing: `xtalk_py/README.md`.

em-01 (24 Dec 2026): the Energy Editor is the seventh (12 of 12 open): a bare script, no stack file. Same as the real engine but for listed differences; no AI port, 20 to 45 fps.
