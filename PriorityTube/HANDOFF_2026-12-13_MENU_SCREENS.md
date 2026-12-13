# Handoff: menu screens, next is s1-05 (written 13 Dec 2026, afternoon)

It takes the place of `HANDOFF_2026-12-13_MENU_MAKER.md` (now in `Previous_Handoffs/`).

## Update 13 Dec, later: s1-05 is built, waits for the owner's look
Branch `menu-maker-2` in LIB_SCREENS (on `menu-maker-1`); what it does and what was measured: the end of `MENU_SCREENS_BIG_PLAN.md`. t83 to t92 pass.
Still open: the colour chooser and the effects over a moving game, both in a real OXT-Beyond window. The tube's s1-05 is left open until the
owner has looked. After that: s1-06 (ready-made actions, grey items). New controls of a later step go into `Mk.AddNew` with a part name of their own.

## First thing
1. `python3 -I LIB_DEV/tools/for_review.py feedback` (the owner's notes and the tube), then the end of
   `LIB_LLMIN/LIB_GAMES/GAME_NOTES.txt`.
2. The session maps:
   `python3 -I LIB_VectorMap/tools/make_vectormap.py --all-sessions`, then `python3 -I LIB_VectorMap/tools/make_grid.py`.
   Commit them on `session-maps-13dec`. Never `--force` while a session runs.
3. Read `LIB_SCREENS/MENU_SCREENS_BIG_PLAN.md` (the steps and the owner's answers). The design and file format are in
   `LIB_SCREENS/MENU_SCREEN_MAKER_PLAN.md`.

## Where things stand
- **Nothing of 13 Dec is merged or pushed.** The owner has not said "merge". They said of step 1 "looking good".
- The tube was rev 92 when this was written. Top: s1-05, then s1-06 to s1-19 in plan order, then s1-02 (title cards).

| Repo | Branch | Holds |
|---|---|---|
| LIB_SCREENS | `menu-maker-1` (on top of `menu-maker-plan`) | the Menu Screen Maker, the builder in `lib_screens`, both plans, tests |
| LIB_DEV | `menu-maker-plan` | the tube's bubbles, this handoff |
| LIB_SYSTEM | `issue-0059-message-lock` | ticket 0059, STATUS |
| LIB_VectorMap | `session-maps-13dec` | the maps of 12 Dec |

- Not ours to touch: uncommitted files in LIB_BIT (3), LIB_CITY (2), LIB_COMFY (7); they were there before.
- The 12 Dec maps are frozen, so these old branches may go, each after checking that it is in main: `popup-ink` (LIB_AUDIO, LIB_DEV,
  LIB_EDITOR, LIB_EMITTERS, LIB_GIF, LIB_GUI, LIB_ig3d, Vibecode3D, xt3D_Raylib_Livecode_Bridge), `menu-contrast` (LIB_MENU),
  `lock-messages` (LIB_SYSTEM, xtalk_py), `glyph-pictures` (xtalk_py), `session-maps-12dec` (LIB_VectorMap), `handoff-12dec` (LIB_DEV).

## The Menu Screen Maker (`LIB_SCREENS/menu_maker/`)
| File | What |
|---|---|
| `Menu_Screen_Maker_Launcher.livecode` | what the owner opens |
| `Menu_Screen_Maker.livecode` | the window. **Its layout is the owner's: never rebuild it, never move or restyle a control in it** |
| `maker_script.livecodescript` | its script: edit this one |
| `put_script.py` | puts the script into the stack, touches no control; stops if the script was changed inside the stack |

- The Maker should be closed in the IDE before `put_script.py`: an older open copy saved afterwards brings the old script back.
- The picture is drawn by `Screens.BuildMenu` in `default/lib_screens.livecodescript`, the call a game will use. `Screens.ShowPause`
  stays as it is until s1-16.
- The owner sends layout changes as lists of properties (rect, scrollbarWidth, textSize): set exactly those. The `-` and `+` above the list
  went on their word; those beside Size and Line height stayed.

Tests, all passing on 13 Dec:

    python3 -I OXT-BEYOND/tests/oxt_headless.py --engine both LIB_SCREENS/tests/t90_menu_maker_library.txt
    python3 -I OXT-BEYOND/tests/oxt_headless.py --engine both LIB_SCREENS/tests/t91_menu_maker.txt
    python3 -I LIB_SCREENS/tests/t92_maker_keeps_layout.py

Never tried by me: the File and Anchor menus and the file dialogs by hand, Ctrl S with the edit tool, LiveCode's own IDE, the Python
window. (The owner did save a menu, `BottomCentered_Pause.txt`, so saving works for them.)

## Next: s1-05, colours, shadow, glow, the lit item (about 2 h)
- Branch `menu-maker-2`, from `menu-maker-1`.
- A switch Normal / Lit says which look the options change. For each: colour; shadow and glow each on/off, colour, size. **Very few controls**
  and one look for all items, the owner's words.
- In the picture: arrows, Enter and the mouse move the lit item and pick it. A pick only says what it would do. Arrow keys
  inside a text box keep working as they do now.
- New controls go into the free space under Anchor, or under the now shorter list. Add them once, only when missing (today `Mk.Build` runs only on
  an empty stack, so this needs a small "add what is missing" handler), then put the result into the owner's stack.
- The file: `lit color`, `shadow`, `glow`, `lit shadow`, `lit glow`. The reader already keeps lines it doesn't know, so old files stay good.
  Add the new keys to `kMenuKeys`, `Screens.MenuCheck` and `Screens.MenuText`.
- 3D is dark copies behind the words: a glow goes on the deepest copy, or it covers the others.
- Measure text effects over a moving game, and look at the colour chooser in OXT-Beyond; neither is known yet.

## Easy to trip over
- `unlock messages` in a helper undoes the caller's lock (ISSUES 0059). Keep the old value of `the lockMessages` and set it back.
- `go card "X"`, never `go card "X" of me`. A one-line `if` directly before an `else` is an error.
- OXT-Beyond keeps the first copy of a library it loaded: before a live try, `stop using` and delete stack `LIB_SCREENS`.
- In OXT-Beyond, clicks by script only work with the browse tool (`choose browse tool`).
- `answer`, `ask` and file dialogs hang with no window: tests call `Mk.LoadFile`, `Mk.SaveFile` and `Mk.Picked` instead.
- The test machine has no Arial, so a "no font" note comes first in the status line there.
- **The GIF test** (twelve full-size GIFs from `\\wsl$` in one moving group) held OXT-Beyond for many minutes and never gave an answer; the cause is
  not known. For s1-10: one small GIF at a time, with a time limit in the loop. Three trial small GIFs (240 x 160) were 13, 72 and 161 KB.

## House rules
A branch for each piece of work; merge only on the owner's word, push only on "push", and every push gets a post (`LIB_BAT/forum_post.py`).
New files go on the review list (`LIB_DEV/tools/for_review.py add`, full path). Plain words, no git talk with the owner.
