# Handoff 3 Dec 2026 evening: Sequential Runner fixes, LIB_KEYBINDS, LIB_MENU colours

Start here next session. Before this: `HANDOFF_2026-12-03_GIF.md` (the GIF work, the branches still waiting).
Tube rev 46: his four new tasks are at the top, in this order: **f1-17, k1-01, k1-02, m1-01**. Then f1-06, f1-03 ...

## What he said (3 Dec evening, after his first try of the Sequential Runner)
- The last run in `LIB_GIF/RUNNER_LOGS` (`2026-12-03_180818`, 20 games logged, ORDER.txt = 309 lines) is a
  **TEST RUN**. Marked with `00_TEST_RUN.txt` in that folder. Logs are git-ignored; never put online.
- He got locked into playing the whole games list: **Quit in the ... menu did not leave the run**.
- He needed to get out because not everything needs recording: reaching something visually compelling can take a
  long time, which makes very long GIFs and long review sessions. Hence F11 / F12.
- New library **LIB_KEYBINDS**; start with the Sequential Runner. Then LIB_MENU: OXT-Beyond / LiveCode detection
  and contrasting popup button colours.

## LATE NIGHT (3 Dec): k1-02 DONE, LIB_INPUT test faults fixed
- k1-02: LIB_GIF `sequential-runner` 211e601 (see ABOUT.md "Recording"). t_sequential_runner 67/67.
  The GIF command was run once on Windows ffmpeg over test frames (via a .bat: in a .bat the % must be %%;
  the runner itself uses open process, no .bat). Not tried by hand. raylib examples: F11/F12 need the bridge.
- LIB_INPUT `input-test-fixes` (ISSUES 0052). The LIB_INPUT folder is checked out on `user-keybinds` (the
  runner needs lib_user_keybinds from it).
- Next: m1-01.

## HIS ANSWERS (3 Dec night) + what was done
- Keybinds now live in **LIB_INPUT** (branch `user-keybinds`, pushed to OXTBox; main untouched):
  `livecode/lib_user_keybinds.livecodescript`, `Input/Default/keybind_keys.txt`, `keybinds/PLAN.md` (his answers in
  section 5), `tests/t_user_keybinds.txt` 54/54. The LIB_KEYBINDS repo was removed. Use that path below.
- Renamed: Sequence Launcher -> **Sequential Runner** (branches `sequential-runner` in LIB_GIF and LIB_DEV).

## PROGRESS (3 Dec late evening, Opus)
- **f1-17 DONE**: LIB_GIF `sequential-runner` 85a8d91. SQ.Poll: a game/card/stack window gone = SQ.EndRun (log
  note, run stops, front script out, Order picks the next line so Start goes on). Examples unchanged (window shut = next).
  t_sequence_launcher 45/45 both engines. Not tried by hand.
- **k1-01 DONE**: `~/projects/LIB_KEYBINDS` (main a987b3b; branch `lib-keybinds` 96e003b). Read PLAN.md first.
  Reader: `Keys.Load app, defaultsPathOrText`; `Keys.Action(rawKey, app)`; user file
  `<Data.Root() or Documents/Data>/Keybinds/<App>_keybinds.txt`; `Keys.Raylib(name)` for the bridge side.
  t_keybinds 54/54 both engines. Not on GitHub (ask).
- **Next: k1-02.** LIB_GIF branch `sequential-runner`: add `livecode/SequentialRunner_keybinds.txt`
  (record F11, end_recording F12, next Escape fixed); SQ.KeysOn loads LIB_INPUT/livecode/lib_user_keybinds (found at
  SQ.Projects()/LIB_INPUT; work without it = old keys); runner_keys asks Keys.Action.

## f1-17 (first, ~30 min): Quit ends the whole run
Cause, found in the code:
- `LIB_DEV/livecode/game_player.livecodescript`: menu "Quit" -> `Player.Quit` -> `close me`.
- `LIB_GIF/livecode/SequentialRunner.livecodescript` `SQ.Poll`: window gone (`mode` 0 / no stack) ->
  `SQ.Note "the item ended by itself"` -> `SQ.Next`. So Quit behaves exactly like Escape.
Fix idea: the Game Player, when its Quit is picked, tells the launcher if one is running
(`if there is a stack "SequentialRunner" then send "SQ.StopAll" ...`, guarded with try, after its own close), or
the launcher's front script sees the menuPick "Quit". Escape stays = next. Decide whether closing a window with its
close box also ends the run (probably yes: only Escape = next). Add checks to `LIB_GIF/tests/t_sequence_launcher.txt`
(now 39). The launcher lives on LIB_GIF branch `sequential-runner` (not merged yet), the Game Player on LIB_DEV.

## k1-01 (~2 h, plan first): LIB_KEYBINDS
His words: LIB_KEYBINDS defines and catalogues the methods and templates for programmable keyboard scripting at
runtime within our games and apps. Each game/app with keybinds gets
`Data/Keybinds/<app_name>_keybinds.<extension>`, the extension depending on the environment and the way it can read
keybinds (xTalk, Python, ...).
- New repo `~/projects/LIB_KEYBINDS` (git init on main; PLAN.md, README, LICENSE GPL-3.0 for xTalk, MIT for Python
  parts, like the other LIBs). Ask before putting it on GitHub (OXTBox).
