# HANDOFF 21 Dec 2026, sixth (Opus): s1-02 the title card. START HERE

BUILT on branches `title-card` in LIB_SCREENS, LIB_DEV and xt3D_Raylib_Livecode_Bridge (its main is `master`). Not merged, not
pushed: waits for the owner's look. The tube bubble s1-02 stays open until then. The owner picked s1-02 over s1-33 and s1-23 this session.

## The owner's answers (21 Dec)
- MAIN stops the game; PLAY starts it over.
- A game opens on its title card only if it has its own (`<Game>_title.txt`).
- The ready-made card: the game's name and PLAY, nothing else ("keep it simple and elegant"; the rest is on the pause screen and
  the ... menu).

## Look at it
Game Player (any game): Escape, MAIN (asks "Are you sure?"), Yes: the game's name and PLAY over the darkened game. Escape does nothing
there; Return / a click on PLAY starts the game over. Same in the xRay bench (painted).
To see a game open on its own card: copy `LIB_SCREENS/Data/GUI/Menus/default_title.txt` to `Documents/Data/GUI/Menus/<Game>_title.txt`
(e.g. `BatDuel_title.txt`) and open that game.

## Changed
- LIB_SCREENS: `Data/GUI/Menus/default_title.txt` (new); `default_pause.txt` + `uDead_pause.txt` MAIN above EXIT; pause lines 52 high
  (were 58), boxes 46 (were 52), so seven lines fit the bench's 720 x 540 view; lib_screens kAskFirst += main; menu_actions.txt
  `main`, `play`; PLAN.md step 8; MANIFEST.md.
- LIB_DEV `livecode/game_player.livecodescript`: Player.TitleUp / TitlePlay / TitleMenu / OwnTitle / TitleWords / TitleShown.
- Bridge `testbench/xt3d_testBench_lib_mcp.livecodescript`: xbTitleUp / xbTitlePlay / xbTitleMenu / xbOwnTitle / xbTitleWords.
- Tests: LIB_SCREENS `tests/t122_title_card.txt` (20 checks, OXT-Beyond + 9.6.3 + Python), t108 / t111 (MAIN in the lines);
  bridge `tests/title_card_bench_headless.txt` (12 checks, both engines).

## Traps met
- A menu file with no `letters font` line draws its title in vector lines: there is no ScreensTitle button to read.
- A bench test that unpauses needs the engine library in use (xbTogglePause calls Vibe.Go).
- Bench tests that look for lib_screens above the bench don't run in the Python runtime (on main as well).

## Next in the tube
After his look: merge on his word; then s1-23 (fonts) or s1-33 (mouse lag), his choice.
