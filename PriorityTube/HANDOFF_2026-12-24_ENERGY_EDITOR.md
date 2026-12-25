# START HERE: the Energy Editor's three additions are MERGED, the three zips rebuilt (24 December 2026, Opus)

**ed-01, ed-02, ed-03 and the slider fix: merged to main on the owner's word (LIB_EMITTERS, LIB_PUBLIC, LIB_PORTS, LIB_MCP). PUSHED 24 Dec with a post. NOT uploaded.**
- All three zips in V:\itch_test built from main after the merge. sweep.py tool: 5 of 5 tools in both big ones, 0 script errors. The games were not swept again.
- Next: the upload to itch.io on the owner's word (tg-19; the pictures of the 23rd are fine, the owner says; which one goes in the README is not picked), em-01 (the editor in Python), fa-01.
- New at the very bottom of the tube: e3-01 "Plan Energy Editor 3D" (the owner's title; nothing else said about it yet).

**tg-19, evening of 24 December:** ready for the owner's upload. The zip in V:\itch_test is whole and the same as main (52 project files compared). A fresh GitHub copy of
LIB_EMITTERS + LIB_POWERBAR alone passes t86 and fires all 17 powers, in OXT-Beyond and 9.6.3; the console says which project it misses. Pictures proposed, not picked yet:
V:\itch_test\Pictures_Energy_Editor (cover 630 x 500 and five, from the set of the 23rd). The README has its picture (1_chain_lightning, as LIB_EMITTERS/screens/energy_editor.png). Open: the owner's upload.
The Vibecode3D and raylib zips still hold the BitEditor of before 24 Dec. Before they are built again, LIB_HELP goes into KEEP in make_itch.py (BitEditor's Help needs it).

What was made
- ed-01: Ed.PickSoon / Ed.PickLit. Works while the list has the keyboard (after a click in it).
- ed-02: Help > AI port asks first (what it allows), then port 8773, check mark, Help > Copy how to connect. Closing the editor closes only a port it opened itself.
  LIB_MCP got `DevServer.Port()`. Opened from the Game Browser with its port on, that port is used and left alone.
- ed-03: View > Console, F4 or `; one group, dragged by its bar, kept in the window. Words: LIB_EMITTERS/powers/console_words.txt (run_tests.py checks each name).
  While it is hidden the word list is the 3D engine's again. Escape in the line gives the keys back. The old CmdLine field is gone.

Tested: t87 (new) and t86 in both engines; library tests; the program itself with real key messages: arrows one by one, many quickly, past the end; Space and 1-9 after them;
F4, typing with fill-in, Return, Escape; an AI's calls on the port; closing (port and program end).
All test sets: 286 of 289; t48 and t104 have their tickets (0074, 0075); t101 (a speed check in the Python engine) missed its limit with six tests at once and passes alone.
The owner tried (24 Dec): the console's drag and Tab, the AI port and Copy how to connect: all fine. Claude made the "green lightning ball" through the port; the owner saved it.
Fixed after that: picking a power moved its sliders, and each wrote its rounded value into the power (about 25 settings that belong to the element or form; Save wrote them too).
Now Ed.ShowKey holds the sliders' messages back; t87 checks it. Zip rebuilt. Powers saved before the fix (green_lightning_ball) keep their extra lines: harmless.
Opened with somebody else's port on (as the Game Browser does it): used and left alone, tried in the real Vibecode3D.exe. NOT tried: Python.
Traps: the 9.6.3 test server hangs on any socket (t06b too). Windows asks about the network for each new .exe path that listens: test scripts can be run by the already allowed
`V:\itch_test\Vibecode3D-0.9\Vibecode3D.exe "V:\...\some.livecodescript"`. PowerShell's Add-Type needs `$env:LIB=""` here.

---
# The job as it was given (history)

The owner's word: "too soon on that zip". Nothing of this is built. Top of the tube, in this order: **ed-01, ed-02, ed-03**. Then build the three zips again.
Nothing is pushed or uploaded; both wait for the owner's word (a push needs its post, LIB_BAT/forum_post.py). Work on a branch; merge on their word.
All in `LIB_EMITTERS/energy_editor.livecodescript` (called EE here) and `LIB_PUBLIC/itch/`. What was done before: HANDOFF_2026-12-23_ENERGY_EDITOR.md.

## ed-01 The arrow keys pick a power
- Seen: Up / Down in field "PowerList" moves only the hilitedLine. Selecting happens only in EE's `mouseUp` (case "PowerList": `Ed.Select the selectedText of the target`).
- The owner's usual way: `if the key is "up" or "down" then send "mouseDown" to field X in 3 milliseconds`, then `pass arrowKey`, so that the list does its normal action first
  and the handler then reads `line (word 2 of the selectedLine of field X) of field X`.
- Here: EE's `on arrowKey` already passes when the target is a field. Before that pass, for PowerList and up / down: `send "Ed.PickLit" to me in 3 milliseconds`. Ed.PickLit reads the
  hilited line and calls Ed.Select when it is not sPower already. (EE has no mouseDown for this list, so call the select itself.)
- Check: a held key (many arrows quickly), the first and the last line, Space still fires after an arrow, and keys 1-9 still work.

## ed-02 Help > AI port
- A line in the Help menu (Ed.Menu "Help", Ed.Picked case "help"): "AI port", with `!c` before it while on, as View > Grid does. No "/" in a menu line (it is a shortcut key in xTalk).
- The pattern: LIB_DEV/livecode/game_browser.livecodescript, `GB.PortOn`, `GB.PortSwitch`, `GB.PortText` (what it tells the user), `GB.PortHowTo` (what an AI needs). The library:
  LIB_MCP/livecode/lib_mcp.livecodescript: `start using`, `DevServer.Start port, "energy_editor"`, `DevServer.Stop`, `DevServer.Running()`.
- Off until the user turns it on. Stop it in closeStackRequest. Status line: on or off, the number, and that Windows may ask about network access, sometimes behind other windows.
- The number: **8773** is free in LIB_PORTS/ports.tsv (8771 and 8772 are the browser's and its game's). Add its row there. If taken, say so in the status line.
  Opened from the Game Browser with its AI port on, the tool already listens (launcher Kit.Port): then show the check mark, do not start a second one (one engine, one listener).
- /run reaches the editor's own handlers only if EE has a `DevServer.Exec` handler (see the top of lib_mcp and how the games do it): then an AI can call Ed.Select, Ed.Fire, Power.Set.
- The download: add LIB_MCP to `keep` of "energy" in make_itch.py (livecode/, python/, LICENSE, README.md; the big ones also take assets/). From a GitHub copy LIB_MCP may be missing:
  then say where to get it instead of an error. START_HERE_energy.txt and the README get a few lines. lib_mcp keeps its files in C:/LIB_MCP, on a stranger's PC too: say so there.

## ed-03 View > Console
- The in-game command line: LIB_ig3d/livecode/lib_console.livecodescript + lib_suggest beside it (its words: LIB_ig3d/Data/contract_words.txt). `Con.Load`, then
  `Con.Attach line field, answers field, host`. How to use it: the top of lib_console. A finished example with fields, title and close button in one group: `Mk.AddConsole`,
  LIB_SCREENS/menu_maker/maker_script.livecodescript (about line 698); the Game Player has one too (F4).
- A line "Console" in the View menu, checked while shown; F4 as in the games. A group on the Editor card: a title bar to drag it by (`grab` the group; keep it inside the window), a close
  button, the answers, the line. Colour every template before its create.
- EE already has a small command line (field "CmdLine", the ` key, Ed.ToggleCmd, `do` in Ed.FieldDone). The new console replaces it: ` opens the console. Remove the old field.
- EE needs `on Con.DoHere pGlobals, pCode, pIsValue` (text in lib_console's top), so its own handlers and script locals can be reached.
- The words offered are the 3D engine's (Entity., Scene.) and do not exist here. The Energy Editor needs its own word file: Power., Emit., Ed., Duel., in contract_words.txt's columns, given
  to `Suggest.Load file`. Con.Load loads the default one: load ours after it, and see that Tab offers only ours.
- While the console has the keyboard, no editor key may fire (Ed.Typing covers unlocked fields; check Tab, Return, Escape, and the arrows, which are the console's history).
- The download: LIB_ig3d's lib_console, lib_suggest and LICENSE into "energy"'s keep. From a GitHub copy without LIB_ig3d: say so in the status line.

## Test, then build
- Library: `python3 -I LIB_EMITTERS/tests/run_tests.py`. Both engines, hidden: OXT-BEYOND/tests `python3 -I oxt_headless.py --engine both t86_energy_about.txt`; write a t-test for the three new things.
- The real .exe: `python3 -I LIB_PUBLIC/itch/make_itch.py energy --out /mnt/v/itch_test [--ref BRANCH]`, copy the folder aside, add a test handler to the COPY's Energy_Editor.livecodescript that sends the
  keys, writes a log and takes pictures (`export snapshot from rect (the rect of this card of stack X) of this card of stack X`). Use Data.UseRoot for a test folder, so nothing goes into the owner's Documents.
- Traps found on the 23rd: a script opened by the .exe starts HIDDEN (`show` it, or the .exe ends after 2 s and `ask` does not wait); `ask` needs our ask_dialog (ISSUES 0099).
- After the merge build all three: energy, vibecode3d, raylib. Then `sweep.py FOLDER tool` on the two big ones; set the owner's `Documents/My Games/Vibecode3D` aside first and put it back.

## After that
tg-19 (the page's picture: LIB_LLMOUT/Screens_2026-12-23_Energy_Editor, the owner picks; take new ones, the View menu and console change), em-01 the editor in Python, fa-01 Face Studio in Python.
Slow Windows? HANDOFF_2026-12-23_RESTART.md: look at the clock first (McAfee).
