# HANDOFF 22 Dec 2026, night (Opus): tg-06 Python, every game plays: MERGED + PUSHED. Newest: HANDOFF_2026-12-22_PYTHON_TICKETS.md

Branches python-games in xtalk_py, LIB_GAMES, LIB_SYSTEM, LIB_DEV: MERGED on his word (22 Dec), pushed with tg-07 the same day.

- **Games**: 65 of 67 play clean in Python, in the bench survey and in the Game Player. Simple_Test2 and demo: btn "Next Preset", left on his word.
- **Nine Ball, Bank Shot Bounce**: slow whenever the mouse was off the table, in LiveCode too (about 20 ms a step; now 0.5). XX.ByCorners; the old
  solver stays for a corner behind the camera. Test: LIB_GAMES/tests/billiards_mouse_headless.txt.
- **xtalk_py**: the fileName of a made stack, $NAME first in a command's arguments, no focus in a stack that is not shown; test_stack passes
  on its first run in a fresh download. The Games bench's tests pass and are in run_all_tests (282 parts).
- **Speeds**: xtalk_py/docs/GAMES_SURVEY.md, 22 Dec. Slowest on the graphics card: MeadowMarsh 20 fps, DeadDays 25, VectorToss 28.
- run_all_tests 2026-12-22 1841, everything in: see LIB_SYSTEM/TESTS_LAST_RUN.md (0 without a ticket).

## His look: DONE (22 Dec: "they worked fine the perspective table is a nice touch")
Nine Ball and Bank Shot Bounce in the Game Player: aim with the mouse, pull past the rails, move the mouse off the table; C for the other view.

## Open
- ISSUES 0057 (some surveys draw darker) seen again, cause unknown; not the code.
- `put x into $NAME` (sets an environment variable) is not built in Python: LIVECODE_FACTS 22 Dec.
- Vibecode3D: branch all-tests has one commit (6120aa1, t56 retired) that main has not, and it is the branch checked out.

Next: tg-07 (the open Python tickets).
