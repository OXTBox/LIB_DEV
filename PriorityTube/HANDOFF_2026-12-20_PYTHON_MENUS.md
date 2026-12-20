# HANDOFF 20 Dec 2026, s1-19 (Opus): the menu screens in the Python window. START HERE

MERGED and PUSHED 20 Dec on the owner's word, with a post (LIB_PUBLIC/posts/2026-12-20_menus_in_the_python_window.md). xtalk_py, LIB_SYSTEM, LIB_DEV. LIB_SCREENS is unchanged.

## Look at it
    ~/projects/xtalk_py/tools/play_xt.sh GameList          the GAMES list: glows, moving pictures
    ~/projects/xtalk_py/tools/play_xt.sh SquadBuggy        a game: Escape = the pause menu, its Screen and Sound pages
Any game's name works. This is the real Game Player (GL.Open) in the Python window; `tools/xtpy` still plays through the xRay bench.

## What there is now
- The pause menu, option pages, GAMES list and the nine ready-made screens draw in the Python window, with their glows. ISSUES 0066 fixed; 0064: the pause menu
  fixed, the stray lines not seen again (cause not proven).
- A GIF given to an image plays, as in LiveCode (`xtalk/stack/pictures.py`, our own reader, plain Python). A still menu sleeps (0.1% of a core);
  one playing GIF with a glow took 18% without the graphics card, and draws only when its frame changes.
- Every font on the computer can be used. Checked against the real Windows LiveCode: widths 2 to 8% narrower than its own
  (Arial, Consolas and the like were up to 32% too wide before). This changes such text in every stack, not only the menus.
- The language nearer to LiveCode, each measured in 9.6.3 and OXT-Beyond (docs/LIVECODE_FACTS.md, last part): step -1, sort, lineOffset and its
  family, delete stack, a command returning an array, errors through dispatch, measureText, and more.

## The owner's look, 20 Dec
- Played GameList for 3 minutes, no script error. "The Menu for the 3 Dot Menu in XTplay popups buried about 80% under the right side of the screen."
  Mended: a popup menu and its submenus stay inside the window, in every stack. Pause, Resume and Window size picked in it, hidden, at their scale 1.25.
  Their second look: "menu fit and submenus fit, merge and push!"

## Tests
- `tools/run_xtalk_tests.py --view FILES` runs the LIB_SCREENS tests (the same text files) in Python, side by side.
- 29 of them: 16 clean. The others:
  - t91, t93, t105, t107, t109, and the ends of t100 and t114: they need the binary Menu_Screen_Maker.livecode, which Python cannot read (it now says so). NOT run.
  - t85: expects no screen, we have one. t95: its own helper uses `export snapshot`, not built in Python.
  - t104, one check: a mistake while a menu's own script runs is caught, but its line number is not known.
  - t100's "a step under 33 ms" fails when many tests run at once; alone it takes 12 to 13 ms.
- xtalk_py's own nine test files pass; the stack one grew from 254 to 279 checks.
- All 67 games through the xRay bench, old version beside new: every one starts and plays its 600 frames, the same picture, no new error; Sonnet
  Glaze lost its error (`ceil`). Simple_Test2 and demo have the error they had. The old stacks in XTJSON: one differs, GAD_WORKING_03_16_2026: its
  New Game button now gets further, into parts of its script that neither version can read.

## Not tried
- A shown window: every picture was taken from a hidden one. The start command was tried hidden, with the graphics card: 37 to 38 fps.
- Full screen, the Maker. (Picking a game in the list, playing, closing it and coming back: tried, hidden, works.)

## Left open
- Sound in the Python Game Player: still silent. its AUDIO.livecode is a binary stack, which Python cannot read, and the way
  LIB_AUDIO builds one itself needs `place` (a group on a card), not built here.
- blendLevel on buttons, fields, scrollbars and groups (ISSUES 0034). `export snapshot`.
- V: is not refreshed.

## Next
s1-21 (Menu Screen Maker: overlays), the top of the Priority Tube.
