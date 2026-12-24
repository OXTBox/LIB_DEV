# Handoff 3 Dec 2026, night (he went to sleep): start here

Before this: `HANDOFF_2026-12-03_KEYBINDS.md` (f1-17, k1-01, k1-02 and his first F-key run, last section).

## MERGED tonight on his word ("Let's merge"), NOT pushed (push only when he says push)
- LIB_GIF main <- `sequential-runner` (holds `biggest-list` too: f1-11 + f1-03 + f1-17 + k1-02 + tonight's GIF fixes).
- LIB_DEV main <- `sequential-runner` (holds `biggest-list`).
- LIB_INPUT main <- `user-keybinds` + `input-test-fixes` (only `user-keybinds` was on GitHub before; main is not).
- LIB_SYSTEM main <- `tube-keybinds`.
- Tests on main, both engines: t48_lib_input 114/114, t_user_keybinds 54/54, t_sequential_runner 74/74.
- Old branch names stay in the repos (not deleted). LIB_SHADERS `neon-reveal-plan` still waits (4 questions in
  NEON_REVEAL_PLAN.md); not part of tonight's merge.
- Post written + committed on LIB_PUBLIC main: `posts/2026-12-03_sequential_runner_and_keybinds.md` (not pushed).
- This handoff + tube bubble k1-04: LIB_DEV branch `night-3dec`.

## His first real F-key run, results (logs in LIB_GIF/RUNNER_LOGS, git-ignored, local only)
- 94 recordings (`2026-12-03_202815` items 1-7, `2026-12-03_214728` items 3-68). The runner made NO GIF; I made
  all 94 afterwards with the same ffmpeg line (+ the fix below), every frame count checked (24 MB). He said the loose
  pictures may go: all 94 `_frames` folders DELETED. I never opened a GIF.
- Fault 1 (FIXED, LIB_GIF e2e454c): a game sets the defaultFolder to a //wsl path (Vibecode3D_core ~line 6976);
  with that current, `open process "cmd.exe /c ..."` never runs (no GIF, no error). Reproduced in OXT-Beyond with
  run_code. `SQ.StartWin` sets specialFolderPath("temporary") while starting, then puts it back (Explorer button too).
- Fault 2 (FIXED): the engine writes few-colour pictures as colour-table PNGs, the rest RGB; ffmpeg's image2 kept one
  kind (CrossTraffic 6 of 48). `-reinit_filter 0` before `-i`.
- Evidence for next time: the item log gets "GIF being made ... (process: result) command: ..."; ffmpeg errors go to
  `NN_name_NN_gif_error.txt`, deleted once the GIF is made.
- STILL UNPROVEN: the runner making a GIF itself during a real run. Ask him how his next recording went.

## His answers tonight
1. Loose pictures: delete (done).
2. BitEditor and the Audio window did not SHOW when the runner opened them. His guess: no `show` of the main stack
   in their openStack/preOpenStack. That is why tools have 0 recordings. -> tube bubble **k1-04** (60 min).
   Leads I saw (not checked): SQ.Open `default` case does `open stack tFile`, then sWindow = short name of stack tFile
   (the AudioWindow log says "stack: AudioWindow" but the file is LIB_AUDIO/livecode/AUDIO.livecode: name mismatch?);
   the runner does `go stack "SequentialRunner"` in places, which may cover the tool. Look before changing anything.
3. He quit early on purpose to check the games' recordings before making more.
4. The text examples (261-263): he only opened them to check they open. More recordings wait until after sleep.

## Next, in order
1. k1-04 (tools not showing), then he records tools with F11.
2. m1-01 LIB_MENU (Menu.Environment + contrasting popup button colours), as planned in the KEYBINDS handoff.
3. k1-03 raylib side of F11/F12 (180 min).

## House rules (unchanged)
Branches only; merge on his word; push only on "push". Never open/view images or GIFs. Every new file into
`LIB_DEV/tools/for_review.py`. Plain words. Never name him in public files.
