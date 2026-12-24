# HANDOFF 22 Dec 2026 (Opus): tg-02 every test set, BUILT (branches all-tests, not merged). START HERE

The one before: HANDOFF_2026-12-22_ENGINE_TABLE.md (tg-01, branch engine-table; LIB_SYSTEM's all-tests sits on top of it).

## What there is
- `LIB_SYSTEM/tools/run_all_tests.sh` (`--list`, `--only WORD`, `--no-mcp`): 277 parts, 6 at a time (LIB_AUDIO t78-t83 one after another: they share a folder), about 6 minutes:
  212 xTalk test bodies on OXT-Beyond (and 9.6.3 where the test says `--engine both`), 33 Python checks, 21 LIB_SCREENS tests in the
  Python engine, 10 through LIB_MCP's Windows standalone one at a time (skipped if it does not answer: never started by the runner).
  Summary: `LIB_SYSTEM/TESTS_LAST_RUN.md`; whole outputs in ~/projects/logs/tests_<stamp>/.
- Last run: 272 ok; the 5 others ticketed: 0072 (t56 x2: its GUI stack was removed; retire or repoint = his call), 0074 (t48, shell
  empty after deleting the Hunter player, Beyond only), 0075 (t104 in Python: error text without LiveCode numbers), 0076
  (LIB_ig3d Vibecode3D_core: `the stacks in use` does not compile; his 12 Nov file: fix or move = his call).
- New 0077: the contract words file is stale and a `function Game.OnSetting` row would make a broken word: don't regenerate until decided.
- LIB_ALPHA 7c: run it before every merge; "Not ok without a ticket" must be 0.

## Fixed (all stale tests, none in game code)
t15 t21 t23 t26 t33-t36 (alias line), t82 (stand-ins), t48 (project engine, not V:'s older one), t17 t30 t39 t46 t62 (old counts / files /
names), LIB_AUDIO t83 (shared folder) + t85_seed (fresh folder), LIB_RTS t_rts_demo, LIB_EDITOR pick_speed + e13_test.sh (265 is right),
LIB_COMFY remix kit anchor (grenade copied the shot's Sparks line), xtalk_py start/stop player (do nothing, as both engines measured).
Tickets closed: 0005 0006 0011 0021 0065.

## Branches (all `all-tests`): LIB_SYSTEM, LIB_AUDIO, LIB_RTS, LIB_EDITOR, LIB_COMFY (kit), xtalk_py (player commands)
OXT-BEYOND/tests is not a git repo: its changed tests are only on disk (originals in OXT-BEYOND/tests/_backup_22dec/ and
the session scratchpad).

## Next
His look (and his calls on 0072, 0076, 0077), then tg-03 (xRay games in the bench from ENGINE_TABLE.md).

## Later the same night (his word)
t56 retired (both copies in tests/retired/, ISSUES 0072 closed); LIB_ig3d Vibecode3D_core fixed (ISSUES 0076). Last run 273 of 275,
the 2 others ticketed (0074, 0075). He clears tg-03 next.
