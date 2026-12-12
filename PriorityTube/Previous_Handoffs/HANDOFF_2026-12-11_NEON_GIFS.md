# Handoff: f1-18, re-create the xt3d neon GIFs (written 10 Dec 2026, for 11 Dec)

The owner, 10 Dec: the Glow panel "works as expected"; add "Re-create xt3d Neon Gifs" to the tube, hand off for
tomorrow, merge and push. f1-18 is at the top of the tube. Nothing is recorded yet.

## Where things stand

- f1-07 is done: THIS GAME ONLY in the Glow panel, MERGED + PUSHED 10 Dec (LIB_CONFIG, LIB_SCREENS, LIB_DEV, the
  xt3d bridge, Vibecode3D, xtalk_py, LIB_GIF, LIB_SYSTEM). Post: `LIB_PUBLIC/posts/2026-12-10_glow_this_game_only.md`.
- The recorder is ready. `gif_log.py` pins every game to the standard settings (`standard_settings`), so his own
  glow never gets into a GIF. Proven byte for byte with planted settings and a control run.

## His answers (10 Dec)

1. **Gallery look: the standard one.** Glow 100%, size 2, lines as drawn, each game's own wipe. Say so on the page.
2. **Per-game choice: only the glow for now.** Not volumes, window size or full screen.

## Steps

1. New branch in LIB_GIF: `neon-gallery`. New file `settings/neon_gallery.txt`: a copy of `settings/giant_gallery.txt`
   (KEEP its `answers Thrmnlra:` line) with these changed:
   - `output: GIF_NEON`
   - `title: Neon Gallery: every game in xRay, the glow at its standard look (100%, size 2, lines as drawn)`
   - `examples: none`, `games: all`, `tools: none`
   - `neon: on`
   The glow belongs to the bench, so only games get it: the raylib examples draw in their own way and would come out
   the same as before. That is why they are left out.
2. Three games first (a copy of the file with `games: VectorToss, MeadowMarsh, DotMazeLean`, another `output:`).
   Compare with `GIF_LOGS/NEON_TRY_ON_12_10_2026-0002` (same look, 10 seconds instead of 15).
3. The full run, about 67 games, in the background (from `~/projects/LIB_GIF`):
   `~/projects/xtalk_py/.venv/bin/python -I python/gif_log.py settings/neon_gallery.txt --new`
   If it stops, the same command without `--new` carries on. The old one (294 items) took 25 minutes; glow GIFs
   are bigger (Meadow Marsh, 10 seconds: 3.9 MB), so look at the disk first.
4. Check: every game has its GIF; read TIMINGS.md for errors and for "never seemed to play"; look at a page or two.
   The page must show the title line, which says the look.
5. `gif_log.py shrink GIF_NEON_12_11_2026-0001` (recipe F, his choice of 3 Dec; the log itself is not changed).
6. Tell him where the page is (the Windows path the recorder prints). His picks only go online: that is f1-16.

## Keep

- The old logs stay (he removes them himself). Never put a log into git.
- He does not want some genre names on his games: `tags/game_styles.txt` is his list.
- Today's three trial logs can go when he says: `GIF_TOOLS_TRY_12_10_2026-0001`, `NEON_TRY_OFF_12_10_2026-0003`,
  `NEON_TRY_ON_12_10_2026-0002` (step 2 uses the last one).

## Known, not done

- Lantern Ladders: the radial wipe starts in the middle (the player's place on screen isn't found). Not looked into.
- Installed copies (V:) need `LIB_SHADERS/shaders` packed beside the bench, or the glow is quietly off.
- `delete file` in the Python windows now really deletes (ISSUES 0056); tested on a scratch file only.
- After this: m1-01 (LIB_MENU), still checked out on `menu-contrast`, waiting for his look.

House rules: a branch per piece of work; merge only on his word; push only on "push", and every push gets a post.
New files go on his review list (`LIB_DEV/tools/for_review.py add`). Plain words.
