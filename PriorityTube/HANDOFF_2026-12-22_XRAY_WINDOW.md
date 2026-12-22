# HANDOFF 22 Dec 2026 (Opus): tg-03 every game in the real xRay window, BUILT (branch xray-bench-all, not merged). START HERE

The one before: HANDOFF_2026-12-22_ALL_TESTS.md (tg-02). This LIB_DEV branch sits on engine-table.

## What there is
- xt3D_Raylib_Livecode_Bridge branch `xray-bench-all` (on master): docs/XRAY_WINDOW_RUN.md = the results + every game's row +
  his three-game check; tools/xray_games_window.py (the runner: OPENS A WINDOW, only with his OK).
- Logs + pictures (bench stack only): ~/projects/logs/xray_window_2026-12-22/ (games.jsonl, shots/). The full-run pause pictures
  are from BEFORE the glow fix (only RESUME shows); xr_pause_fix4.png, xr_p_*.png, xr_title.png are after.

## The answer
64 of 67 play in LiveCode + xt3d.dll with no error. Simple_Test2 / demo: the known "Next Preset" bug (his word). DotMazeLean
(and Canyon in a first try) once gave no answer for ~80 s; reruns ok; the Games list was up after, so the window was likely in use.

## Fixed
- Pause screen + title card were black on black in xRay (keepsake look: letters drawn by their glow; xbPaintText never drew the
  glow). Now painted; seen right in BatDuel, DeepDive, uDead, title card.
- xbPaintMenu keeps a paint error (xbPaintError()) and no longer skips EndTextureMode.
- tools/gamebench never starts a second bench while one runs (it had: two windows, the first unreachable).
Tests: whole run_all_tests.sh 273/275 (2 others = 0074, 0075). GAMES list also seen right after the fix.
Tickets (LIB_SYSTEM branch xray-bench-all, on all-tests): 0078 glow (fixed), 0079 gamebench (fixed), 0080 greyed lines (open),
0081 two stalls (open, not explained), 0082 robot plays wrote 171 play_record lines + 67 last.state in his REAL Documents (his word).
ENGINE_TABLE.md's tg-03 section is hand-added: tools/engine_table.py would drop it when the table is written again.

## His word needed
- His three in the window (docs/XRAY_WINDOW_RUN.md, last section): Squad Buggy, Deep Dive, Canyon suggested.
- Greyed menu lines (EFFECTS, CONTROLS when a game lacks them) are invisible in both engines: grey glow or grey letters?
- Simple_Test2 / demo "Next Preset".
- Merge.

## Traps learned
- `item 5 of pLine` after `set the itemDel to comma` reads the wrong piece: read every tab item before switching back.
- gamebench ping fails while the bench is busy for long; never treat that as "not running".

## Next
tg-04 (tickets 0038 0041 0042, a true STATUS.md), after his look.

## After his look (22 Dec, morning)
His word: stalls were him (0081 closed); Simple_Test2/demo stay; robot lines out of play_record.txt (193 out, his 6 kept, backup in
logs/xray_window_2026-12-22); greyed lines grey, no glow (LIB_SCREENS branch xray-bench-all, 0080); his three plays as expected;
glow "intense and ugly": now a real bold font + a soft blurred glow (bridge, kMenuGlow* constants), the first try kept as the look
hardglowglitchpixel (bridge docs/looks/hardglowglitchpixel, `global gMenuGlowStyle`). NOT merged: his word "don't merge yet".
Trap: the whole-picture neon pass adds each colour again (x 2.6): menu words are drawn darker first (xbNeonActive).
Trap: the bench he opened keeps its old script until `tools/gamebench reload`; LIB_SCREENS needs stop using + delete stack too.
