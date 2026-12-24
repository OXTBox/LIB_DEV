# HANDOFF 20 Dec 2026, s1-21 step 1 (Opus): overlays in the Menu Screen Maker. START HERE

MERGED and PUSHED 20 Dec on the owner's word ("looks great, merge, clear the priority tube bubble, write the handoff and push"),
with a post (LIB_PUBLIC/posts/2026-12-20_overlays.md). LIB_SCREENS, LIB_DEV, LIB_SYSTEM (ISSUES 0068), xtalk_py, LIB_PUBLIC.
The s1-21 bubble is done and off the tube (tube rev 151). The later steps of s1-21 are bubbles s1-27 to s1-32.

## Next
The top of the Priority Tube: **s1-25**, real game test: uDead plays itself through, giving the menus real levels, characters
and high scores (plan: LIB_SCREENS/MENU_SCREENS_BIG_PLAN.md). Then hl-01 (Hiding review), s1-23 (fonts that travel with a game).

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
- Tests: t115 (48 checks), both engines. All 30 LIB_SCREENS tests pass on both engines (t93 and t96 updated for the new parts).
  In Python: 16 clean, as before; t115 needs the binary Maker stack, like t91.
- DotMaze measured headless: 19 fps with or without the overlay.

- Also covered: a console line with a mistake sets the Maker back as the default stack; the console started after a game keeps
  working when the game goes (lib_console and lib_suggest are not counted as the game's); with Fade above 0 a click on the veil
  still reaches the overlay item under it (but the veil dims the overlay too); an overlay file's own fade is set to 0; the console
  is hidden at open and attached once a session (its properties are saved with the window).

## Not tried
Nothing was seen in a real window: the F4 key, real clicks and hover over the overlay, the "ask" after Does > Console line.
Every check ran hidden, on both engines.

## The owner's answer, 20 Dec (after the push)
"A click should go to a menu if a menu is on the screen. Then the overlay. I think it depends on what's under the mouse and/or
screen partitions if the overlay is some kind of tool palette, top of the screen menu, or GUI application features. Ah we are
into LIB_GUI territory, I think." So step 1's "game first" is to be turned round (bubble s1-27); the rule by screen parts is
noted in LIB_GUI/NEXT.md. The rest of s1-21 became bubbles s1-27 to s1-32 (below).

## The owner's second answer, 20 Dec (evening): yes, console lines may run in the Maker's picture
"It's always meant to be a consistent console GUI available from every screen of a standalone game (or any app). An average
user should be able to find their way around modifying games (or the app/document) with what is available and an LLM or
dedicated person or persons should be able to make a whole game (or app/document) directly from the console, if one wished to
watch/log/interact with that in real time." New bubble **ac-01 App-Console Review/Plan**, bottom of the tube (their word).
For now the primary interface of this engine/app is mouse, keyboard, and Claude Code in the Terminal.

## Questions for the owner (asked 20 Dec; both answered above)
- "The game first": I read it as the click going to the game, and then also to the overlay or menu item under it. Right?
- An overlay's console lines really run in the Maker. Before this, nothing an item does ever happened in the design view (their
  rule of 13 Dec). Is that exception all right for overlays?

## Also (xtalk_py, branch window-bounding-rect)
LIB_LLMIN/LIB_DEV/GAME_PLAYER_ERRORS.txt, today 4:19: Canyon, opening the Entity Editor: `unknown property "the windowboundingrect"`.
Python now answers 0,0,1536,816. That value is a guess, not measured. 280 of 280 stack checks pass. Not played again.

## Not yet: the next steps of s1-21, now bubbles s1-27 click order, s1-28 sparkles and snow, s1-29 live mouse, s1-30 aiming ship, s1-31 Game Player, s1-32 LLM field
- Effects: sparkles, snow, a ship that aims at the mouse and shoots the clicked words. The console lines give a start.
- The game gets real clicks but not the live mouse position. Its keys still come from the recording.
- No overlays in the Game Player yet (a game's own overlay file). No LLM comment field taking the mouse.
