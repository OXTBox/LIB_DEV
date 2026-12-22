# HANDOFF 21 Dec 2026, fourth (Opus): s1-34 three more games shoot the words, s1-31 overlays in the Game Player. START HERE

**21 Dec evening: the owner tried the games ("works great"); s1-30, s1-34 and s1-31 MERGED to main and PUSHED (post 2026-12-21_ships_shoot_the_words.md). Next: hl-01.**

**Owner after the push, real window:** Squad Buggy shoots at everything, overlay lines too (ISSUES 0071, seen now). A bit of lag between click and game update while snow falls: fine for them, "some people are hypersensitive to FPS", noted on s1-33. "No bug there I think."

`ship-shoots` (s1-30) is MERGED to main in six repos on the owner's word; not pushed (no word on push).
Both new pieces are BUILT and wait for the owner's look; not merged, not pushed. The bubbles s1-34 and s1-31 stay open until then.
- s1-34: branch `ship-shoots-2` (LIB_GAMES, LIB_SCREENS, LIB_ig3d).
- s1-31: branch `player-overlays` (LIB_SCREENS, LIB_DEV, LIB_ig3d, LIB_SYSTEM, xt3D_Raylib_Livecode_Bridge: its main branch is `master`). It lies on top of
  ship-shoots-2, so merging it brings both; LIB_GAMES has only ship-shoots-2.

## Look at it: s1-34
Close and reopen the Menu Screen Maker (LIB_SCREENS/menu_maker/Menu_Screen_Maker_Launcher.livecode). Menu tab: Effects > The ship shoots the words.
Game tab:
1. **CityShield**: the cross is at the mouse; a shot goes up from the nearest block. Beside the words: a burst.
2. **BatDuel**: the bat follows the mouse and throws a ball at the word. Beside the words: it serves (by itself after a second).
3. **SquadBuggy**: the gun shoots; the play goes on driving. The button held beside the words keeps firing.
Nothing is lost meanwhile: no block, no point, no soldier. The timing is Rock Field's (4 to 10 steps); Bat Duel's shots all take the longest, 0.3 s: the bat
stands far from the words.

## Look at it: s1-31
Start any game in the Game Player (GAME_Browser). F4, then paste:

    Player.OverlayTry "//wsl$/Ubuntu/home/igame3d/projects/LIB_SCREENS/tests/fixtures/Overlay_snow.txt"

Escape gives the keys back to the game. Click its lines; click beside them: the game's; Escape: the pause menu over it, the snow
stands still; ... > Hide overlay / Show overlay.
To give a game one for good: make it in the Maker, save it as `<Game>_overlay.txt` (BatDuel_overlay.txt) in Documents/Data/GUI/Menus. No game of ours
has one, so nothing changes until then. In the xt3d bench: `xbOverlayTry "<file>"` in its console while a game plays.

## How it works
- lib_screens, "A GAME'S OVERLAY" in its header: Screens.OverlayFile / Open / Close / Click / Runs / Scene ... A second copy of the library (hidden
  stack "ScreensOverlayLib") draws it, as in the Maker; both players only call these. Not a `default_overlay.txt`: only a game's own name counts.
- `do: console line  runs: ...` runs as if typed in the console; the answer shows for 2.5 s when the console is hidden. Other actions are the pause
  menu's (Restart and Exit ask first), the rest go to the game's <Prefix>.MenuPick.
- It takes no keys, wears no Fade, runs no menu script of its own. "shots on" does nothing here: the player steers the ship.

## Tests
- t120 (three games, both engines), t121 (the player; OXT-Beyond, 9.6.3 and the Python window), overlay_bench_headless.txt (the bench, no raylib): no failures.
- The three games by themselves, old script beside new, 1500 steps, 3 seeds: the same play.
- All LIB_SCREENS tests t83 to t121, t_dotmaze_dots, the bench's four headless tests, t70 (6 games, OXT-Beyond only), pick_games, shape_games: no failures.

- Squad Buggy in the player, headless: 11.4 and 11.6 ms a drawing without an overlay, both 11.7 with the snow one.
- Game Player and bench read their scripts from the files at every start: nothing to rebuild.

## Claude's own choices, to judge
City Shield: bursts are free, no block falls. Bat Duel: serves by itself, the computer can't score. Squad Buggy: goes on driving, nobody falls.
The overlay: a click on it does nothing while the game is paused; the bench keeps the game's own glow under it.

## Not tried
- No real window was seen (OXT-Beyond was not running, asked again at the end): not the shots, not the overlay in the player. The bench's overlay as raylib draws it: not seen.
- A game that reads the mouse button itself (Squad Buggy) also fires at a click on an overlay line in the Game Player: ISSUES 0071.
- The Python window with shots. V: not refreshed.

## Next in the tube
hl-01, the Hiding review (every game with buildings or a map).