- Plan to answer: the file format per environment (one plain-text format both xTalk and Python read is the simplest:
  `action TAB key TAB note`, keys by name: F11, Escape, Ctrl+S ...); key names <-> rawKey codes (F11 = 65480,
  F12 = 65481, Escape = 65307); defaults inside the app vs the user's file in Data/Keybinds; what happens on a clash;
  where Data/ is for a built app (LIB_DATA / LIB_CONFIG, Documents/My Games/Vibecode3D).
- Then the xTalk reader (`lib_keybinds.livecodescript`: `Keys.Load app`, `Keys.Action(rawKey)`) + headless test.
- Catalogue: which games/apps already have hard-coded keys (Game Player Escape/F4/Tab guard, console, examples)
  as the list to move over later, one bubble each, only on his word.
- Template colours before create, popups on mouseUp, title "FOR OWNER | ..." for any window it makes.

## k1-02 (~3 h): F11 / F12 in the Sequential Runner
- F11 toggles recording the gameplay on/off; F12 ends the recording (for this item). Keys come from
  `Data/Keybinds/SequentialRunner_keybinds.<ext>` through LIB_KEYBINDS.
- The keys go through the launcher's front script `LIB_GIF/livecode/runner_keys.livecodescript` (it already sees
  every key in every window while a run goes; swallow F11/F12 like Escape so the game never sees them).
- Recording = the input log AND frames only while on. Frames: the Game Player draws into an image (export it on a
  timer); raylib examples draw in their own window (the bridge has msf_gif from round 12 core_screen_recording;
  their keys are not seen by our front script, so F11/F12 there need the bridge's own key check). Turn frames into a
  GIF with LIB_GIF (gif_log.py / shrink recipe F), into `RUNNER_LOGS/<run>/NN_<name>.gif`. Never open or view
  the GIFs (house rule); report hashes, frame counts, sizes.
- ANSWERED by him (3 Dec eve): F12 ends the recording and the GAME KEEPS GOING. One item gets as many recordings
  as needed to catch the best material: F11 starts the next one, numbered (`NN_<name>_01.gif/.txt`, `_02` ...).
  Escape also ends any recording on (then goes to the next item, as now).

## m1-01 (~1 h): LIB_MENU
- Detect OXT-Beyond and/or LiveCode (and a built app): a `Menu.Environment()` returning e.g. "OXT-Beyond",
  "LiveCode", "standalone". Hints: `the environment`, `the version`, `the engine folder` / the IDE's stack names.
  Check with `mcp__oxt-beyond__lookup_dictionary`, test both engines headless
  (`python3 -I ~/projects/OXT-BEYOND/tests/oxt_headless.py [--engine lc963] FILE`).
- Every popup menu BUTTON gets a foreground colour that contrasts with its background (luminance check; if too
  close, black or white text). Ties to ISSUES 0051 (OXT-Beyond defaults half inherited) and the menu trigger rule
  (real menu hidden, theme look, black text). Template colours before create.

## Still waiting for his word (from HANDOFF_2026-12-03_GIF.md)
- LIB_GIF `biggest-list`, then `sequential-runner` on top; LIB_DEV `biggest-list`, `sequential-runner`;
  LIB_SHADERS `neon-reveal-plan` (4 questions at the end of NEON_REVEAL_PLAN.md).
- f1-15 (his hand recordings in place) comes after he records with the launcher.

## House rules (unchanged)
Branches only; merge on his word; push only on "push". Never open/view images or GIFs. Every new file into
`LIB_DEV/tools/for_review.py`. Plain words with him.

## FIRST REAL F-KEY RUN (3 Dec, 21:47-22:20)
- Owner ran items 1-68 + BitEditor + AudioWindow + 3 text examples: 94 recordings, all frames saved (480x320, 6.4-9.2 a second), F11/F12/pause logged right, Quit ended a run (f1-17 works).
- Tools (BitEditor, AudioWindow): 0 recordings, no notes. F11 on a tool is NOT confirmed yet.
- 10 "paused" against 2 "on again": maybe a second F11 (pause) was not what he expected. Observation only.
- NO GIF was made by the runner. CAUSE (reproduced in OXT-Beyond): the game engine sets the current folder to a \\wsl path (Vibecode3D_core line ~6976); with that current, open process "cmd.exe /c ..." never runs. FIX LIB_GIF e2e454c: SQ.StartWin sets specialFolderPath("temporary") while starting, then puts the folder back.
- 3 GIFs were short (CrossTraffic 6 of 48): the engine saves few-colour pictures as colour-table PNGs, and ffmpeg kept only one kind. FIX: -reinit_filter 0.
- The 94 GIFs he has were made by me afterwards with a .bat (same line), all frame counts checked; frames KEPT (112 MB) until he says. The runner's own GIF step is not yet proven in a real run.
