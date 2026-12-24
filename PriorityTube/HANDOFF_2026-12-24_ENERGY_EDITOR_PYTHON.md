# (newer: HANDOFF_2026-12-24_FACE_STUDIO_PYTHON.md) em-01, the Energy Editor in the Python window, is MERGED (24 December 2026, Opus)

**The owner tried it ("great work"); merged to main and pushed on their word, 24 Dec, with a post. LIB_EMITTERS was not changed, so the three zips are still current; the owner uploads them and makes the itch.io pages (texts: LIB_PUBLIC/itch/pages/ITCH_PAGES.html). NEXT: fa-01.**

Try it: `LIB_BAT/open_python_app.bat`, number 8 (7 is kept for the Face Studio). It is the real app: Save writes into the owner's Documents/Data/Emitters/Powers.

What works, with real keys and mouse in a hidden window (tests/test_own_apps.py energy, 43 checks): list and arrow keys, 1-9, Space, H, sliders, tabs, cost table, menus with check marks,
Escape, F4 console with typing, save and load, DUEL and back. Every control compared with OXT-Beyond after 94 steps, all 17 powers fired: the same but for the
differences named with their reasons in tools/own_apps_check.py.

What does not
- Help > AI port: says it can not start (no network ports in Python). Choosing a colour in the system's dialog: x1-23.
- Speed: 22 ms a frame at rest, 21 to 52 while a power flies, the duel 50 (about 20 a second). Ticket 0100.
- The owner found "real glow" hard to see: it works, but is faint (compared off and on in Python, not with OXT-Beyond).

Fixed in the Python runtime on the way, so it touches every game and app: groups fit their controls (0093), text margins and tab stops, sliders, borders and highlight,
points lists, `select ... of tField` (the F4 console mixed up its first letters in every game), `send "arrowKey down"`, `the controlAtLoc`, and escapeKey / functionKey, which never came.
In a game's play window Escape works as before (the bench takes it for its pause).

Tests 24 Dec: 286 of 289, each of the three with a ticket (0074, 0075, 0101 new: a speed check that fails only under load). The run's own summary says "1 without a ticket": 0101
was written after it. Games: 66 of 68, the same two as before (Simple_Test2, demo). Examples: 227 of 227 with no script error. t86 passes in Python; t87 all but its four port checks.

Next
1. Done: the look, the merge, the push. New at the tube's bottom: gw-01.
2. fa-01, the Face Studio in Python: LIB_FACE/face_studio.livecodescript is a bare script too: a line in SCRIPTS (tools/harvest_own_apps.py), the key in open_app.sh, steps in
   own_apps_check.py, number 7 in the .bat, data/oxt_stacks.txt if it wants the dark look.
3. The itch.io upload still waits for the owner's word (HANDOFF_2026-12-24_ENERGY_EDITOR.md).

Traps: hidden windows need WAYLAND_DISPLAY=no-wayland. `open_app.sh energy_editor --snap` gives an empty picture (--snap is not the real app, and a bare script then can not find its folder).
