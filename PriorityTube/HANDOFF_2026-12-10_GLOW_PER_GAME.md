# Handoff: f1-07, a glow setting per game (written 9 Dec 2026, late; for 10 Dec)

The owner, 9 Dec: "oh is that global for all games?" Yes, it is. He agreed to the proposal below with "okay write
the handoff for that... we'll get on that tomorrow." f1-07 is now at the top of the tube.

## Where things stand (all MERGED + PUSHED 9 Dec; post LIB_PUBLIC/posts/2026-12-09_neon_glow_and_glow_panel.md, OXTBox discussion 8)

- **xRay (the xt3d bench), `xt3D_Raylib_Livecode_Bridge/testbench/xt3d_testBench_lib_mcp.livecodescript`:**
  - `xbShrink` runs the glow pass.
  - The user's values come in through `on Screens.Glow pOn, pAmount, pSize, pLines, pWipe`.
  - `xbApplyGlow` runs at each game start (from `xbPlayFile`, after `xbApplyVolumes`) and calls `Screens.ApplyGlow`.
  - `Screens.GlowOpen` opens the panel over image "view".
  - TRY = `Screens.GlowTry`.
  - Locals: `sNeonUserOn`, `sNeonAmount`, `sNeonSigma`, `sNeonLines`, `sNeonUserWipe`.
  - The game's own name is `sGameName` (set in `xbPlayFile`).
- **Game Player, `LIB_DEV/livecode/game_player.livecodescript`:**
  - `Player.ApplyGlow` runs after `Game.OnStart`, and only when saved settings exist.
  - `on Screens.Glow` dispatches `Neon.User` to card 1.
  - `on Screens.GlowOpen` opens the "xt" panel (rows GLOW, AMOUNT, SIZE).
  - The game's name is `the uGame of me`. CHECK that it matches xRay's `sGameName` for the same game (e.g.
    "DodgeTunnel"); if not, settle on one key (the game's prefix or its file name).
- **XT engine, `Vibecode3D/livecode/VIBECODE3D_LIB_MCP_11_11_2026_647PM.livecodescript` (CRLF):**
  - `Neon.User pOn, pAmount, pSize`.
  - `vibe_engine_xt3d` is GENERATED from it: run `xt3D_Raylib_Livecode_Bridge/tools/make_vibe_xt3d.py`, never
    hand-edit.
- **Panel, `LIB_SCREENS/default/lib_screens.livecodescript`, section "the glow panel":**
  - `Screens.GlowSettings()`, `Screens.SetGlow`, `Screens.ApplyGlow pTarget [, pIfSaved]`.
  - `Screens.ShowGlow pCard, pTarget, pRect, pKind`, `Screens.GlowDo` (rows "on,amount,size,lines,wipe";
    buttons TRY / DEFAULTS / CLOSE).
  - Saved in LIB_CONFIG section **"neon"**: `Documents/My Games/Vibecode3D/Config/neon.txt`.
  - **His own file holds amount 150, size 6, lines true, on true, wipe game (11:21 pm, 9 Dec). Never overwrite it in
    tests.**

## Agreed design (what he said yes to)

- **His current settings stay the default** for every game.
- **New panel row "THIS GAME ONLY": off / on.**
  - Turning it on copies the current default values into that game's own section. From then on, changes in that
    game are kept for that game alone.
  - Turning it off deletes that game's section, so the game follows the default again ("FOR ALL GAMES").
- **His settings stay above any game's own.** A game's own wish (`Neon.Glow false/strength`, `Loading.Wipe`) only
  shows where he hasn't chosen: wipe "game", amount as a multiplier of the game's strength. That is already how it
  works; keep it.

## Steps

1. **LIB_CONFIG:** add `Config.Clear pSection`, which deletes the section's file and its cache. Add it to t86.
2. **LIB_SCREENS:**
   - `Screens.GlowGame pKey`: the host says which game is on, before `ShowGlow` / `ApplyGlow`.
   - The section for a game is `"neon_" & pKey`. `Config.File` turns any odd character into `_`.
   - `GlowSettings` reads the game's section when it has keys, else "neon". `SetGlow` writes to whichever is in
     use.
   - New row "game" (label THIS GAME ONLY, values ON / OFF). Keep it out of `kGlowRows`' save loop: it isn't a
     value, it's which section is in use.
   - DEFAULTS: clears the section in use.
   - `pIfSaved` (Game Player): true when either section has keys.
3. **Hosts:** call `Screens.GlowGame` with the game's key in `xbApplyGlow` / `Screens.GlowOpen` (bench) and in
   `Player.ApplyGlow` / `Screens.GlowOpen` (Game Player).
4. **Tests:** extend `LIB_SCREENS/tests/t88_glow_panel.txt`, or make t89 (check the number is free in LIB_SCREENS
   and OXT-BEYOND/tests).
   - Run with `python3 -I ~/projects/OXT-BEYOND/tests/oxt_headless.py --engine both FILE`.
   - Always `Config.UseFolder` a scratch folder, and check his real neon.txt is unchanged.
   - Cases: game A only, game B still default; turning A back off; DEFAULTS in A; a new window of A takes A's
     values; Game Player and bench both.
5. **Run the regression set:**
   - LIB_SCREENS t83 t84 t85 t87 t88.
   - OXT-BEYOND t84_neon_reveal.
   - `xtalk_py/tests/test_xt3d.py` (383).
   - `xtalk_py/tools/native_sigs.py`: should say "same". Update SIGS only if `xbDrawGame` changed.
   - Glow-off byte check: `LIB_GIF/settings/neon_try_off.txt --new`, then `cmp` against
     `GIF_LOGS/NEON_TRY_OFF_12_09_2026-0001`.
6. **Step 2 of f1-07, the galleries again with the glow on:**
   - FIRST make gif_log pin its own glow values, so his personal neon.txt never leaks into a public gallery: either
     `Config.UseFolder` a log folder, or pass fixed values through `Screens.Glow` (amount 100, size 2, lines false).
     Add settings keys for them if he wants a different look.
   - Then rerun the galleries with `neon: on` (new log GIF_LOG_..._0002) and write the page. GIFs stay local; only
     his picks go online.
7. Linter before compiling: `python3 -I OXT-BEYOND/tests/xtalk_lint.py FILE`. A one-line `if ... then x`
   followed by `else` binds wrongly. This hit 4 times on 9 Dec, including nested ones.

## Ask him first

- Should the per-game choice also be offered for the volumes, the window size or full screen, or only the glow?
- Gallery look: his values or the standard ones (100%, 2, as drawn)? Recommend the standard ones, and say so on
  the page.

## Known, not done

- Lantern Ladders: the radial wipe starts in the middle. `xbNeonSpot` got no screen spot; the cause hasn't been
  looked into.
- Installed copies (V:) need `LIB_SHADERS/shaders` packed beside the bench, or the glow is quietly off.
- The Game Player panel has only been checked by test, never seen as a picture. Have a look via the hidden Python
  engine or `look_at_card`.
- m1-01 (LIB_MENU menu-contrast) is rank 2. LIB_MENU is still checked out on `menu-contrast`, waiting for his
  look.

House rules for the session: branches per repo (`glow-per-game`); merge only on his word; push only on "push", and
every push gets a post (`LIB_BAT/forum_post.py changes` first). Register new files with `LIB_DEV/tools/for_review.py`.
Plain words, no git lingo, and be gentle.
