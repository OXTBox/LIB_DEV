# Handoff: the Menu Screen Maker is next (written 12 Dec 2026, late night)

## Update 13 Dec: step 1 is BUILT, not merged, not pushed
LIB_SCREENS branch `menu-maker-1` (on top of `menu-maker-plan`). Tests t90 + t91 pass in both engines; typed and clicked in the
real OXT-Beyond window. Not tried: the File and Anchor popups and the file dialogs by hand, LiveCode's own IDE, the Python window.
Waits for the owner's look; then step 2 (colours, shadow, glow, Normal / Lit, keys in the picture) on `menu-maker-2`.
Session maps of 12 Dec are on LIB_VectorMap `session-maps-13dec`.

## Update 13 Dec, later: s1-04 is done, next is s1-05 (colours, shadow, glow, the lit item)
The tool is now `menu_maker/Menu_Screen_Maker.livecode` (the owner's layout lives there: never rebuild it, never move a control);
edit `maker_script.livecodescript`, then `python3 -I menu_maker/put_script.py`. Close the stack in the IDE first. New controls for
s1-05 are added once, only when missing. The GIF test let go of OXT-Beyond by itself or by the owner's hand; its cause is still open.
The owner's answers about the game list are in the big plan.

## Update 13 Dec, afternoon: the owner said step 1 is "looking good" and yes to every idea
Work from the top of the tube: **s1-04 first** (the tool becomes a real stack, so the owner's layout changes are kept), then s1-05...s1-19.
Plan: `LIB_SCREENS/MENU_SCREENS_BIG_PLAN.md` (branch `menu-maker-1`; 4 questions with defaults at its end). Not merged, not pushed.
The owner's save of the tool lost their layout (a script file can't hold it): a smaller list + 12 px bottom bar, put into the script by hand.
Trap: a test with twelve full-size GIFs (loaded from \\wsl$, playing in a moving group) held OXT-Beyond for many minutes and never
answered; the cause is not known. Test one small GIF at a time, with a time limit in the loop.

## First thing every session
    python3 -I LIB_VectorMap/tools/make_vectormap.py --all-sessions
    python3 -I LIB_VectorMap/tools/make_grid.py
Commit the new maps on a branch. Never --force while a session runs. Once the 12 Dec session is frozen, these merged
branches can be deleted: `popup-ink` (LIB_AUDIO, LIB_DEV, LIB_EDITOR, LIB_EMITTERS, LIB_GIF, LIB_GUI, LIB_ig3d,
Vibecode3D, xt3D_Raylib_Livecode_Bridge), `menu-contrast` (LIB_MENU), `lock-messages` (LIB_SYSTEM, xtalk_py),
`glyph-pictures` (xtalk_py), `session-maps-12dec` (LIB_VectorMap), `handoff-12dec` (LIB_DEV).

## Where things stand
- All work of 12 Dec is MERGED + PUSHED, post: https://github.com/orgs/OXTBox/discussions/13. The owner tried the Energy
  Editor's About button: it is there and works. Menu colours are settled: no more menu edits.
- f1-12, f1-13, m1-01 are done.
- The owner took f1-14, f1-15, f1-16 and n-78f67f16 off the tube: don't work on them.
- NOT merged, NOT pushed, only a plan and this handoff: branch `menu-maker-plan` in LIB_SCREENS and LIB_DEV.

## Next: s1-03, the Menu Screen Maker (top of the tube)
1. Read `LIB_SCREENS/MENU_SCREEN_MAKER_PLAN.md`. It has the sketch, the design, the steps, and the owner's answers (13 Dec) at the end.
2. The answers in short: ready-made actions yes, with the three dot menu's items among them and later character, level and
   save / load menus; a very small set of effect controls; all items look the same. Claude's guesses at what else is missing are
   listed under them: ask the owner which to keep, no need to wait for it.
3. Build **step 1**: list, font, size, style, align, text height, anchor, the live picture, save and load. Branch `menu-maker-1`,
   in `LIB_SCREENS/menu_maker/`. The builder goes into `LIB_SCREENS/default/lib_screens.livecodescript`; leave
   `Screens.ShowPause` as it is until step 5.
4. Test with no window in both engines (`OXT-BEYOND/tests/oxt_headless.py --engine both`), then the owner's look.

The sketch: `LIB_LLMOUT/Read/LIB_XTJSON/Example_Menu_Screen_Maker.livecode`; read out in `XTJSON/Example_Menu_Screen_Maker/`.

Easy to trip over:
- A script with a mistake replaces the good one without a sound: check it on a spare hidden button first, read `the result`.
- `the formattedWidth` of a graphic stops with an error (348); fields and buttons answer it. Their effects are fine.
- The sketch's align buttons each toggle alone: only one of the three may be on.
- Open question: the hidden Python window's picture of the Energy Editor's About screen missed the return button, which is
  there in the real window. The owner's guess: the lowest 10% or so of the window isn't captured. Not checked. Check it before
  trusting Python pictures of menus.
- Pictures without a window: `export snapshot from card 1 of stack X to tData as PNG` works in both headless engines.

## After that (the owner's order, rev 85)
2 s1-02 title cards (make them with the new tool, after its step 3). 3 p1-30 Probe and Cone story note. 4 a1-03 sound tuning.
5 lo-01 LibreOffice research: its own idea, kept apart from p1-34 (the spreadsheet that turns into games) by the owner's word.

Known and older: LIB_ig3d's `Vibecode3D_core` doesn't compile on its own, so t85 shows one failure. Uncommitted files in LIB_BIT (3),
LIB_CITY (2) and LIB_COMFY (7) were there before this work and were left alone.

House rules: a branch per piece of work; merge only on the owner's word; push only on "push", and every push gets a post
(`LIB_BAT/forum_post.py`). New files on the review list (`LIB_DEV/tools/for_review.py add`, full path). Plain words.
