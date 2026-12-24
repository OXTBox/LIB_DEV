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

## After the restart (23 Dec, 22:32): step 2 done
- The owner made `C:\Users\<owner>\.wslconfig` (6 GB, 4 processors, 2 GB swap, autoMemoryReclaim=gradual) from the note now in LIB_LLMOUT/Read/LIB_HELP. It is in effect (seen inside WSL).
- Baseline, tube closed (speed_tests.tsv): program start from WSL 0.04 s (was 20 s), folder in Explorer 0.3-0.5 s (was about 30 s). Windows had 10 of 16 GB free.
- Restart AND .wslconfig came together, so this does not say which one helped.
- For the memory idea (item 1): nothing proves it. Against it: exact 10.0 / 20.0 s waits, processor 6 %, WSL idle, no low-memory warning (2004) in the Windows log 17:00-22:12.
  Windows' own memory use during the slow time was never measured.
- **Main suspect now: McAfee.** Its framework (mc-fw-host.exe) HUNG at 21:21:44 and wrote two dumps of itself, 600 MB and 111 MB, named `..._hang...dmp`
  (C:\ProgramData\McAfee\wps\dumps). At 21:27 every program start took 20 s. Windows' log has 10 such `-dump` starts since 16 Dec, all at about :20-:23 past
  1, 5, 13, 17 or 21 o'clock: a few minutes after its own 4-hourly job (mc-sustainability, :17). Strong in time, not proven: the hang could also be a result of the
  slowness. Next such moments: 01:17-01:25, 05:17-05:25. Test then with speed_test.sh, tube closed.
- Defender is OFF; McAfee and Malwarebytes both run. Norton is only a leftover entry from 2022 (nothing on disk). Exclusions, if any, go into McAfee / Malwarebytes.
- node.exe (the OXT-Beyond helper) was running during the good baseline, so it alone does not slow Windows.
- speed_test.ps1 now also logs Windows' free memory, WSL's share and the page file, so the next slow moment tests the memory idea.
- Same symptom, 18 Nov: LIB_SYSTEM/ISSUES/0001 (then put down to an old WSL; WSL is now 3.0.5, so that cause should be gone).
- **Tube open, several minutes (22:5x): as fast as closed** (0.04 s, Explorer 0.3-0.5 s; the owner sees the same). The tube is not the cause on its own.
- The owner: before the restart Explorer kept hanging and even `exit` in WSL hung. .wslconfig was saved AFTER the restart, twice (the first was badly formatted).
  Whether Windows was already quick before the file was in place is not known.
- sp-01 is off the tube on the owner's word ("we'll move on"). If it comes back: note the clock, run speed_test.sh at once, and look for a new dump in
  C:\ProgramData\McAfee\wps\dumps. About :17-:25 past 1, 5, 9, 13, 17, 21 points to McAfee.
- Older hand-offs: the owner moved them to PriorityTube/Previous_Handoffs.
