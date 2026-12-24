# HANDOFF 20 Dec 2026, s1-18 (Opus): the ready-made screens. START HERE

MERGED and PUSHED 20 Dec on the owner's word, with a post (LIB_PUBLIC/posts/2026-12-20_ready_made_screens.md) (branch `ready-screens` in LIB_SCREENS, LIB_DEV, LIB_PUBLIC, LIB_SYSTEM).

## What there is
- Nine screens, text files in `LIB_SCREENS/Data/GUI/Menus` (`default_game_over.txt` ... `default_credits.txt`). What a game answers for each: the MANIFEST.md there.
- The Maker: File > Start from > (a name). A new menu without a file; Save proposes its own name (Game_over.txt). A screen saved by the Maker keeps its own look when a menu opens it; ours wear the menu's.
- An item's Does has them too (Choose: Levels, Characters, Difficulty, Saved games, Save as; Read: High scores, How to play, Credits): a pick opens the
  screen over the menu, in its look.
- New in a menu file: `text: yes` = only words, never lit (credits, scores). The arrows and Page keys scroll such a page. In the Maker: Does > Only words, never lit.
- "and is a line for each" has two more: Your score, The game's keys.
- Back with nothing behind it is told to the host: over the pause screen the Game Player goes on with the game, else the game hears it (t97).
- The long pages show a scroll bar also when the pause screen has none.
- Mended on the way: a page file's own `line height` was lost; "Its page file > Choose a file..." refused menu files (.txt).

## Tests
`LIB_SCREENS/tests/t114_ready_screens.txt`, 81 checks an engine, all pass (OXT-Beyond and 9.6.3, no window): every file reads, has all its letters, opens from the
pause screen in its look and stays on the screen, picks tell the host, words are skipped, keys scroll, the Maker starts from each, and the painted (xRay) drawing of one.
One clean run of everything before the Back lines went: 2259 checks, none fails; after that t103, t108, t110, t111, t114 again; t92 (the window's layout) too.

## Not tried
A real window (how it looks, the File menu itself), a real game opening one, the xRay bench, the Python window, an installed copy (the installer's list has the files; not run).

## The owner's look, 20 Dec: "the menus look great"
No Back line in the ready-made screens: Escape goes back. Play again starts without a question. The Screen, Sound and Controls pages still have BACK.

## Next
s1-19 (Python window). s1-25 (uDead) is the first game to answer these lists. V: is not refreshed.
