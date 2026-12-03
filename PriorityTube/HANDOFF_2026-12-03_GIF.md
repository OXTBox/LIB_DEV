# Handoff 3 Dec 2026: finish the GIF work (LIB_GIF)

Start here tomorrow. Before: `HANDOFF_2026-12-02_GIF.md` (history). The plan: `LIB_GIF/PLAN_VISUAL_HISTORY.md`.
Everything below was MERGED to main and PUSHED on his word (2 Dec, late night): LIB_GIF (new on GitHub, OXTBox),
LIB_BAT, xtalk_py, LIB_DEV, LIB_SYSTEM. GIF logs are NOT in git (LIB_GIF/.gitignore: GIF_LOGS/, *.gif) and stay so
until he hand-picks (f1-11).

## 3 Dec afternoon (after merge + push)
- f1-11 DONE: `gif_log.py shrink` (merged + pushed) + biggest-GIFs list on every index + pages/biggest.html, every
  card shows its size: LIB_GIF branch `biggest-list` (tube bubble marked done on LIB_DEV `biggest-list`).
- f1-06 PLAN written: LIB_SHADERS/NEON_REVEAL_PLAN.md (branch `neon-reveal-plan`), 4 questions for him at the end.
- f1-03 BUILT: LIB_GIF branch `sequence-launcher` (from biggest-list): livecode/SequenceLauncher_Launcher.livecode
  (his launcher pattern, renamed with the 9.6.3 engine) opens SequenceLauncher.livecodescript; front script
  sequence_keys.livecodescript (Escape = next, keys/clicks logged to LIB_GIF/SEQUENCE_LOGS, git-ignored).
  Everything opens in ONE program: games/tool cards via game_launch GL.Open (as Game_Player.exe), stacks by
  open stack, raylib examples by open stack (their window closing = next; their keys are not seen).
  Headless test LIB_GIF/tests/t_sequence_launcher.txt 39/39 (Escape + keys through the front script); games (GL.Open) and examples not run yet. NOT tried with a window yet: his try first.
- Next on the tube: f1-15 (hand recordings in place), then f1-07 needs f1-06's answers.

## His word 3 Dec, after the tools log (12:30)
- The tools log GIF_TOOLS_12_03_2026-0002 (12 MB) may be PUSHED AFTER THE MERGE (he has not said merge yet).
  Leave out its `_work` folder (copies of his own files the stacks saved).
- Hand re-recording later (f1-14, after the neon pass): AudioWindow, BitEditor, CityEditor, ComfyGames, GamePlayer,
  iGame3D XT, Library, UnicodePicker, xt3d bench. Library/Comfy/BitEditor: OXT-Beyond text colours without its
  dark mode (ISSUES 0051).
- Tube (rev 40, his order): f1-11 step 1 (biggest list + shrink), f1-06 neon plan, f1-03 Sequence Launcher (he will
  re-record with it), f1-15 hand recordings in place, f1-07 neon pass, f1-14 re-record tools, f1-16 hand-picks online,
  f1-12 energy editor errors, f1-13 BitEditor glyphs. f1-08 done, f1-05 removed by him.

