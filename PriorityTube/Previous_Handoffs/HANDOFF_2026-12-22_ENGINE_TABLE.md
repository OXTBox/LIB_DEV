# HANDOFF 22 Dec 2026 (Opus): tg-01 the big table, BUILT (branch engine-table in LIB_DEV, not merged). START HERE

The one before: HANDOFF_2026-12-22_TOP_GOALS.md.

## What there is
- **LIB_DEV/PresentationTube/ENGINE_TABLE.md**: 67 games x {XT, xRay rules, Python}, 11 apps x {XT, Python}, 227 raylib examples
  x {xRay check, Python}, a re-timed-alone table, and what the measuring found. Its first section says what each column really ran.
- Built by PresentationTube/tools/engine_table.py from the runs; measuring again: PresentationTube/tools/RUN.md (about 30 min).
- Runners (NOT in git, only on this disk): OXT-BEYOND/tests/engine_table/ (engine_table_games.py, apps_run.py + apps_*.py; not in git, like all OXT-BEYOND/tests),
  PresentationTube/tools/examples_python.py.

## The answers
- Games: 65 of 67 ok in all four columns (XT engine, Game Player in the Python window, xRay rules, Python bench); Simple_Test2 +
  demo stop on the old btn "Next Preset" bug in every column, the real Game Player too (his word needed).
- Apps: 11 of 11 open in XT; Python 8 of 11 (Menu Screen Maker: `group`; BitEditor: `save`; AUDIO: `stop player`).
- Examples: 227 of 227 in both (xRay check = compile + bridge + stand-in run; Python = 60 frames, no script error).
- Speed: only 8 games re-timed alone; the four slow ones of 26 Nov are where they were; uDead / VectorToss maybe slower (25 / 24 fps).
  The big table's numbers were taken 3-4 at a time: not speeds. A quiet Python survey is needed for the end-of-Part-1 baseline.

## Limits (also in the table)
- The real xRay (LiveCode + xt3d.dll) cannot run hidden: tg-04, the owner plays three in a window.
- XT / xRay rules: no loading screen, audio, pause/title screens; 7 games got no held keys (named in the notes).
- XT runs wrote to ~/Documents in the Linux home (play_record.txt, PROMPT_GLAZE/stamina.txt): next time their own HOME.

## Next
His look at the table, then tg-02 (every test set green; run_all_tests.sh). Rows for later steps: the 3 Python app stops
(tg-09), the 7 keyless games (a key route for the runner), Simple_Test2 / demo (his word).
