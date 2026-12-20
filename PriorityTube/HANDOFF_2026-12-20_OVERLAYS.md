# HANDOFF 20 Dec 2026, s1-21 step 1 (Opus): overlays in the Menu Screen Maker. START HERE

NOT merged, NOT pushed: branch `overlays` in LIB_SCREENS, branch `window-bounding-rect` in xtalk_py. They wait for the owner's look.

## Decided with the owner (20 Dec)
- An overlay is **a menu file**, shown over the game, under the menu.
- It may **send console lines**. What the owner first had in mind: effects, "like the game's spaceship pointing at the mouse and
  shooting at the text the player clicks on, or adding some sparkles or snowflakes". The console key: F4, as in the Game Player
  (they offered Ctrl+~, Ctrl+M or an F key).
- The mouse: **the game first**, unless the command line / LLM comment field is open.

## Look at it
Open `LIB_SCREENS/menu_maker/Menu_Screen_Maker_Launcher.livecode`. File > Load... > Game (DotMaze), then the Overlay tab > Load
overlay... > `LIB_SCREENS/tests/fixtures/Overlay_example.txt`. Click SPARKLE (puts 42) or WHERE AM I (the game's card name).
F4 shows the console; type `put the short name of this card` and press Return.
To make an overlay: write it as a menu (New), pick an item, Does > Anything else > Console line, type the line, save.

## What there is
- Overlay tab: Load overlay..., No overlay, Console (F4). Its tooltip gives the mouse rule.
- A second copy of lib_screens draws the overlay (hidden stack "MkOverlay", group "ScreensOverlay"), so fonts, glows, pictures and
  the lit line all work. New in lib_screens: Screens.SetLayer, Screens.SetHome; a control of another copy no longer counts as the
  menu's own.
- menu_actions.txt: `console line` (who: console). In the file it reads `do: console line  runs: <the line>`. Two spaces inside a
  line become one.
- game_under: Under.Click (a real click becomes the game's Game.OnClick) and Under.DoHere (console lines run in the game).
- Tests: t115 (39 checks), both engines. All 30 LIB_SCREENS tests pass on both engines (t93 and t96 updated for the new parts).
  In Python: 16 clean, as before; t115 needs the binary Maker stack, like t91.
- DotMaze measured headless: 19 fps with or without the overlay.

## Also (xtalk_py, branch window-bounding-rect)
LIB_LLMIN/LIB_DEV/GAME_PLAYER_ERRORS.txt, today 4:19: Canyon, opening the Entity Editor: `unknown property "the windowboundingrect"`.
Python now answers 0,0,1536,816. That value is a guess, not measured. 280 of 280 stack checks pass. Not played again.

## Not yet (the next steps of s1-21)
- Effects: sparkles, snow, a ship that aims at the mouse and shoots the clicked words. The console lines give a start.
- The game gets real clicks but not the live mouse position. Its keys still come from the recording.
- No overlays in the Game Player yet (a game's own overlay file). No LLM comment field taking the mouse.
