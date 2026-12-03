# Handoff 3 Dec 2026: finish the GIF work (LIB_GIF)

Start here tomorrow. Before: `HANDOFF_2026-12-02_GIF.md` (history). The plan: `LIB_GIF/PLAN_VISUAL_HISTORY.md`.
Everything below was MERGED to main and PUSHED on his word (2 Dec, late night): LIB_GIF (new on GitHub, OXTBox),
LIB_BAT, xtalk_py, LIB_DEV, LIB_SYSTEM. GIF logs are NOT in git (LIB_GIF/.gitignore: GIF_LOGS/, *.gif) and stay so
until he hand-picks (f1-11).

## Done (2 Dec)
- f1-01 LIB_GIF: ABOUT.md (every way we read, show, save GIFs: XT / xRay / Python), `python/gif_log.py` (the GIF
  Log maker, moved from xtalk_py tools/gif_gallery.py), settings files, `tests/same_twice.sh` (7 of 7 identical),
  runners `LIB_BAT/gif_log.bat` / `gif_log.sh`.
- f1-02: the gallery stays local: `LIB_GIF/GIF_LOGS/GIF_LOG_12_02_2026-0001` (his own run, 294/294, 423 MB). The old
  x1-21 copy in xtalk_py was deleted on his word.
- f1-04: 32 small pages (index of groups; raylib categories; game styles; A-Z; 30 GIFs a page at most);
  `categories:` / `styles:` settings narrow a log (`settings/ball_and_text.txt`, not run).
- f1-08 started: tool recipes (`recipes/<Name>.txt`: file, seconds, check, `play: <frame> hold KEY N | click X Y |
  move X Y | type TEXT`); VectorMap recorded (`GIF_TOOLS_12_02_2026-0001`), its `check:` proves the keys worked.

## Waits for him
- `LIB_GIF/tags/game_styles.txt`: my DRAFT; styles ending in `?` are guesses. After his edits:
  `~/projects/xtalk_py/.venv/bin/python -I LIB_GIF/python/gif_log.py page GIF_LOG_12_02_2026-0001` (no recording).
- f1-09: the definition-of-done line, wording for his OK (PLAN step 3):
  "a changed tool, game or example is recorded again (`gif_log.bat` with its name) and the GIF is listed for review".

## To do, in order
1. **f1-08, the rest: record plain stacks.** VectorMap worked because it is a Vibecode3D card (played with the
   bench host's `xbPlayFile`). The other 15 tools in `recipes/TOOLS.txt` (Vibecode3D Library, Game Player, Project
   Map, Priority Tube, On Git or Not, HOWTO, BitEditor, iGame3D XT, City Editor, Face Studio, Emitters editor, Sound
   editor, Comfy Games, Unicode picker, xt3d bench) are ordinary stacks:
   - add a third kind to gif_log.py, `stack:` in the recipe (a .livecode / .oxtstack / .livecodescript path):
     open it with xtalk_py's StackRuntime + `View(rt, hidden=True)` (see the xtpy MCP server, `mcp/xtpy_server.py`,
     and `xtalk/session.py` for how a stack is opened, clicked, typed into and drawn hidden), then the same frame
     loop: draw, grab, feed the recipe's keys/clicks (clicks by control NAME would be kinder than x,y: add
     `play: <frame> click button "Rebuild"` -> the control's rect centre).
   - first: Project Map and Priority Tube (he uses them daily), then the rest; mark each `done` in TOOLS.txt.
   - where the Python window draws a tool wrongly, keep the GIF and log it for x1-20 (ISSUES), don't skip the tool.
   - settings/tools.txt already says `tools: all`.
2. **f1-10 history**: `gif_log.py history` -> `GIF_LOGS/HISTORY.html` (an item's GIFs across logs, oldest first);
   a new log keeps only GIFs whose bytes differ from the item's last one (hash in timings.jsonl), the page points
   back to the older file. Same settings + same code = same bytes (proven), so reruns cost little.
3. **f1-11 hand-picks**: `picks.txt` (his lines: log + item), `gif_log.py publish` -> smaller copies (320 wide,
   10 fps, 6 s: settings), small pages, a size report first (target < 25 MB), a credit line on every raylib GIF
   (CC-BY-NC). Where it goes = his call each time. Never commit GIFs without his pick.
4. Then the tube's other f1 bubbles: f1-03 Sequence Launcher, f1-05 ComfyGames gallery, f1-06 glow-wipe plan,
   f1-07 neon pass + remake (a new GIF_LOG_...); then x1-20 (Python review; ISSUES 0045 is for it).

## Traps found
- Patch xt3d externals through `xt3d.load()` (the cached table): `StackRuntime` calls `xt3d.install()`, which
  overwrites `interp.EXTERNALS`.
- raylib seeds itself from the clock in InitWindow: gif_log re-seeds right after (`seed:` setting).
- Examples that call DrawFPS draw the machine's real speed; gif_log draws "60 FPS" (ISSUES 0045).
- VectorMap: V cycles ISO/TOP/LOW and each view resets the camera; names start hidden.
- Never open GIFs (LIB_ALPHA rule 4): check with hashes and a recipe's `check:`.
- Running the full gallery: about 25 minutes, 423 MB; check = `LIB_BAT\gif_log.bat check_small` (~1 minute).
