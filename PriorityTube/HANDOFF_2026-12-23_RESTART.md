# START HERE: after the restart, the speed test (tube sp-01, 23 December 2026, night, Opus)

The owner restarted Windows. Opening a folder in Explorer hung about 30 seconds; restarting Explorer did not help; closing Priority Tube did. They suspect the tube.
First job: a baseline, then find the culprit.

## Do this, in order
1. Ask the owner to keep Priority Tube closed. No other test programs running. Explorer windows open and close by themselves during the test: tell them.
2. `LIB_DEV/tools/speed_test.sh "after the restart, tube closed"` (in the background; about a minute when Windows is well, some minutes when it is not).
3. The owner opens Priority Tube, waits a minute. `LIB_DEV/tools/speed_test.sh "tube open"`. Then again after 30 minutes with it open: it may build up.
4. Compare in `LIB_DEV/speed_tests.tsv`. If the tube is slow: change `ptWatch` (priority_tube.livecodescript) and measure again. If not: the next suspects, one at a time.

## What is known (23 Dec, evening)
- Each small program Windows started waited almost exactly 10.0 s (timed inside cmd.exe) or 20.0 s (started from WSL; two programs start then), processor at 6 %. After the
  first run it goes at full speed. A fixed wait looks like something timing out.
- **That was still so with Priority Tube closed** (21:27, not in the task list), and after I closed a hung helper of mine. So the tube alone does not explain the
  program starts; Explorer may be another matter.
- Listing ~/projects through `\\wsl.localhost` inside cmd.exe took 0.01 s; WSL itself was idle, 6 GB free.
- The tube reads three files (about 28 KB) through the WSL network folder every 2 s, nothing else: no loop, no shell (only R, reload, uses the shell).
- Other suspects: antivirus or another security check looking at each start; the Windows network access question, waiting unseen; `cmd.exe /c start \\wsl.localhost\...\LIB_MCP\standalone\xt3d_MCP.exe`
  (what `lcmcp --standalone` does when the helper is not running: it hung for 1 h 41 min that evening); OXT-Beyond and its MCP helper (node.exe), open all day.
- The baseline before the restart (tube closed): PowerShell gave no line at all in 7 minutes, so there is no Explorer number from before; program starts from WSL: 20 s each.

## Where the work stands
- it-01, the two itch.io downloads: done, merged to main in 12 projects on the owner's word, NOT pushed. Hand-off: HANDOFF_2026-12-23_ITCH.md. Zips in V:\itch_test. The upload, the
  pages and their pictures (tg-16) are the owner's word away. A push needs its post (LIB_BAT/forum_post.py) and is only on their word.
- LIB_DEV/GAME_Browser/GAME_Browser.exe still has the older script inside: the owner saves it as a standalone again.
- Next in the tube after this: fa-01 LIB_FACE in Python, em-01 the Energy Editor in Python.
