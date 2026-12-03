# Handoff 2 Dec 2026 night: the GIF bubbles (f1-01 .. f1-07)

**Superseded: start from `HANDOFF_2026-12-03_GIF.md`.**

Start here next session. Tube: rev 21 (see tube_stamp.py) (`python3 -I LIB_DEV/PriorityTube/tools/tube_stamp.py`).

## Where things stand
- **Late night update: f1-01 BUILT** (branches `lib-gif` in LIB_GIF (new local repo), LIB_BAT, xtalk_py; they stay
  checked out for his try). gif-gallery MERGED into xtalk_py main (not pushed). His try:
  `LIB_BAT\gif_log.bat check_small` (7 GIFs, ~1 minute; page path printed), then LIB_GIF/ABOUT.md. Details:
  LIB_SYSTEM/STATUS.md newest Update. Items 1 and 2 are done (2: his word, the gallery stays local: LIB_GIF/GIF_LOGS/GIF_LOG_12_02_2026-0001). His next ask: LIB_GIF/PLAN_VISUAL_HISTORY.md (tube f1-04, f1-08..f1-11); its 3 questions wait for him.
- x1-21 Giant GIF Gallery: DONE (bubble marked done). 294 GIFs (227 raylib examples + 67 games), none failed.
  - Tool: was `xtalk_py/tools/gif_gallery.py` (merged); now `LIB_GIF/python/gif_log.py` (branch lib-gif).
  - Output: `xtalk_py/run_files/gif_gallery/` (index.html, TIMINGS.md, timings.jsonl), 422 MB, git-ignored.
  - Log: `~/projects/logs/gif_gallery_2026-12-02.log`. Details: LIB_SYSTEM/STATUS.md, newest Update.
- His word (2 Dec night): "Priority #1: Create LIB_GIF". The rest went into the tube in the order below.

## The bubbles, top first
1. **f1-01 LIB_GIF** (his #1). DONE 2 Dec late night, waits for his look. New library (repo `LIB_GIF`, GPL-3.0 for xTalk, MIT for Python).
   - ABOUT.md: every way we read, show and save GIFs. Where to look first:
     - saving: the bridge's msf_gif recording (round 12: `xt3D_Raylib_Livecode_Bridge/xt3d_shim.c`, `xt3d.lcb`,
       example `examples_xt/core/core_screen_recording.livecodescript`; Python twin `xtalk_py/xtalk/xt3d/helpers.py`);
       `xtalk_py/tools/gif_gallery.py` (hidden run -> ffmpeg.exe pipe, two-pass palette);
     - reading/showing: LiveCode image objects (filename / text of image, animated GIFs: repeatCount,
       currentFrame), the harvester's image handling (`LIB_XTJSON/docs/HARVEST_FORMAT.md`), the Python window's
       images (xtalk_py/xtalk/stack/view.py), window_shape tools in LIB_DEV/livecode and LIB_EDITOR (mask
       pictures), browser page (index.html).
     - grep `gif` across ~/projects (skip KeepOot, corpus, LIB_LLMIN/OUT) for the rest.
   - The gallery tool moves into LIB_GIF and becomes controllable and repeatable: one settings file (which
     lists, seconds, fps, width, play script, title-screen answers like Thrmnlra's, output name
     GIF_LOG_<MM_DD_YYYY>-NNNN), same result every run. xtalk_py keeps only the `grab` hook in run_example_xt.py.
2. **f1-02 Rename + rehome**: the gallery -> `LIB_PUBLIC/GIFs/GIF_LOG_12_02_2026-0001`.
   ASK HIM FIRST: LIB_PUBLIC is public on GitHub; the raylib pictures are CC-BY-NC and 422 MB is too big for
   git. Suggest: `GIFs/` git-ignored (local only), only the page + TIMINGS.md could go up if he wants.
3. **f1-03 Sequence Launcher**: left list = everything (games, raylib examples, our app stacks) + filter field;
   double-click / Return / Right arrow copies the selected item to the right list; right list = the order;
   Escape closes the running item and loads the next; the user's input (keys, mouse) recorded per item.
   Right-click menu on the left list: Move to right list / Show the file in Explorer / Move the whole list to
   the other side. House rules: template colours before create, popups on mouseUp via a trigger object,
   open at 200,32, closeStackRequest destroys, launcher stack beside the .livecodescript.
4. **f1-04 Smaller galleries**: Games_Road, Games_Ball, Games_Puzzle, Games_Third_Person (a tags file he
   checks; one page per tag). Examples already split by category.
5. **f1-05 ComfyGames gallery**: same tool on the Comfy Games app's games.
6. **f1-06 Plan: glow revealed by gradient wipes** (LIB_SHADERS). His question: "would that be cheating?"
   My answer: no. A luma wipe (a grey picture as the mask, a moving threshold) is a standard video transition;
   it is honest as long as the GIF says "xt3d + shader". Hook it to level changes (Loading.* / <Prefix>.GoLevel,
   like the level reveal). Plan first, xt3d version first.
7. **f1-07 Neon pass on every game + remake the GIFs** with effects and shaders (GIF_LOG_...-0002). After f1-06.

## Found on the way (for x1-20, the Python review)
- SonnetGlaze calls `ceil` (7 errors). Simple_Test2 and demo look for btn "Next Preset" (16 errors each).
- 5 examples and 22 games ran slower than 16.7 ms a frame hidden (3 at once): listed in TIMINGS.md.
- x1-20 was open but missing from PRIORITY_ORDER.txt (not in TUBE_REMOVED): put back at rank 8, after f1-07.
