## What this measuring found (22 Dec, written by hand: update it with each new measuring)

- **Games**: 65 of 67 run 600 frames in all three engines. The 2 that stop (Simple_Test2, demo) are the known game-script
  bug: on Space they set the label of btn "Next Preset", which the engine deletes on purpose (GAMES_SURVEY.md, 26 Nov).
  Same cause in every engine. Not changed without the owner's word.
- **Keys did not reach 7 games** in the XT / xRay rules runs (no TestKeys route there): Antack, AntackFresh, Canyon, Face,
  Hunter, Simple_Test1 (none at all), Thrmnlra (presses only). Their "ok" may only mean they sat on their first screen.
- **CorridorLab and Thrmnlra end with no scene objects** in XT / xRay rules: both draw their own way (the raycaster, the
  typing lines). Not a fault.
- **Not loaded in the XT / xRay rules runs**: the loading screen, audio, the pause and title screens. The Python runs go through
  the xt3d test bench, which loads them (4 caught errors a game, all in `try` on purpose).
- **XT on the real engine needs the contract names**: the Vibecode3D source alone has no Camera.Reset and the other new names;
  the runner adds LIB_ig3d contract_calls + contract_aliases in memory, as make_vibe_xt3d.py does (as the Game Player does).
- **Apps in Python, three stop**: Menu Screen Maker (`do "group"`: Python has no `group` command, maker_script line 927), BitEditor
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
