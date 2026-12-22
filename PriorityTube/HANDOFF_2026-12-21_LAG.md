# HANDOFF 21 Dec 2026, seventh (Opus): s1-33 the mouse lag test. START HERE

MERGED + PUSHED 22 Dec on the owner's word: he ran it and found no lag at all ("close this chapter for now"). Tube s1-33 done.
He felt NO lag. His clicks were by accident or to end the test (his word, 22 Dec): the marks in the files mean nothing.
Measured message waits only: under 0.5 ms up to ~700 flakes + 350 sparkles (menu alone), a few ms past 900 + 450.
Open: ISSUES 0073 (one file written twice).
The one before: HANDOFF_2026-12-21_TITLE.md (merged + pushed, discussion 42).

## Run it (the owner)
Close and reopen the Menu Screen Maker (LIB_SCREENS/menu_maker/Menu_Screen_Maker_Launcher.livecode). Pick a game in the Game tab
(or none, to measure the menu alone). Effects > **Mouse lag test...**. Then roll the mouse over the menu, top line to bottom line:
every time adds 50 flakes and 25 sparkles (past the usual most of 200). Click the picture ONCE at the first lag you feel, ONCE MORE
when it is too awful: that ends it. Escape (or Effects > Stop the mouse lag test) ends it with what there is. The menu's own snow and
sparkles come back after.
The file: Documents/My Games/Vibecode3D/LagTest/lag_<date>_<time>.txt, a line a level: flakes, sparkles, drawn as, the game's points,
fps, ms a frame, how late a message came (average, most; a probe every 20 ms: a mouseMove waits as long), and the marks.
Worth a second run with F4 `Screens.EffectDraw "lines"` (the old way of drawing them) to compare.

## Not tried
Claude saw no real window. Headless the waits are near 0 (nothing is painted), so only his run tells where the lag is.

## Tests
LIB_SCREENS t124 (both engines): levels by roll over, the cap lifted and put back, marks, Escape, the file, a game's fps in the rows.
Maker / effects tests t90, t91, t105, t107, t109, t114, t115, t117-t121: pass.
