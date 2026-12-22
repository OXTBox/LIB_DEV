# HANDOFF 21 Dec 2026, sixth (Opus): s1-02 the title card. START HERE

MERGED + PUSHED 21 Dec night on the owner's word ("perfect, merge and push!"). Was built on branches `title-card` in LIB_SCREENS, LIB_DEV,
LIB_GAMES, LIB_ig3d and xt3D_Raylib_Livecode_Bridge (its main is `master`). Tube bubble s1-02 done. (Earlier: not merged, not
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

## Later the same evening: the keepsake look (owner: "looks right, apply it to all menus, save the previous style as an example")
- Our menus wear the keepsake look (the old Vibecode3D Title card / PauseMenuGroup): black Ebrima letters, no boxes, the green glow
  draws them; lit = dark green letters, a bigger light glow. default_pause.txt, default_title.txt, uDead_pause.txt,
  games/GAMES_menu.txt (still vector letters). The ready-made screens and option pages have no look lines: they wear the pause
  screen's. His own example menus (Data/Default/MyGame/Screens) are untouched.
- The old look kept as examples: Data/Default/MyGame/Screens/Green_Boxes_Pause_Example.txt, Green_Boxes_Title_Example.txt,
  Green_Games_List_Example.txt.
- New menu file lines: `title glow  r,g,b  size n` (blue-grey 121,126,180 size 30) and `title pulse  on` (the keepsake's TitleGlow:
  size 22..35 two a step every 100 ms, colour drifting within 40 of the file's). Without a title glow, title and hint glow as the lines.
- His notes from Corridor Lab, fixed: (1) the ... could not be clicked over the title card: the click landed on the menu's veil and
  the menu kept it; now a click beside every line goes to the host (Screens.MenuMiss -> the Game Player opens the ...). This was
  true of the pause screen too. (2) no roll-over on the title card: a menu with one line shows it unlit until the mouse is on it
  (or a key is pressed); Return still plays. (3) the title's slowly changing glow = `title pulse`.
- Maker: "As the pause screen" also takes the title glow; its newest-library check knows Screens.FrameGlow / MenuDimmed.
- Tests: t122 now 25 checks (OXT-Beyond, 9.6.3, Python); t108 checks the boxes with the green example; t102, t109, t111 and the
  bench pause test updated to the new colours. Whole LIB_SCREENS set + bridge bench tests: all pass, both engines.
- Trap: in the Python runtime `the long id of the target` has no stack: a test clicking a stack that is not the default one fails.

## DeepDive (his note, 21 Dec night: "a preferences GUI appears on Escape, needs to be arrived at by a pause menu option")
- LIB_SCREENS Data/GUI/Menus/DeepDive_pause.txt: the default pause + PREFERENCES (a page: Most air, Danger, + the page's Back).
- `set: game:<name>` lines go to the game: function Game.OnSetting pName, pStep (LIB_ig3d ENGINE_CONTRACT.md; Game Player + bench).
- DeepDive (LIB_GAMES branch title-card): Game.OnSetting (air 2 s a step, danger 10 %), P = the pause screen, no panel in the
  Game Player / bench (Dive.HostMenus); the panel stays for other hosts. Still kept for the session only, as before.
- Tests: LIB_SCREENS t123 (9 checks, three engines); OXT-BEYOND/tests/t76 updated (not in git).
