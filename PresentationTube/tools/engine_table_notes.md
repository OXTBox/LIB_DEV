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
