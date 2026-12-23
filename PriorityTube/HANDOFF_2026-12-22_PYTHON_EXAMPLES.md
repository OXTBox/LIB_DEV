# HANDOFF 22 Dec 2026, late (Opus): tg-08, the 227 raylib examples in Python: ALL 12 SESSIONS PLAYED, MERGED, PUSHED. Newest start: HANDOFF_2026-12-23_OWN_APPS_IN_PYTHON.md

**First thing:** read `LIB_LLMIN/xtalk_py/EXAMPLES_PLAYED.tsv` (his words, one line per example). All 227 have his word (done 23 Dec, 02:06): nothing left to fix.
**Not really tried (he has no gamepad, touch screen or second monitor):** core_input_gamepad, core_input_multitouch, core_monitor_detector (opened, no errors);
core_input_gestures_testbed only with the mouse. Dropped files work (real drops, his own models too); a whole folder was tried hidden only: one line, its path.
Two of session 9 were played again, ok: shaders_depth_rendering (Z did nothing: raylib's C only writes it on the screen; ours reads the key now, bridge branch
examples-review, so NOT in the published raylib-xtalk 0.2.1) and shaders_mandelbrot_set (the arrows work, seen in pictures: 1, then Down four times).
text_rectangle_bounds ("word wrap OFF still word wrapped": as in the C, OFF breaks at the box's edge in the middle of a
word, ON between words; checked by pictures). Played again, ok;
so are sprite stacking and the SDF font.
shapes_top_down_lights: speed test played, 59 a second. Measured hidden on V:, 16 lights: 0.7 ms a frame still, 7 dragging, 10 with F1 (16 = the limit for 60).
Session 2's one remark, where the GIF was saved, is answered and fixed (0092); he played it again: ok.
Its last line about core_input_mouse ("still doesn't want to hide") is answered: he then saw it hide on V:. Nothing to fix there.

## How he plays
- `LIB_BAT/play_python_examples.bat` (double-click): opens at the next example without an answer, now nothing: all have his word. 12 sessions, about 20 each; 12 = the awkward ones (whole screen, gamepad, drops, touch).
- It runs from `V:\APPS\Raylib_Examples_Python_Windows`, by Windows' own Python. His answers still arrive in the file above.
- The same as a list: `LIB_DEV/PresentationTube/PYTHON_EXAMPLES_SESSIONS.md` (made by `xtalk_py/tools/example_session.py --list`).

## After every fix
1. `xtalk_py/tools/windows_copy.py`: **without it he plays the old one.** V: is up to date as of this handoff.
2. A line in `xtalk_py/data/examples_play_again.tsv` (time, example, what was fixed): the example then comes up again first.
3. `tools/review_examples.py --only NAME,NAME` (hidden; a fake hand moves the mouse), `tests/test_mouse.py`, `tests/test_xt3d.py`.
Never switch off in a check what he uses: the first hidden check had the mouse hold off, and its "clean" was worth nothing (0089).

## Where things stand
- Branches **examples-review** (xtalk_py, LIB_DEV, LIB_BAT, LIB_SYSTEM, and since 23 Dec the bridge): merged and pushed 23 Dec. tg-08: played; closes with the merge. run_all_tests first (LIB_ALPHA 7c).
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
On his word: merge examples-review in the five repositories (bridge: into master), push + post. Then tg-09 (our own apps in the Python window).
