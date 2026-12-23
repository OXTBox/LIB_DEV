# HANDOFF 22 Dec 2026, late (Opus): tg-08, the 227 raylib examples in Python: SESSION 7 IS NEXT (after 3 of session 6). START HERE

**First thing:** read `LIB_LLMIN/xtalk_py/EXAMPLES_PLAYED.tsv` (his words, one line per example). Sessions 1 to 6 are played (everything works). Fix what he names from session 7 on.
Three of session 6 come up first: textures_sprite_stacking (A / D "no effect": they work, slowly, held; same as the C), text_font_sdf (his wish: which
one is SDF? the sharp one; checked by pictures), text_inline_styling (it ran, no answer written).
shapes_top_down_lights: speed test played, 59 a second. Measured hidden on V:, 16 lights: 0.7 ms a frame still, 7 dragging, 10 with F1 (16 = the limit for 60).
Session 2's one remark, where the GIF was saved, is answered and fixed (0092); he played it again: ok.
Its last line about core_input_mouse ("still doesn't want to hide") is answered: he then saw it hide on V:. Nothing to fix there.

## How he plays
- `LIB_BAT/play_python_examples.bat` (double-click): opens at the next example without an answer, now those three, then session 7. 12 sessions, about 20 each; 12 = the awkward ones (whole screen, gamepad, drops, touch).
- It runs from `V:\APPS\Raylib_Examples_Python_Windows`, by Windows' own Python. His answers still arrive in the file above.
- The same as a list: `LIB_DEV/PresentationTube/PYTHON_EXAMPLES_SESSIONS.md` (made by `xtalk_py/tools/example_session.py --list`).

## After every fix
1. `xtalk_py/tools/windows_copy.py`: **without it he plays the old one.** V: is up to date as of this handoff.
2. A line in `xtalk_py/data/examples_play_again.tsv` (time, example, what was fixed): the example then comes up again first.
3. `tools/review_examples.py --only NAME,NAME` (hidden; a fake hand moves the mouse), `tests/test_mouse.py`, `tests/test_xt3d.py`.
Never switch off in a check what he uses: the first hidden check had the mouse hold off, and its "clean" was worth nothing (0089).

## Where things stand
- Branches **examples-review** (xtalk_py, LIB_DEV, LIB_BAT, LIB_SYSTEM): all committed, NOT merged, NOT pushed. tg-08 stays open until he has played.
- **raylib-xtalk 0.2.1** (0091, the camera swung away at the start): he played it in LiveCode, "it plays right"; merged, pushed, published, post =
  discussion 49. He uploads the zip to itch.io himself. Not played in OXT-Beyond.
- Tickets: 0089 fixed; 0090 the Linux window's fault, so the sessions moved to Windows; 0091 fixed; **0088 open** (slow loops).
- Slow by themselves on Windows, known: models_waving_cubes 15 a second, textures_screen_buffer 22, text_3d_drawing 26,
  textures_bunnymark 14 on average up to about 6000 bunnies (his play 23 Dec, fans loud; in 0088).

## Checked
- All 227 hidden on Windows (V:) and in Linux: no script errors, no missing files, only "slow" flags. The 18 examples that hold the mouse were checked
  again on both after the last mouse change.
- run_all_tests 22 Dec 22:56: 283 of 285, the other two have tickets (0074, 0075).
- Only his play can tell: feel of the mouse, sound, whole screen, gamepad, drops, clipboard.

## After the sessions
On his word: merge examples-review in the four repositories, push + post. Then tg-09 (our own apps in the Python window).
