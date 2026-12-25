# START HERE: BitEditor, the owner's notes of 24 December 2026 (Opus)

**MERGED and PUSHED on the owner's word, evening of 24 December 2026, with LIB_HELP public on OXTBox.** What follows is as it was built. Branch `bit-editor-feedback` in LIB_BIT, xtalk_py, LIB_SYSTEM, LIB_DEV, LIB_PORTS; the new
folder LIB_HELP (its own repo, main, local only). In xtalk_py, LIB_SYSTEM and LIB_DEV this branch sits on top of `face-studio-python` (fa-01): merging it brings fa-01 along.

Try it: `LIB_BIT/editor/BitEditor.livecode` in OXT-Beyond, and number 6 of `LIB_BAT/open_python_app.bat` (the Python window).

| The owner's note | What was done |
|---|---|
| slow to open | Python: the window about 0.85 s after its start (1.6 before), the 3D at 1.5 s |
| a click in the list does nothing | fixed in the Python runtime (ISSUES 0102) |
| the Filter empties the list | the same: the list was there, scrolled out of sight |
| always clunky | every painted cell rebuilt the whole 3D level. Now only the part near it: 160 to 22 ms (LiveCode 9.6.3), 548 to 56 ms (Python) |
| a help menu, an indexed wiki, what is Open Pack | Help menu, 34 pages (LIB_BIT/editor/help/topics.txt), window = LIB_HELP |
| (found on the way) | the Pack window was invisible in every engine; now it shows (ISSUES 0103) |
| an MCP port, let the AI run the interface | Help > AI port, 8774, off until turned on; not in the Python window |

Checked: 294 of 296 tests, both others have old tickets (0074, 0075); after that run only tests, READMEs and records changed. Help with real mouse clicks in 9.6.3 on Windows.
The port from outside: paint, undo, read a layer, an error, closing. Not tried: the port in OXT-Beyond itself, and GET /snap of BitEditor through it.

**The owner tried it (Python window, 24 Dec) and parked BitEditor**: ISSUES 0105 (Python: painting works now and then, only left to right), 0106 (the ghost shows
no glyph), 0107 (extrusions have no bottom, hidden lines hide too much). Choosing a ramp and a height on the Slope tab seems to work. Next for it is be-05, the
"3DBitEditor Ground-Up Rework Plan", at the bottom of the tube above be-01 to be-03: review the plan together first. Do not fix these before that.

Open
- ISSUES 0104, the Face Studio's "millions of lines": the owner: Python window, Glow on, very slow, fans running. FIRST thing in the morning, together with them. fa-01 is not merged before that.
- A copy of BitEditor for others needs `editor/help` and the folder LIB_HELP beside LIB_BIT. LIB_HELP is not on GitHub: it must go there with the push.
- The Energy Editor's help could move to LIB_HELP (not asked for).

Next: the tube from the top. be-01 to be-03 and x1-22 stay in the tube until the rework plan is reviewed.
