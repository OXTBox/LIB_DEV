# HANDOFF 21 Dec 2026, second (Opus): s1-28, snow and sparkles. START HERE

MERGED and PUSHED 21 Dec on the owner's word (LIB_SCREENS, LIB_DEV, LIB_SYSTEM, LIB_PUBLIC), with a post
(LIB_PUBLIC/posts/2026-12-21_snow_and_sparkles.md). The bubble s1-28 is done and off the tube. V: is not refreshed. The one before: HANDOFF_2026-12-21.md.

## Look at it
Close and reopen the Menu Screen Maker first (LIB_SCREENS/menu_maker/Menu_Screen_Maker_Launcher.livecode).
1. Game tab: pick a game. Menu tab: **Effects**, under Frame: Snow. Then Sparkles, Many, Sparkles on the words only.
2. File > Load... > Overlay: `LIB_SCREENS/tests/fixtures/Overlay_snow.txt`. It snows; click SNOW, SPARKLES, MORE SNOW.
3. F4, type `Screens.Effect "snow", 200`.

To judge: is it smooth in a real window; are the flakes the right size and speed; should sparkles lie over the words (now under them,
so the words stay clear and keep the mouse)?

## The owner's first look, 21 Dec: "Busy overlay does slow and/or interfere with the mouseover menu response"
Done: markers (one graphic, a point a flake), the snow moves in the game's own repaint, the lit line follows the mouse at every step of the
game. Numbers: the plan's s1-28 part. To compare in a real window: F4, `Screens.EffectDraw "lines"`, then "markers". MERGED. The owner after that: still "a bit
of a drag" with MORE SNOW and sparkles both on, not as much as before; menus won't be that busy, so no more work on it now. Later: bubble
s1-33 (bottom of the tube), a live window that gets busier at every roll over, the owner clicks at the first lag and again when it is too awful.

## What there is
LIB_SCREENS/MENU_SCREENS_BIG_PLAN.md, the part s1-28; the head of default/lib_screens.livecodescript, SNOW AND SPARKLES.

## Tests
All LIB_SCREENS tests t83 to t118 on OXT-Beyond and LiveCode 9.6.3, headless: no failures. t92 (the owner's layout stays): passes.
Python: a small check and one hidden picture of DotMaze with snow: drawn right.
t89_glow_per_game_xray.py fails 9 checks, on main too: Python can't find xt3d_SetTraceLogFile (not from this work, not looked into).
DotMaze's usual play in the Maker is over after about 2.6 s and starts again 1.5 s later, also without effects: a test that
clicks it must wait for a running game.

## Not tried
Claude saw no real window (OXT-Beyond was not running). The xRay bench: Screens.MenuScene gives it the lines, nobody has seen them there.

## Next in the tube
s1-30 the ship that aims and shoots the clicked words, s1-31 overlays in the Game Player.
