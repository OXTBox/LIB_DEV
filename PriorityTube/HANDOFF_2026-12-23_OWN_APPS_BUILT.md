# HANDOFF 23 Dec 2026, later (Opus): tg-09 built, tg-11 drafted. START HERE

## tg-09, our own apps in Python: BUILT, waits for the owner's look
- All six open from today's stacks and match the real engine, control by control, after each of 69 steps; menus, tabs and Play tried too.
  `xtalk_py/tests/test_own_apps.py` (about 30 s) does it again. The owner opens them with `LIB_BAT/open_python_app.bat`.
- New in Python: `group` / `ungroup`, tabbed buttons, `save` (never touches a file), `the enabled`, menuPick when a script sets the menuHistory, a line's
  rect with its thickness, lockLoc when resizing, star signs, arrays copied four times faster. Facts: xtalk_py/docs/LIVECODE_FACTS.md.
- Missing: the list in `xtalk_py/README.md`. Tickets: 0086 (one of four left), 0093, 0094.
- Branches: `own-apps-python` in xtalk_py, LIB_BAT, LIB_SYSTEM, LIB_DEV. The page drafts alone are on `first-pages` in LIB_DEV.
- **Nobody has opened the visible windows yet.** Tested hidden as the real app on a copy: the Tube and the Map show everything, opening writes nothing,
  moving a bubble writes the order rightly. `--snap` pictures (tools/open_stack.py) show those two EMPTY: that mode does not read their files.
- All 67 games after the change: errors, pictures and controls as before (600 frames).

## tg-11, a first page for strangers: 59 DRAFTS, three helpers
- `LIB_DEV/PresentationTube/first_pages/` on branch first-pages, a copy to read in `LIB_LLMOUT/First_Pages/` (_LIST.md there = the one-line GitHub descriptions). No repo's README is changed.
- The steps were read from GitHub's files, not followed: tg-10 does that, and comes before the pages go in.

## Seen on the way
- The saved `PriorityTube.oxtstack` holds an older script than priority_tube.livecodescript: the popup colour of 12 Dec is missing in it.
- LIB_ig3d and Vibecode3D: the leftover commits of 22 Dec (0076, 0072) merged 23 Dec.

## Next
tg-10 (the first pages' steps followed on a fresh computer), and the bubbles at the bottom of the tube.

## The owner's first look, 23 Dec about 03:35: the Menu Screen Maker (picture in LIB_LLMOUT/Read/Menu_Maker_Python)
- Overlay examples were not in the Data folder: now in LIB_SCREENS Data/Default/MyGame/Screens. A click on an overlay picked the menu's line: fixed (Python).
- The list took no typing: Python sent no textChanged: fixed. New, his wish: a click picks a line, a right click turns it into a field and back (Mk.ListMode, t125).
- The red window = Python's script errors. Both fixed. They now go to xtalk_py/run_files/app_errors.log at once: READ IT each session.
- He can not send a note from the Maker: no note key there yet (offered).
- Branch in LIB_SCREENS: `list-and-overlays`. He went on to the Project Map: watch for notes.

## Second round, 23 Dec about 04:00
- Snow and sparkles were not drawn in Python (markerPoints): fixed, the overlay runs. BitEditor's lag (3.1 s a click, all script): tube x1-22 at the bottom, ISSUES 0094.
- His notes from the games: ISSUES 0095 (glow panel, full screen, sound), 0096 (Entity Editor takes the window). Not started.
- "Less responsive, WSL?": partly. A drawn frame hidden: 6-15 ms in WSL, 2-7 ms with Windows' own Python; and my tests were loading the PC while he tried.
  DO NOT run test sets while he tests. Way out, not begun: the apps run by Windows' Python, as the raylib examples are (tools/windows_copy.py; imgui-bundle needed).
- After the push: all tests 285 of 287 (0074, 0075), games 65 of 67 as before. The lit share of the games' pictures is about 20% higher than in the survey of 02:55: not the engine (old and
  new draw the same, side by side), but the window size 0.85 saved at 03:27 while the owner played (My Games/Vibecode3D/Config/screens.txt). The survey reads his real settings: compare
  only runs made with the same ones.

## STATUS, the owner's word of 23 Dec: looked over ONCE, NOT READY TO SHIP
- The Python apps had one pass by the owner. Not every game was tried ("I don't think I tested every game"). Do not call them finished, in a post or a README.
- More finds are expected. In the tube, bottom, in this order: x1-22 BitEditor lag, x1-23 color picker, s1-35 the overlay's own fade and effects (his thought:
  Entity Component System), cg-01 Comfy Games asks for its paths and saves them. ISSUES 0095, 0096 wait too.
- Fixed on the way: Comfy Games' "Make a new one" did nothing in Python (the outer quotes of a cmd line).

## MERGED + PUSHED 23 Dec on the owner's word (first-pages stays a branch until tg-10)