## Done 3 Dec (day): f1-08 FINISHED, all 16 tools recorded; MERGED + PUSHED 3 Dec on his word (with f1-11 shrink + the tools log online)
Branches (his look, then merge on his word): LIB_GIF `stack-recorder`, xtalk_py `binary-digest`, LIB_SYSTEM
`stack-recorder` (ISSUES 0046-0049), LIB_DEV `stack-recorder` (this note). LIB_GIF NEEDS xtalk_py's branch: merged
alone, the tube records with errors and dead moves (no sha1Digest), Comfy Games lists nothing, BitEditor stops.
- gif_log.py: `stack:` recipes (a fresh `lcmcp harvest` a run, so LiveCode must be there), opened hidden; reads
  are real (today's board), writes go to the log's `_work` (checked by hash and `find -newer`: none of his files
  changed in any run; each row lists what the stack saved). Play: drag, down/up, wheel, right click, hold shift,
  click by control NAME (cards too); popup menus recorded open (`menu:` frames); `wait` loops inside a handler
  recorded (drags while the mouse is down: Unicode picker, BitEditor); `engine:` (install folder), `args:`
  (command line); checks see every global; a stack that sizes itself gets a new hidden window (ISSUES 0047).
- Recipes: VectorMap, PriorityTube, ProjectMap, IGame3DXT, CityEditor, Library (V: install, 54 titles),
  GamePlayer (VectorToss), OnGitOrNot, HOWTO, BitEditor (paints 12 cells), FaceStudio, Emitters, AudioWindow
  (the AUDIO stack alone: the sound editor needs LIB_SFX), ComfyGames, UnicodePicker, XT3DBench. TOOLS.txt all done.
- Same twice: Tube + Project Map byte-identical; VectorMap identical to 2 Dec.
- xtalk_py (measured in LiveCode first, golden cases): sha1Digest, md5Digest, binaryDecode h/H, urlEncode,
  urlDecode, the files / folders / detailed files / detailed folders, codepoint chunks; also the mouseStack,
  the screenMouseLoc, the screenRects, the imageSource of a field chunk (kept, not drawn: 0049).
  test_interp 469/469, translated 943/943, test_stack 203/203, xtpy 25/25.
- ISSUES: 0046 Project Map ~160 ms a frame (On Git or Not too), 0047 hidden window resize, 0048 energy editor
  openCard order (4 errors), 0049 imageSource not drawn.
- The log: LIB_GIF/GIF_LOGS/GIF_TOOLS_12_03_2026-0002 (local; see FOR_REVIEW).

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

## His word, later 2 Dec (all done, merged, pushed)
- Tags CORRECTED by him (`LIB_GIF/tags/game_styles.txt`; RTS added for uDead); pages remade (32).
- He does not want one genre word next to his games (the word is in Claude's private notes, memory "no-genre-word"; he likes the genre, not the word): removed from the tags
  (he removed most; I took out the last 8 + the header), from the plan, never use it in tags/pages/posts/notes.
  STILL IN ~20 files: comments in uDead, uDead_CullTest, DeadDays, CorridorLab (+ its README), the Comfy wave kit
  (LIB_COMFY README, PLAN_STANDALONE, NOTES, parts/cwave, ComfyUI-Vibecode3D kits/wave.py, generated ComfyWaves
  games), LIB_PUBLIC/posts/2026-11-23_since_the_first_push.md, LIB_SYSTEM PROGRESS.*, tube texts. TASK: show him
  the list (grep the word, minus .git/KeepOot/corpus/inboxes), then reword on his OK (comments and docs
  only; code names only where nothing calls them by that name; the published post needs his OK).
- f1-09 APPROVED: the rule is in LIB_SYSTEM/OPERATING_PROMPT.md section 4: a changed tool UI, game or example is
  recorded again (gif_log.bat) and the GIF goes on the review list. Handy next: let gif_log.py take one name on the
  command line (`gif_log.bat game VectorToss`) so the rule needs no settings file each time.
- f1-10 history page: SKIPPED. Old outputs are kept a short time and removed eventually.
- f1-11 changed: some GIFs are HUGE; he re-records them by hand and minimizes them. 26 GIFs over 5 MB = 231 of the
  423 MB, all raylib examples (textures_bunnymark 16.4, shaders_custom_uniform 15.5,
  textures_background_scrolling 13.1, shaders_normalmap_rendering 12.4, models_cubicmap_rendering 12.3 MB ...).

## To do, in order
1. ~~**f1-08, the rest: record plain stacks.**~~ DONE 3 Dec (above). VectorMap worked because it is a Vibecode3D card (played with the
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
2. **f1-11 huge GIFs, then hand-picks**: a "biggest GIFs" list on the index page; `gif_log.py shrink` (re-encode
   smaller: width, fps, seconds; for his hand recordings too); a hand recording dropped in place of a logged one
   shows as "by hand" on the page. Then `picks.txt` (his lines: log + item), `gif_log.py publish` -> smaller copies (320 wide,
   10 fps, 6 s: settings), small pages, a size report first (target < 25 MB), a credit line on every raylib GIF
   (CC-BY-NC). Where it goes = his call each time. Never commit GIFs without his pick.
3. The word list above (his OK first).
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
