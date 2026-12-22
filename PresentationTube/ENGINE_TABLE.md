# ENGINE TABLE: what runs where (tg-01)

Written by `tools/engine_table.py` on 22 Dec 2026 03:03 from the runs below; measured again with `tools/RUN.md`.
Every run is hidden (no window on the screen). Each later TOP GOAL step names its rows here.

## What each column really ran

| Column | Engine and host | Proves | Does not prove | Measured |
|---|---|---|---|---|
| **XT engine** | the Vibecode3D source + the contract names (LIB_ig3d contract_calls, contract_aliases) in memory, its own game.update / game.render, on the OXT-Beyond Linux engine, no screen | the game plays its frames on the xTalk engine | the Game Player's own setup; the look; speed on a real screen | 22 Dec 2026 01:43 |
| **Game Player** | the Game Player as he plays it (GL.Open: the generated engine library + game_player.livecodescript, loading screen, pause menu), in the Python window, hidden (tools/play_xt.py) | the game starts and plays in the real player setup, menus included | speed; LiveCode's own drawing | 22 Dec 2026 02:11 |
| **xRay rules** | the generated xRay engine (vibe_engine_xt3d) on the OXT-Beyond Linux engine, raylib left out (as OXT-BEYOND t60b) | the game and the xRay engine's scene building run | anything raylib does (the drawing, the DLL) | 22 Dec 2026 01:50 |
| **Python** | xtalk_py: the game through the xt3d test bench host, drawn by Python's raylib 6.2 (tools/games_survey.py) | the xTalk runs in Python and raylib draws it; fps | the LiveCode + xt3d.dll path | 22 Dec 2026 01:51 |

The real xRay (LiveCode + xt3d.dll on Windows) cannot run hidden from here: it needs the IDE. That is tg-04 (the owner plays three in a window).
Speeds: runs went several at a time, so the numbers in the games table are NOT speeds; see "Re-timed one at a time".

## Games (67)

XT engine and xRay rules: script ms a frame, no screen. Python: frames a second with raylib drawing. All taken 3-4 at a time: not speeds.

