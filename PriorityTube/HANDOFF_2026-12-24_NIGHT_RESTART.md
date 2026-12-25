# START HERE: after the Windows restart, night of 24 December 2026 (Opus)

The owner restarts Windows because every program start took 20 seconds. No work was in progress; nothing is half done.

**1. First: is Windows fast again?**
- Before the restart, 21:37 to 21:41: 20,000 ms for each program start (about 40 ms when fine). McAfee's mc-fw-host wrote two hang files at 21:21
  (C:\ProgramData\McAfee\wps\dumps). Second evening in a row at :20 past 21. Strong suspect, not proven.
- Run `LIB_DEV/tools/speed_test.sh "after the restart of 24 Dec, night"`: the first three lines are enough. Then look for new files in that dumps folder.
- If the pattern holds, the next hang is about 01:20. Hangs were seen about :20 past 1, 5, 13, 17 and 21.
- Advice given to the owner: update McAfee; if it happens again, send the two files to McAfee support only; else uninstall it and use Defender. The owner decides; Claude changes nothing there.
- While it is slow, tests that start Windows programs fail or never start: not our apps' fault.

**2. Where things stand**
- Merged and pushed on 24 December: Energy Editor (with its Python version), Face Studio in Python, the BitEditor round, LIB_HELP (new, public). Discussions 57 to 60.
  The last one, 60, is the picture on the LIB_EMITTERS first page (chain lightning).
- Tests, evening of the 24th: 297 of 299; the other two have old tickets (0074, 0075). Only a README, a picture, a post and notes changed after that.
- This hand-off and its line in LIB_SYSTEM/STATUS.md are committed, not pushed.

**3. Next, the tube from the top** (rev 264 · 5f97e1d7)
- **tg-19, Energy Editor download:** ready. Waits only for the owner's own upload to itch.io from V:\itch_test (zip, and Pictures_Energy_Editor with the cover and five pictures; page
  texts in LIB_PUBLIC/itch/pages). The zip's README has no picture yet; the rest is the same as main. Its .exe was not started on the evening of the 24th.
- **tg-09, Python: our own apps:** its last two parts (em-01, fa-01) are done and pushed. Ask the owner whether it can leave the tube.
- **tg-18, the Game Player kit:** the next one to build.

**4. Waiting for the owner**
- How the Face Studio feels in the Python window now (ISSUES 0104 fixed; dragging a slider still goes in steps).
- BitEditor is parked: no fixes to 0105, 0106, 0107 before be-05, the "3DBitEditor Ground-Up Rework Plan", is reviewed together. Notes: HANDOFF_2026-12-24_BITEDITOR.md
  (its "Open" list is older than the merge: 0104 is fixed and LIB_HELP is on GitHub).

**5. Remember**
- Before the Vibecode3D and raylib zips are built again: LIB_HELP goes into KEEP in LIB_PUBLIC/itch/make_itch.py. The zips there now hold the older BitEditor and can go up as they are.
- Merge and push only on the owner's word; a push is also a post.
