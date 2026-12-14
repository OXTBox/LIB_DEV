# Handoff: menu screens, next is vector letters, s1-22 (written 13 Dec 2026, late)

It takes the place of `HANDOFF_2026-12-13_NIGHT.md` (now in `Previous_Handoffs/`).

## First thing
1. `python3 -I LIB_DEV/tools/for_review.py feedback` (the owner's notes and the tube), then the end of
   `LIB_LLMIN/LIB_GAMES/GAME_NOTES.txt`.
2. The session maps, on a new branch in LIB_VectorMap: `python3 -I LIB_VectorMap/tools/make_vectormap.py --all-sessions`, then
   `python3 -I LIB_VectorMap/tools/make_grid.py`. Never `--force` while a session runs.
3. Read `LIB_SCREENS/VECTOR_TEXT_PLAN.md` (the next step), then `LIB_SCREENS/MENU_SCREENS_BIG_PLAN.md`: the steps, the owner's answers, what is done and measured, and "Later: overlays". Actions: the table near the end of
   `LIB_SCREENS/MENU_SCREEN_MAKER_PLAN.md`.

## Where things stand
- Everything of 13 Dec is merged and pushed on the owner's word: LIB_SCREENS, LIB_DEV, LIB_SYSTEM, LIB_VectorMap, and two posts in LIB_PUBLIC.
  Only the vector letters plan came after that: branch `vector-text-plan` in LIB_SCREENS and LIB_DEV, not merged, not pushed.
- Done: s1-03, s1-04, s1-05, and s1-20 (a real game plays under the menu). The owner: "everything is looking excellent".
- The owner saved a second menu of their own, `Data/Default/MyGame/Screens/Antack_Main_Menu.txt`.
- Not ours to touch: uncommitted files in LIB_BIT (3), LIB_CITY (2), LIB_COMFY (7).
- Old branches may go once the session that used them is frozen in LIB_VectorMap and they are in main. Frozen already (12 Dec):
  `popup-ink` (LIB_AUDIO, LIB_DEV, LIB_EDITOR, LIB_EMITTERS, LIB_GIF, LIB_GUI, LIB_ig3d, Vibecode3D, xt3D_Raylib_Livecode_Bridge),
  `menu-contrast` (LIB_MENU), `lock-messages` (LIB_SYSTEM, xtalk_py), `glyph-pictures` (xtalk_py), `session-maps-12dec`
  (LIB_VectorMap), `handoff-12dec` (LIB_DEV). After the next freeze, those of 13 Dec:
  `menu-maker-plan`, `menu-maker-1`, `menu-maker-2`, `menu-maker-game` (LIB_SCREENS), `menu-maker-plan`, `game-under-menu` (LIB_DEV),
  `issue-0059-message-lock` (LIB_SYSTEM), `session-maps-13dec`, `session-maps-13dec-2` (LIB_VectorMap).

## The Menu Screen Maker (`LIB_SCREENS/menu_maker/`)
| File | What |
|---|---|
| `Menu_Screen_Maker_Launcher.livecode` | what the owner opens |
| `Menu_Screen_Maker.livecode` | the window. **Its layout is the owner's: never rebuild it, never move or restyle a control in it** |
| `maker_script.livecodescript` | its script: edit this one |
| `put_script.py` | puts the script into the stack and adds a new step's controls once |
| `game_under.livecodescript` | the script of the hidden stack `MkGame` that plays a game under the menu |

- **New controls of a step:** a handler of their own (as `Mk.AddLook`, `Mk.AddGame`), called from `Mk.AddNew` when the window's `uMakerParts` doesn't
  name the part, ending in `Mk.PartDone`. Free places: under Glow (x 4 to 234, from y 354), under the list (x 250 to 400, from y 226).
  t92 counts the new controls (14 today).
- **The library does the work** (`default/lib_screens.livecodescript`, its head lists every call): `Screens.BuildMenu`, `Screens.MenuHost`,
  `Screens.MenuKey`, `Screens.LightMenu`, `Screens.PickMenu`, `Screens.MenuCheck`. A game will call the same ones.
- One menu is on the screen at a time. The lit item is kept when the picture is made anew. `Screens.LightMenu` only changes the two
  items concerned, so it is safe inside an item's own message.
- **A game under the menu:** `Mk.LoadGame(name)` makes the hidden stack, with the game's script on its card; in that copy `the keysDown` is
  read from the recording. Lines are drawn into group `MkGame`, between `Picture` and `ScreensMenu`. It reports with `Mk.GameSays`. `Mk.NoGame` takes
  it all away, and the libraries it brought in. Escape is caught in the Maker's `rawKeyDown`, or the engine would end the game.

Tests, all passing on 13 Dec (the last plays all 62 games, about 90 s an engine):

    python3 -I OXT-BEYOND/tests/oxt_headless.py --engine both LIB_SCREENS/tests/t90_menu_maker_library.txt
    python3 -I OXT-BEYOND/tests/oxt_headless.py --engine both LIB_SCREENS/tests/t91_menu_maker.txt
    python3 -I LIB_SCREENS/tests/t92_maker_keeps_layout.py
    python3 -I OXT-BEYOND/tests/oxt_headless.py --engine both LIB_SCREENS/tests/t93_game_under_menu.txt

Never tried by me: a game for longer than a few seconds, the Maker in LiveCode's own editor, the Python window.

## Next: s1-22, vector letters as the default (about 3 h)
**Read `LIB_SCREENS/VECTOR_TEXT_PLAN.md` first**: the owner's idea, what we have, the window, the file, how it is built. In short:
- The wireframe letters of the games' own screens become the default lettering of a menu, and the fallback when a font is missing.
- Tabs **VECTOR | FONT** switch between two sets of controls. In VECTOR, Font is a list of ways to draw letters with lines. The FONT side stays as it is, and old
  menu files stay FONT menus. SCRIPT (s1-14) becomes a third tab later.
- The letters go into `lib_screens` itself (the Maker has no engine loaded until a game plays). Start from `Term.Font` in
  `LIB_GAMES/Vibecode3D_Games/Sequencer/sequencer.livecodescript`: the engine's shapes plus the brackets and signs it lacks.
- Begin with five styles (Plain, Bold, Wide, Slanted, 3D wire), show them to the owner over a game, then add more.
- An unfilled graphic only feels a click on its lines: each item needs a see-through rectangle for the mouse.
- The owner's controls are not moved. Show the owner where the tabs go before building much on it.
- Branch `menu-maker-vector`, from main (bring `vector-text-plan` in first: this note and the plan are on it, in LIB_DEV and LIB_SCREENS, not merged).
- **Font files wait** (tube s1-23). Tried on 13 Dec: `start using font file` loads an uninstalled font from a local drive, and fails from `\\wsl$`.

## After that: s1-06, ready-made actions and grey items (about 1.5 h)
- Branch `menu-maker-3`, from main once vector letters are in.
- What an item does is a `do:` column in its line of the file (`Exit    do: exit`). The reader keeps it already, in the item's `rest`.
- The actions are lines in a text file the tool reads, with the three dot menu's names, ending in the same handler in the Game Player.
  An action no game answers says so.
- Grey: an item says what it needs (`needs: saved game`), the game answers yes or no, and the arrows skip it.
  `Screens.MenuCanLight` is the one place that decides what the arrows may stop on.
- In the picture a pick only says what it would do (`Mk.PicturePicked`). The chosen item is the line the cursor is in.
- **Try it on the owner's own menu.** `Antack_Main_Menu.txt` has EASY, MEDIUM, HARD, TRAINER, EXIT: choices only that game knows. So beside the
  ready-made actions there has to be one like "tell the game", with the item's id. Antack's own title screen has the same words
  (`Vibecode3D_Play_Antack.livecodescript`, the `switch` near line 337; its last one is QUIT, not EXIT).
- **The owner, 13 Dec: nothing ever happens in the main design view.** A pick there only says what it would do, also with a game loaded.

## Later: overlays (tube s1-21)
The menu entry is there and says it comes later. The questions to settle with the owner first are in the big plan.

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
- **A live look without blocking the owner:** save a trial copy of the Maker under another stack name; open it, measure and delete it inside one
  `run_code`. The owner's own window is left alone and no question waits for them.
- A game that ends starts again after 1.5 s (`Under.Begin`). One that ended at once would go round and round; none does today.

## House rules
A branch for each piece of work; merge only on the owner's word, push only on "push", and every push gets a post (`LIB_BAT/forum_post.py`).
New files go on the review list (`LIB_DEV/tools/for_review.py add`, full path). Plain words, no git talk with the owner.
