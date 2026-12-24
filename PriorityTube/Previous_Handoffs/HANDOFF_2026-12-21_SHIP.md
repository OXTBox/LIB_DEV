# HANDOFF 21 Dec 2026, third (Opus): s1-30, the ship shoots the clicked words. (newer: HANDOFF_2026-12-21_OVERLAY_PLAYER.md)

BUILT on branches `ship-shoots` (LIB_SCREENS, LIB_GAMES, LIB_ig3d, LIB_DEV, LIB_SYSTEM, Vibecode3D: one line of notes). The owner has looked, 21 Dec: "Looks great, better than I expected.
Timing is fine." MERGED to main 21 Dec on their word, not pushed. The bubble s1-30 is done. The one before: HANDOFF_2026-12-21_SNOW.md.

## Look at it
Close and reopen the Menu Screen Maker first (LIB_SCREENS/menu_maker/Menu_Screen_Maker_Launcher.livecode).
1. Game tab: RockField. Menu tab: **Effects**, under Frame: **The ship shoots the words**.
2. Move the mouse over the picture: the ship turns to it. Click a word: a shot flies there, the word bursts, and then it is picked.
3. Click beside the words: an ordinary shot, at the rocks.
4. File > Load... > Overlay: `LIB_SCREENS/tests/fixtures/Overlay_shots.txt`: its words are shot too; SHOOT THE WORDS turns it off and on.

To judge: is the shot too fast to see (0.1 to 0.3 s); is the burst right (half a second, the word's own lines); is it annoying that a pick waits
for the shot; the ship can lie under the words, since the menu and the ship's start are both in the middle.

## How it works
- A line of the menu file, `shots on` (written only when on), as snow is. Off in every menu there is. Console: `Screens.Effect "shots"`.
- While it is on and the mouse is on the picture, the mouse has the ship: the recording's keys and clicks are left out and no rock hurts it. Mouse off
  the picture: the recorded play goes on.
- The click stays the menu's. The Maker tells the game where the word is (`Game.OnMenuShot`), the game says when its shot is there
  (`Menu.ShotLands`), the word bursts and is picked. Nothing heard for 0.9 s: picked anyway. A game that can't, or stands still: picked at once.
- Another game joins with two handlers, `Game.OnMenuAim` and `Game.OnMenuShot`: LIB_ig3d/ENGINE_CONTRACT.md, the messages table. Rock Field shows how.
- Return on a lit line picks at once, without a shot.

## Tests
New: t119 (both engines). All LIB_SCREENS text tests t83 to t119, LIB_DEV t_dotmaze_dots, LIB_GAMES run_tests: no failures, headless. Rock Field by itself:
1500 steps with the same keys and the same chance, old script against new: the same play.
Rock Field in the Game Player checks (t70, pick_games, shape_games) and hidden in the Python window: fine. The menu library in Python: 19 tests, only the
two failures known from HANDOFF_2026-12-20_PYTHON_MENUS.md (t104, t85). The contract's word files are made anew (LIB_ig3d make_names.py), 65 of 65.
t89_glow_per_game_xray.py: 1 failure, "Audio.Fill: can't find handler start" (lib_audio in Python; not a file of this work, not looked into).
Traps: `pLayer` and `tHere` can't be names in xTalk (now in livecode-gotchas.md); a new window ends the game under the menu (ISSUES 0070).

## Not tried
Claude saw no real window (OXT-Beyond was not running). xRay and the Python window: not tried with shots. V: not refreshed.

## The next games, the owner's yes of 21 Dec
"Your three game candidates for next menu interaction are great": City Shield, Bat Duel, Squad Buggy. Bubble s1-34. Keep the timing as it is.

## Next in the tube
s1-31, overlays in the Game Player; s1-34, the three games (the Tube app places it).