| | XT engine | Game Player (Python window) | xRay rules | Python (xt3d bench) |
|---|---|---|---|---|
| **all** | ok 65, error 2 | ok 65, error 2 | ok 65, error 2 | ok 65, error 2 |
| Amazing_Couple | ok 28 ms | ok | ok 4 ms | ok 13.4 fps |
| Antack | ok 4 ms | ok | ok 1 ms | ok 16.7 fps |
| AntackFresh | ok 4 ms | ok | ok 1 ms | ok 16.7 fps |
| BankShotBounce | ok 14 ms | ok | ok 3 ms | ok 11.4 fps |
| BatDuel | ok 4 ms | ok | ok 1 ms | ok 16.5 fps |
| BigBallOfVectors | ok 14 ms | ok | ok 2 ms | ok 16.4 fps |
| BlockCityHustle | ok 30 ms | ok | ok 4 ms | ok 12.6 fps |
| BounceRally | ok 21 ms | ok | ok 4 ms | ok 14.6 fps |
| Canyon | ok 11 ms | ok | ok 2 ms | ok 16.6 fps |
| CityShield | ok 10 ms | ok | ok 2 ms | ok 16.4 fps |
| CoastRoad | ok 19 ms | ok | ok 4 ms | ok 15.4 fps |
| ComfyPong1 | ok 7 ms | ok | ok 1 ms | ok 16.9 fps |
| ConeProbe3D | ok 15 ms | ok | ok 2 ms | ok 14.1 fps |
| CorridorLab | ok 7 ms | ok | ok 3 ms | ok 13.2 fps |
| CraterCrawler | ok 19 ms | ok | ok 5 ms | ok 12.8 fps |
| CrossTraffic | ok 9 ms | ok | ok 2 ms | ok 14.8 fps |
| DeadDays | ok 111 ms | ok | ok 19 ms | ok 6.7 fps |
| DeepDive | ok 12 ms | ok | ok 2 ms | ok 12.4 fps |
| DodgeTunnel | ok 11 ms | ok | ok 2 ms | ok 13.6 fps |
| DotMaze | ok 93 ms | ok | ok 14 ms | ok 7.8 fps |
| DotMazeLean | ok 24 ms | ok | ok 1 ms | ok 17.6 fps |
| EagleDive | ok 38 ms | ok | ok 5 ms | ok 12.6 fps |
| Face | ok 19 ms | ok | ok 1 ms | ok 19.4 fps |
| FareDash | ok 29 ms | ok | ok 3 ms | ok 14.4 fps |
| FloppyFlynn | ok 24 ms | ok | ok 5 ms | ok 14.6 fps |
| FuelLine | ok 18 ms | ok | ok 4 ms | ok 16.2 fps |
| GridSprint | ok 22 ms | ok | ok 6 ms | ok 13.2 fps |
| Hunter | ok 17 ms | ok | ok 3 ms | ok 15.2 fps |
| InterceptorRun | ok 30 ms | ok | ok 6 ms | ok 13.1 fps |
| JaiAlaiBlock | ok 16 ms | ok | ok 3 ms | ok 14.1 fps |
| LanternLadders | ok 20 ms | ok | ok 4 ms | ok 14.5 fps |
| LightTrailArena | ok 9 ms | ok | ok 2 ms | ok 13.8 fps |
| LongWorm | ok 5 ms | ok | ok 1 ms | ok 16.5 fps |
| MatrixLock | ok 9 ms | ok | ok 1 ms | ok 16.1 fps |
| MeadowMarsh | ok 125 ms | ok | ok 19 ms | ok 7.2 fps |
| NeonDriftWastes | ok 28 ms | ok | ok 5 ms | ok 14.0 fps |
| NineBall | ok 25 ms | ok | ok 4 ms | ok 11.7 fps |
| PhotonBall | ok 30 ms | ok | ok 7 ms | ok 9.6 fps |
| ProbeVsCone | ok 19 ms | ok | ok 4 ms | ok 15.5 fps |
| PromptAndGlazeMaze | ok 27 ms | ok | ok 1 ms | ok 16.4 fps |
| RampRider | ok 21 ms | ok | ok 5 ms | ok 13.7 fps |
| RockField | ok 5 ms | ok | ok 1 ms | ok 16.7 fps |
| ShaftDescent | ok 21 ms | ok | ok 4 ms | ok 12.3 fps |
| Simple_Test1 | ok 7 ms | ok | ok 1 ms | ok 16.8 fps |
| Simple_Test2 | ERROR 12 ms: frame 256: rawKeyDown line 290 (game) [error 89/77/449] hint: rawKeyD… | ERROR: rawKeyDown card "Play.Simple_Test2" of stack "Play Simple_Test2" XtEr… | ERROR 2 ms: frame 256: rawKeyDown line 290 (game) [error 89/77/449] hint: rawKeyD… | ERROR 14.7 fps: ["rawKeyDown", "card id 1002 of stack \"xt3dTestBenchLibMCP\"", "XtEr… |
| SkyRaiders | ok 20 ms | ok | ok 4 ms | ok 13.3 fps |
| SoftLanding | ok 13 ms | ok | ok 3 ms | ok 14.1 fps |
| SonnetArcade | ok 9 ms | ok | ok 3 ms | ok 10.0 fps |
| SonnetGlaze | ok 5 ms | ok | ok 2 ms | ok 13.4 fps |
| SonnetPassword | ok 12 ms | ok | ok 4 ms | ok 12.0 fps |
| SonnetRain | ok 5 ms | ok | ok 2 ms | ok 13.1 fps |
| SonnetRuntime | ok 12 ms | ok | ok 2 ms | ok 12.7 fps |
| SonnetSquad | ok 6 ms | ok | ok 2 ms | ok 13.2 fps |
| SquadBuggy | ok 28 ms | ok | ok 12 ms | ok 9.6 fps |
| StackDown | ok 2 ms | ok | ok 1 ms | ok 16.6 fps |
| TabletopRacers | ok 11 ms | ok | ok 5 ms | ok 12.6 fps |
| Thrmnlra | ok 0 ms | ok | ok 1 ms | ok 16.5 fps |
| TrenchRun | ok 7 ms | ok | ok 3 ms | ok 12.9 fps |
| VectorBlobApocalypse | ok 6 ms | ok | ok 1 ms | ok 14.6 fps |
| VectorPong3D | ok 1 ms | ok | ok 1 ms | ok 15.1 fps |
| VectorToss | ok 8 ms | ok | ok 5 ms | ok 8.7 fps |
| VineRun | ok 2 ms | ok | ok 1 ms | ok 15.7 fps |
| WallBreaker | ok 8 ms | ok | ok 4 ms | ok 13.7 fps |
| WreckRing | ok 4 ms | ok | ok 2 ms | ok 16.4 fps |
| demo | ERROR 4 ms: frame 256: rawKeyDown line 290 (game) [error 89/77/449] hint: rawKeyD… | ERROR: rawKeyDown card "Play.demo" of stack "Play demo" XtError: no such obj… | ERROR 2 ms: frame 256: rawKeyDown line 290 (game) [error 89/77/449] hint: rawKeyD… | ERROR 18.1 fps: ["rawKeyDown", "card id 1002 of stack \"xt3dTestBenchLibMCP\"", "XtEr… |
| uDead | ok 12 ms | ok | ok 10 ms | ok 14.5 fps |
| uDead_CullTest | ok 12 ms | ok | ok 10 ms | ok 14.6 fps |

### Re-timed one at a time (a quiet machine, 600 frames)

| Game | XT ms a frame (step + draw) | xRay rules ms a frame | Python fps (step / scene / draw ms) |
|---|---|---|---|
| DotMaze | 34.8 (2.4 + 32.4) | 14.8 | 21.5 (1.5 / 7.49 / 35.48) |
| MeadowMarsh | 47.6 (4.9 + 42.7) | 19.1 | 18.0 (4.72 / 8.9 / 40.08) |
| DeadDays | 40.4 (3.4 + 37.0) | 18.6 | 19.3 (2.36 / 10.1 / 37.47) |
| SquadBuggy | 16.1 (3.4 + 12.7) | 12.3 | 26.6 (2.99 / 3.97 / 28.62) |
| VectorToss | - | - | 24.2 (2.62 / 1.18 / 35.41) |
| BatDuel | - | - | 38.7 (0.25 / 0.71 / 22.65) |
| uDead | 12.0 (5.2 + 6.8) | 10.2 | 25.3 (5.84 / 3.41 / 28.29) |
| StackDown | 3.1 (0.4 + 2.6) | 1.3 | 44.4 (0.33 / 0.78 / 19.06) |
| EagleDive | 13.7 (1.2 + 12.5) | 5.3 | - |
| BlockCityHustle | 11.9 (0.8 + 11.1) | 3.8 | - |

## Our apps (11)

| | XT (OXT-Beyond, no screen) | Python |
|---|---|---|
| Vibecode3D Library | ok | ok |
| Menu Screen Maker | ok | ERROR: opening: script error: preOpenStack card "Maker" of stack "LIB_SCREEN… |
| Project Map | ok | ok |
| Priority Tube | ok | ok |
| Comfy Games | ok | ok |
| BitEditor | ok | ERROR: opening: CAUGHT can't find handler save [the statement `save stack tS… |
| Entity Editor | ok | ok |
| Sound editor / AUDIO window | ok | ok |
| iGame3D XT | ok | ok |
| Sequential Runner | ok | ok |
| Energy Editor | ok | ok |

Notes:
- Vibecode3D Library, xt: binary Vibecode3D_Launcher.livecode (its script inside); environment is "command line", so VL.Root = V:/Program Files (x86)/Vibecode3D; stack Vibecode3D_Launcher card 1/1 (card id 1002) rect 94,98,10…
- Vibecode3D Library, python: harvest of 26 Nov (its own script copy: LIB_PUBLIC/launcher/vibe_launcher.livecodescript of then); not standalone, so VL.Root = V:/Program Files (x86)/Vibecode3D (read only); stack Vibecode3D_Launche…
- Menu Screen Maker, xt: stack Menu_Screen_Maker card 1/2 (Maker) rect 200,32,1520,682, 115 controls; buttons: Layers Tab Menu/Font Renderer Tab Menu/FileMenu/OverlayLoad/OverlayNone/OverlayConsole/SizeLess/SizeMore/Style_bo…
- Menu Screen Maker, python: no harvest of Menu_Screen_Maker.livecode: script route = maker_script.livecodescript opened as a script-only stack (it has no script "Name" line, so its stack is named maker_script); preOpenStack bui…
- Project Map, xt: opened from a copy in apps_work/project_map (laid out like ~/projects, as t39) so its records never touch the real LIB_LLMIN; stack ProjectMap card 1/1 (card id 1002) rect -10,89,1490,989, 380 contro…
- Project Map, python: harvest of 26 Nov (script copy of board_canvas then), its main stack given the file apps_work/project_map_py/LIB_DEV/ProjectMap/ProjectMap.oxtstack (a copy laid out like ~/projects) so map_data.txt i…
- Priority Tube, xt: opened from a copy of PriorityTube.oxtstack in apps_work/priority_tube (as t40) so PRIORITY_ORDER.txt is written there, not in the real LIB_LLMIN; stack PriorityTube card 1/1 (card id 1002) rect 740,…
- Priority Tube, python: harvest of 26 Nov: its script copy is 894 lines, the stack now uses LIB_DEV/PriorityTube/priority_tube.livecodescript (975); LIB_DEV/livecode/priority_tube.livecodescript (876) is an older copy. Its …
- Comfy Games, xt: stack ComfyGames card 1/1 (card id 1002) rect 200,32,1160,632, 24 controls; buttons: Play/Folder/Verify/Refresh/SortStars/SortNewest/SortName/Star1/Star2/Star3/Star4/Star5/Make/Comfy/; CG.Count 37; C…
- Comfy Games, python: no harvest: the script-only comfy_games.livecodescript opened (openStack -> CG.Start); session 154 ms; app open 88 ms (in xTalk); stack ComfyGames: 1 cards, 24 controls on card card id 1002; buttons:…
- BitEditor, xt: stack BitEditor card 1/1 (card id 1002) rect 60,60,1340,728, 721 controls; buttons: File/Edit/Bit/Grid/Mesh/Scene/Tiles/View/ToolFloor/ToolCeiling/ToolBlocks/HFromFloor/HFromCeiling/HExtrude/SDirNW/S…
- BitEditor, python: BitEditor.livecode is binary with no harvest: script route = Build.Editor (livecode/build_editor.livecodescript, as LIB_BIT/editor/tests/lc_editor_test.txt) then Ed.Init; its save stack goes to the s…
- Entity Editor, xt: opened as the Game Player does (Player.EntityEditor) over game Simple_Test1 opened by GL.Open; stack Entity_Editor card 1/1 (card id 1002) rect 20,40,620,660, 168 controls; buttons: ; loading busy: f…
- Entity Editor, python: opened as the Game Player does (Player.EntityEditor) over game Simple_Test1 opened by GL.Open, after 400 frames (the game has started); open_ms = that dispatch, timed in Python. Waiting with `wait ..…
- Sound editor / AUDIO window, xt: as the apps open it: lib_audio, Audio.Open (AUDIO.livecode beside it), Audio.Show "Canyon"; Edit... (the Sound editor) clicked on a kit sound; stack AUDIO card 1/1 (Kit) rect 200,32,1100,632, 120 con…
- Sound editor / AUDIO window, python: AUDIO.livecode is binary: Audio.Open falls back to Audio.Build in memory; then Audio.Show "Canyon"; session 212 ms; app open 127 ms (in xTalk); stack AUDIO: 1 cards, 120 controls on card Kit; buttons…
- iGame3D XT, xt: GL.Open by name (Game_Player.exe Ig3dEditor), the Game Player around it; stack Play Ig3dEditor card 1/1 (Play.Ig3dEditor) rect 0,30,900,630, 0 controls; buttons: ; after 1 s: 45 controls on its card;…
- iGame3D XT, python: GL.Open by name (as tools/play_xt.py Ig3dEditor), game-shaped editor in the Game Player; session 152 ms; app open 1401 ms (in xTalk); stack Play Ig3dEditor: 1 cards, 46 controls on card Play.Ig3dEdit…
- Sequential Runner, xt: stack SequentialRunner card 1/1 (card id 1002) rect 200,32,1100,632, 11 controls; buttons: Start/Stop/Clear/AllMenu/OrderMenu/; CLICK ok button "Stop" of stack "SequentialRunner"; run 1.6 s
- Sequential Runner, python: script-only SequentialRunner.livecodescript (what its launcher opens); session 153 ms; app open 80 ms (in xTalk); stack SequentialRunner: 1 cards, 11 controls on card card id 1002; buttons: Start/Sto…
- Energy Editor, xt: Btn_Dummy not clicked: it opens a popup (Ed.Popup line 1293, popup ... at the mouseLoc), which throws 583 with no screen; Btn_Loop instead; stack energy_editor card 2/4 (Editor) rect 200,32,1400,752,…
- Energy Editor, python: script-only energy_editor.livecodescript (as t86); session 156 ms; app open 564 ms (in xTalk); stack energy_editor: 4 cards, 467 controls on card Editor; buttons: EdPopup/Btn_New/Btn_Copy/Btn_Delete/…

## The raylib examples (227)

- **xRay check** (bridge `tools/check_examples_xt.py`, 22 Dec 2026 01:27): compiles on the 9.6.3 server, every xt3d_ call matches the bridge, six frames against stand-in xt3d_ handlers. Not raylib itself.
- **Python** (`examples_python.py`, 22 Dec 2026 01:31): 60 frames each through Python's raylib 6.2, hidden, one process each; ok = no script error (the look is not judged here).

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
- **Apps in Python, three stopped on 22 Dec** (the AUDIO window opens since tg-02 gave xtalk_py `start/stop player`; two left): Menu Screen Maker (`do "group"`: Python has no `group` command, maker_script line 927), BitEditor
  (`save stack`: no `save` in Python, build_editor line 227; its 721 controls were built), AUDIO window (`stop player`, lib_audio
  line 939). The Sound editor itself starts in neither engine here (ISSUES 0050: LIB_SFX is Windows only).
- **No harvest** of Menu Screen Maker, BitEditor, Comfy Games, Sequential Runner, Energy Editor, AUDIO: Python opened them from
  their scripts. Popup buttons were not clicked (no screen: `popup` throws).
- **The real xRay (LiveCode + xt3d.dll)** was not run: it cannot run hidden. tg-04.
- **Stray writes**: XT runs of the Entity Editor and iGame3D XT add to `~/Documents/My Games/Vibecode3D/play_record.txt` in the
  Linux home (not his Windows Documents); one Prompt & Glaze game wrote `~/Documents/Data/Games/PROMPT_GLAZE/stamina.txt` there.
  For the next measuring: give the runs their own HOME.
- **Where the runners live**: OXT-BEYOND/tests/engine_table/ (engine_table_games.py, apps_run.py: not in git, as all of
  OXT-BEYOND/tests); the rest in LIB_DEV/PresentationTube/tools (RUN.md).

## tg-03 (22 Dec 2026, later): the REAL xRay, in a window

All 67 games played in the games bench standalone (LiveCode + xt3d.dll) with his OK: 64 ok, Simple_Test2 / demo the known
"Next Preset" stop, DotMazeLean one 80 s stall (not reproduced). Rows, speeds and fixes: xt3D_Raylib_Livecode_Bridge
docs/XRAY_WINDOW_RUN.md (branch xray-bench-all).
