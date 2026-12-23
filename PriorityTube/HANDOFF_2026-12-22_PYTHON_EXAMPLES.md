# HANDOFF 22 Dec 2026, night (Opus): tg-08, the 227 raylib examples in Python: ready for the owner to play. START HERE

**FIRST (22 Dec, late): raylib-xtalk 0.2.1**, before session 2 (his word: fixed and re-uploaded asap). The camera swing (ISSUES 0091) is in the published 0.2.0.
Fix + zip ready on bridge branch `mouse-start-jump` (dist/, copy on V:\Users\Public\Desktop); xtalk_py part on examples-review. Waits for his play in
LiveCode; then on his word: merge, push + post, tag v0.2.1, publish with docs/RELEASE_NOTES_0.2.1.md; he uploads the zip to itch.io.

Branches **examples-review** (xtalk_py, LIB_DEV, LIB_BAT, LIB_SYSTEM): NOT merged, not pushed. tg-08 stays open until he has played.

## His first session (22 Dec 21:39): stopped at example 7 because the held mouse made the camera jump and spin (0089)
- Fixed in the bridge layer for every example that holds the mouse: `xtalk_py/xtalk/xt3d/mouse.py`; test `tests/test_mouse.py`. An example fixed after his word
  comes up again first (`data/examples_play_again.tsv`: add a line there for every example fixed after his word).
- **22:08: session 1 finished, 19 of 20 ok, 0089 confirmed by his play.** Left: core_input_mouse, H did not hide the pointer (0090): the
  Linux window's fault: he saw it hide on V: by Windows' own Python. So **the sessions now play from V:** (APPS/Raylib_Examples_Python_Windows, made and
  brought up to date by `xtalk_py/tools/windows_copy.py`: RUN IT AFTER EVERY FIX). play_python_examples.bat starts it; his words arrive in the same
  file. Next: session 2. All 227 checked hidden on Windows. Ask him: the same start jump in the xRay window (0089). Before a merge: run_all_tests once more (0090 came after the last full run).
- The hidden check had switched the mouse hold off, so its "clean" said nothing about control. Now a fake hand moves the mouse in every play check.
- The hidden check still cannot judge: feel and speed of the mouse, sound, whole screen, gamepad, drops, clipboard.

## What is there for him
- `LIB_BAT/play_python_examples.bat` (double-click): 12 sessions, about 20 examples each. It says what each should show and its keys, opens it,
  then takes his word (Enter = good, or what was wrong). It goes on where he stopped. Session 12 = the awkward ones (whole screen, gamepad, drops, touch).
- The same as a list: `LIB_DEV/PresentationTube/PYTHON_EXAMPLES_SESSIONS.md` (made from the examples' headers: `tools/example_session.py --list`).
- **His answers arrive in `LIB_LLMIN/xtalk_py/EXAMPLES_PLAYED.tsv`: read it first, fix what he names.** Each example's log: `xtalk_py/run_files/examples_played/`.

## Checked hidden (22 Dec)
- `tools/review_examples.py` (about 2 minutes): each example twice, once with keys and mouse, once the way he starts it, on the graphics card.
  Last run, all 227: no script error, none swallowed by a `try`, no shader or file that failed to load; the only flags left were "slow".
- Pictures that scored low or were nearly empty were looked at beside raylib's own; the verdicts, and three raylib font warnings that plain raylib
  or the font itself explains, are in `xtalk_py/data/examples_looked_at.txt`: the tool does not flag those again.
- Slow, timed one at a time (0088): models_waving_cubes 17 a second, textures_screen_buffer 22, text_3d_drawing 30. The other 23 flagged
  while 12 ran at once take 17 ms a frame or less alone.
- The Windows launcher: session 11 run hidden from cmd.exe, 9 of 9, on the RTX 3060.
- run_all_tests: 282 of 284 ok, not ok without a ticket: 0.
- NOT tried: sound, gamepad, dropped files, clipboard, real full screen.

Fixed: 0087 (the hidden play check showed its window: about 7 windows flashed on his screen around 21:00). New, open: 0088.
Next: his sessions; after that tg-09 (our own apps in the Python window).
