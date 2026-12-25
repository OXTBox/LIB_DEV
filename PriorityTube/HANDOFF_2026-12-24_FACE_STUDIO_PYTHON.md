# START HERE: fa-01, the Face Studio in the Python window, is BUILT (24 December 2026, Opus)

**MERGED and PUSHED on the owner's word, evening of 24 December 2026.** Before that: **It waits for the owner's look. On branches `face-studio-python` (xtalk_py, LIB_BAT, LIB_SYSTEM, LIB_DEV): not merged, not pushed. LIB_FACE was not changed.**

**24 Dec, evening: ISSUES 0104 (be-04) found and fixed on this branch**: drawing the lines, not the Glow; a frame takes 10 ms of processor time (23). Not said yet: how it feels in the owner's own window after the fix.
BitEditor was merged too; its rework is be-05.

Try it: `LIB_BAT/open_python_app.bat`, number 7. It is the real app: Save face and Preset + write into the owner's Documents/Data/Grids/Faces.

What was compared
- With OXT-Beyond, control by control, 71 steps, no difference: Library, Maker, Things, Presets and Depth, all looks, the sliders. The points of every line
  drawn are compared too, and the three files Save writes; the four shared presets give the same picture in both.
- Its own five tests (LIB_FACE/tests) pass in Python, 45 checks; they now run with every test run.
- With real keys and mouse in a hidden window: 25 checks (tests/test_own_apps.py face). No person has tried it yet.

Speed: the mesh look takes 0.35 s to redraw (OXT-Beyond 0.09), the strip of all looks about 0.7 s, so the face follows a dragged slider in steps.

Changed in the Python runtime, so it touches every game and app
- xtalk/borrow.py: an array a handler only reads is not copied (ISSUES 0094). The mesh took 1.1 s before. **BitEditor gains most: it opens in 1.6 s (3.9), a click
  on its map takes 0.6 s (2.8)**; that is most of tube x1-22, which stays open until the owner has tried it. XTALK_BORROW=0 copies everything again, to compare.
- `the points` keep one empty line at the end, as both engines do.

Tests 24 Dec: 292 of 295, each of the three with a ticket (0074, 0075, 0101; the last passes alone). Games: 66 of 68, the same two as before (Simple_Test2, demo).
Examples: all 227 played with no script error; 20 marked slow, and the digital clock differs from its stored picture (taken for the time of day, not looked into).

Next
1. The owner's look at number 7 (and BitEditor, number 6). Then, on their word: merge; push with a post; fa-01 done in the tube.
2. tg-09 (our own apps in Python): fa-01 was the last app on its list. Then the tube from the top (tg-18, the Game Player kit).
3. The itch.io upload is the owner's (texts: LIB_PUBLIC/itch/pages/ITCH_PAGES.html).

Traps: a hidden window under Wayland keeps its first size (400 x 400, the rest black): WAYLAND_DISPLAY=no-wayland. The real app always sets it.
