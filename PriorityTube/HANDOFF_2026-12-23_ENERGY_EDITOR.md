# START HERE: tg-19, the Energy Editor as a download (23 December 2026, night, Opus)

**Newer: start from HANDOFF_2026-12-24_ENERGY_EDITOR.md** (three additions before the zip goes out). This file is the history of the 23rd.

**MERGED to main on the owner's word (23 Dec, 23:53). NOT pushed, NOT uploaded.** All three zips in V:\itch_test are built from main after the merge. Checked as the real
.exe files (sweep.py): the five tools in both bigger downloads, five games in each, 0 script errors. The whole set of 63 games was not run again.

- Try: `V:\itch_test\Energy_Editor-0.9\Energy_Editor.exe` (the zip, 7.6 MB, is beside it).
- Build: `python3 -I LIB_PUBLIC/itch/make_itch.py energy --out /mnt/v/itch_test`.
- Inside: LIB_EMITTERS, LIB_POWERBAR, LIB_DATA's library; START_HERE_energy.txt, CREDITS_energy.txt, launcher_energy.livecodescript in LIB_PUBLIC/itch.
- Fixed in the editor: field text was cut off at the top (top margin 7), the chosen power was dark on dark, stray marks at the lock boxes,
  "FOR OWNER" in the title, and an About text that named LIB_LLMIN and Claude.
- Trap: a script opened by Script_Launcher.exe starts HIDDEN, and the .exe ends after 2 s when no window can be seen: `show stack` after `go stack`.
- Tested as the real .exe by a script: 17 powers, six tabs, Save, 15 s of the duel (bots), closing. NOT tried: the mouse and keys by a person,
  playing PROMPT in the duel, another PC. t86 passes in both engines, library 59 of 59.
- **The owner's first try (23 Dec, 23:18), fixed and tested in the real .exe:** Rename and New named the power "ask plain...": Script_Launcher.exe was built without xTalk's
  Ask Dialog, so every `ask` handed back its raw request (`answer` works). Now LIB_PUBLIC/itch/ask_dialog.livecodescript, loaded by both launchers. **The two bigger downloads had
  the same fault** (AI port number, Face Studio, BitEditor, Menu Screen Maker): fixed in their launcher too, tried in a Vibecode3D build with a test question; both zips built again.
  LIB_DEV's own Script_Launcher.exe on the desk still lacks it (cure: Ask Dialog ticked when it is saved as a standalone).
  View > Grid works (a "/" in a menu line is a shortcut key in xTalk: "Grid on/off" came back as "Grid on"); View > Editor is gone; names keep plain characters only.
- The save path is asked of Windows (LIB_DATA: specialFolderPath), never written out.
- Left in the owner's Documents/Data/Emitters/Powers: `ask_plain`, the badly named save. The editor does not read it. Theirs to delete.
- Pictures to pick from: LIB_LLMOUT/Screens_2026-12-23_Energy_Editor (sheet.png = all). The picked one goes in the README's PICTURE SLOT.
- The credits of all three name OXT-Beyond's engine.

Next: em-01, the Energy Editor in Python; then fa-01. Those two are all that is missing from tg-09's list of apps.
The speed test: HANDOFF_2026-12-23_RESTART.md.
