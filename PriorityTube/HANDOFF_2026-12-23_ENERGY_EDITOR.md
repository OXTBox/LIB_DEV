# START HERE: tg-19, the Energy Editor as a download (23 December 2026, night, Opus)

BUILT, waits for the owner's try. Not merged, pushed or uploaded. Branch **energy-editor-download** in LIB_PUBLIC and LIB_EMITTERS.

- Try: `V:\itch_test\Energy_Editor-0.9\Energy_Editor.exe` (the zip, 7.6 MB, is beside it).
- Build: `python3 -I LIB_PUBLIC/itch/make_itch.py energy --out /mnt/v/itch_test --ref energy-editor-download` (no --ref once merged).
- Inside: LIB_EMITTERS, LIB_POWERBAR, LIB_DATA's library; START_HERE_energy.txt, CREDITS_energy.txt, launcher_energy.livecodescript in LIB_PUBLIC/itch.
- Fixed in the editor: field text was cut off at the top (top margin 7), the chosen power was dark on dark, stray marks at the lock boxes,
  "FOR OWNER" in the title, and an About text that named LIB_LLMIN and Claude.
- Trap: a script opened by Script_Launcher.exe starts HIDDEN, and the .exe ends after 2 s when no window can be seen: `show stack` after `go stack`.
- Tested as the real .exe by a script: 17 powers, six tabs, Save, 15 s of the duel (bots), closing. NOT tried: the mouse and keys by a person,
  playing PROMPT in the duel, another PC. t86 passes in both engines, library 59 of 59.
- Pictures to pick from: LIB_LLMOUT/Screens_2026-12-23_Energy_Editor (sheet.png = all). The picked one goes in the README's PICTURE SLOT.
- LIB_PUBLIC/itch/CREDITS.txt (the two bigger downloads) does not name OXT-Beyond; the .exe says its engine is 9.7.1-BeyondEngine. Correct it before the upload.

Next: em-01, the Energy Editor in Python; then fa-01. Those two are all that is missing from tg-09's list of apps.
The speed test: HANDOFF_2026-12-23_RESTART.md.
