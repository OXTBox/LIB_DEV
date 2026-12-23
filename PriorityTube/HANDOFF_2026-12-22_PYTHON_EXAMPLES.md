# HANDOFF 22 Dec 2026, night (Opus): tg-08, the 227 raylib examples in Python: ready for the owner to play. START HERE

Branches **examples-review** (xtalk_py, LIB_DEV, LIB_BAT, LIB_SYSTEM): NOT merged, not pushed. tg-08 stays open until he has played.

## What is there for him
- `LIB_BAT/play_python_examples.bat` (double-click): 12 sessions, about 20 examples each. It says what each should show and its keys, opens it,
  then takes his word (Enter = good, or what was wrong). It goes on where he stopped. Session 12 = the awkward ones (whole screen, gamepad, drops, touch).
- The same as a list: `LIB_DEV/PresentationTube/PYTHON_EXAMPLES_SESSIONS.md` (made from the examples' headers: `tools/example_session.py --list`).
- **His answers arrive in `LIB_LLMIN/xtalk_py/EXAMPLES_PLAYED.tsv`: read it first, fix what he names.** Each example's log: `xtalk_py/run_files/examples_played/`.

## Checked hidden (22 Dec)
- `tools/review_examples.py` (about 2 minutes): each example twice, with keys and mouse, and the way he starts it, on the graphics card.
  No script error, none swallowed by a `try`, no shader or file that failed to load, no empty picture.
- 66 pictures that scored low (or nearly empty) looked at beside raylib's own: the same scene at another moment or mouse place. One differs in colour:
  shaders_deferred_rendering has a black background, raylib's picture a white one; the shader file is raylib's own and its code gives black.
- Slow, timed alone: models_waving_cubes 17 a second, textures_screen_buffer 22, text_3d_drawing about 30. The time is the xTalk loops, not the drawing.
  Ten more that looked slow with 12 running at once hold about 50 a second alone.
- NOT checked: how they feel in a shown window, sound (hidden runs are silent), gamepad, files dropped from Windows, real full screen.

Fixed: 0087 (the hidden play check showed its window). Next: his sessions; after that tg-09 (our own apps in the Python window).
