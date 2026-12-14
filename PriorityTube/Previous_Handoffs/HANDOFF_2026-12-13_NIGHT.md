# Handoff: menu screens, next is s1-06 (written 13 Dec 2026, night)

It takes the place of `HANDOFF_2026-12-13_MENU_SCREENS.md` (now in `Previous_Handoffs/`).

## Update, later that night: a game plays under the menu, waits for the owner's look
LIB_SCREENS branch `menu-maker-game`, LIB_DEV branch `game-under-menu` (tube, this note); not merged, not pushed. What it does and what was measured: the
end of `MENU_SCREENS_BIG_PLAN.md`. The colour chooser works (the owner), and effects over a moving game cost no frames. Start s1-06 from `menu-maker-game`,
or from main once it is merged. Overlays are tube s1-21, later.

## First thing
1. `python3 -I LIB_DEV/tools/for_review.py feedback` (the owner's notes and the tube), then the end of
   `LIB_LLMIN/LIB_GAMES/GAME_NOTES.txt`.
2. The session maps, on a new branch in LIB_VectorMap: `python3 -I LIB_VectorMap/tools/make_vectormap.py --all-sessions`, then
   `python3 -I LIB_VectorMap/tools/make_grid.py`. Never `--force` while a session runs.
3. Read `LIB_SCREENS/MENU_SCREENS_BIG_PLAN.md`: the steps, the owner's answers, and what is done. Actions: the table near the end of
   `LIB_SCREENS/MENU_SCREEN_MAKER_PLAN.md`.

## Where things stand
- Everything of 13 Dec is merged and pushed on the owner's word: LIB_SCREENS, LIB_DEV, LIB_SYSTEM, LIB_VectorMap, and the post in LIB_PUBLIC
  (`posts/2026-12-13_menu_screen_maker.md`).
- s1-03, s1-04 and s1-05 are done. The owner on s1-05: "looking great".
- Not ours to touch: uncommitted files in LIB_BIT (3), LIB_CITY (2), LIB_COMFY (7).
- Old branches may go once the session that used them is frozen in LIB_VectorMap and they are in main. Frozen already (12 Dec):
  `popup-ink` (LIB_AUDIO, LIB_DEV, LIB_EDITOR, LIB_EMITTERS, LIB_GIF, LIB_GUI, LIB_ig3d, Vibecode3D, xt3D_Raylib_Livecode_Bridge),
  `menu-contrast` (LIB_MENU), `lock-messages` (LIB_SYSTEM, xtalk_py), `glyph-pictures` (xtalk_py), `session-maps-12dec`
  (LIB_VectorMap), `handoff-12dec` (LIB_DEV). Those of 13 Dec (`menu-maker-plan`, `menu-maker-1`, `menu-maker-2`,
  `issue-0059-message-lock`, `session-maps-13dec`) after the next freeze.

## The Menu Screen Maker (`LIB_SCREENS/menu_maker/`)
| File | What |
|---|---|
| `Menu_Screen_Maker_Launcher.livecode` | what the owner opens |
| `Menu_Screen_Maker.livecode` | the window. **Its layout is the owner's: never rebuild it, never move or restyle a control in it** |
| `maker_script.livecodescript` | its script: edit this one |
| `put_script.py` | puts the script into the stack and adds a new step's controls once |

- **New controls of a step** go into `Mk.AddNew`, under a part name of their own (s1-05's is `look`; the window's `uMakerParts` keeps the
  list). It leaves after the first part today: give each part its own `if`. Free places: under Glow (x 4 to 234, from y 354), and
  under the list (x 250 to 400, from y 226).
- **The library does the work** (`default/lib_screens.livecodescript`, its head lists every call): `Screens.BuildMenu`, `Screens.MenuHost`,
  `Screens.MenuKey`, `Screens.LightMenu`, `Screens.PickMenu`, `Screens.MenuCheck`. A game will call the same ones.
- One menu is on the screen at a time. The lit item is kept when the picture is made anew. `Screens.LightMenu` only changes the two
  items concerned, so it is safe inside an item's own message.

Tests, all passing on 13 Dec:

    python3 -I OXT-BEYOND/tests/oxt_headless.py --engine both LIB_SCREENS/tests/t90_menu_maker_library.txt
    python3 -I OXT-BEYOND/tests/oxt_headless.py --engine both LIB_SCREENS/tests/t91_menu_maker.txt
    python3 -I LIB_SCREENS/tests/t92_maker_keeps_layout.py

Never tried by me: the colour chooser, effects over a moving game in a real window, keys and mouse by hand, the File and Anchor
menus and file dialogs by hand, the Python window. With no window, effects on six items add about 3 ms to a full drawing.

## Next: s1-06, ready-made actions and grey items (about 1.5 h)
- Branch `menu-maker-3`, from main.
- What an item does is a `do:` column in its line of the file (`Exit    do: exit`). The reader keeps it already, in the item's `rest`.
- The actions are lines in a text file the tool reads, with the three dot menu's names, ending in the same handler in the Game Player.
  An action no game answers says so.
- Grey: an item says what it needs (`needs: saved game`), the game answers yes or no, and the arrows skip it.
  `Screens.MenuCanLight` is the one place that decides what the arrows may stop on.
- In the picture a pick only says what it would do (`Mk.PicturePicked`). The chosen item is the line the cursor is in.

## Easy to trip over
- **An open Maker window in OXT-Beyond holds the old script.** It happened on 13 Dec: an older copy was saved over the new file. Before a
  commit or a merge look at `git status`; compare the controls before putting the file back, it may be a layout change of the owner's.
- Closing a stack through the OXT-Beyond bridge asks the owner and blocks the bridge until they answer. Say so to them at once.
- An empty `label` shows the button's name: set `showName` to false. Tests with no window did not show it, the real window did.
- `unlock messages` in a helper undoes the caller's lock (ISSUES 0059). Keep the old value of `the lockMessages` and set it back.
- `go card "X"`, never `go card "X" of me`. A one-line `if` directly before an `else` is an error.
- In OXT-Beyond, clicks by script only work with the browse tool (`choose browse tool`).
- `answer`, `ask` and file dialogs hang with no window: tests call `Mk.LoadFile`, `Mk.SaveFile`, `Mk.Picked`, `Mk.SetColor` instead.
- The test machine has no Arial, so a "no font" note comes first in the status line there.
- **The GIF test** (twelve full-size GIFs from `\\wsl$` in one moving group) held OXT-Beyond for many minutes; the cause is not known.
  For s1-10: one small GIF at a time, with a time limit in the loop.

## House rules
A branch for each piece of work; merge only on the owner's word, push only on "push", and every push gets a post (`LIB_BAT/forum_post.py`).
New files go on the review list (`LIB_DEV/tools/for_review.py add`, full path). Plain words, no git talk with the owner.
