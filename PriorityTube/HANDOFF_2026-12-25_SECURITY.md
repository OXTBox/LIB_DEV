# rn-01 and sc-01, the security step (25 December 2026, Opus): DONE, see the end

**The state now is at the end of this file ("Done 25 Dec, morning").** Everything between tells how it came to be.

The owner, 25 December: (1) take the renaming steps off the GitHub pages: yes. (2) "Yes, actually let's do a security step on the itch.io uploads." Both are at the top of the tube.
**Nothing goes up to itch.io before sc-01 is done**, tg-19 (Energy Editor) included: the three zips in `V:\itch_test` have the old launcher.

## Where it stands (25 December, later, Opus)
- **rn-01 DONE on branch `simpler-first-steps`** (LIB_GAMES, LIB_DEV, LIB_ARRAY, LIB_EDITOR, LIB_CITY, LIB_VectorMap), not merged, not pushed. With the four projects alone GameList.exe
  shows an EMPTY list: its names come from LIB_GIF/tags. So LIB_GIF is now a fifth part on the pages. Tried from a fresh download in C:\rn01_fresh: 63 games, Canyon plays, the list is back, clean end, 3 of 3.
  At the push: LIB_DEV's one-line description on GitHub also says "rename one small program" (a repo setting, not a file).
- **sc-01 BUILT and tried on Windows, branch `itch-launcher`** (LIB_PUBLIC, LIB_COMFY, LIB_DEV), not merged, not pushed. In LIB_DEV it holds only the 0110 fix of game-player-kit, not the private kit page. **The owner tries the three new downloads next.**
  - One program for all three (LIB_PUBLIC/itch/program, README there), built in OXT-Beyond. New zips in V:\itch_test; the old three are in Previous_BUILDS/2026-12-24_old_launcher_do_not_upload.
  - A planted script: the old program ran it (renamed, and by file); the new ones never, in 24 tries (tests/attack_windows.py). Each refusal shows a message, but for one: with the engine's own word
    `-ui` first, nothing is seen and nothing runs.
  - Closing: 60 of 60 with exit code 0 (browser, game, Comfy game, tool, Energy Editor, raylib bench). Sweep: 64 of 64 games and 5 of 5 tools in both big downloads, 0 script errors.
    Started from the browser itself: game, tool, bench, Comfy Games and a game from its list.
  - Added: a port number on the command line only counts when the user has the AI port on (tried: off = shut). "-" is allowed in names (saved games may have it).
  - The builder asks to save even after revIDESetUnedited when the stack is new: only the owner can answer it.
  - `ask` tried too (the browser's port question): seen, waits, closes; exit 0.
  - The zips in V:\itch_test are for trying: made with `--ref itch-launcher,simpler-first-steps`. After the merge: build again from main (no --ref), compare with the tried folders, run
    itch/tests/attack_windows.py, close_windows.py and sweep.py, and only then the upload.
  - The `game-player-kit` branch still waits: starter game, private guide, 0109's launcher fix. Its README line "copy, rename, play" must not reach main.
  - The owner decides: a warning when files were changed since the download? (my advice: no); tg-09 off the tube?; the older posts that tell of renaming.
  - Left for the owner to delete: C:\rn01_fresh, V:\itch_test\attack_try, V:\itch_test\program_build\build1.

- **The owner tried the three downloads: they work as expected.** His wish, done: new numbers and a change log in the projects folder of each zip, a registry of all that goes out
  (LIB_PUBLIC/Changes, README there). Trial zips now in V:\itch_test: Vibecode3D 0.9.1, raylib-xtalk-games 0.2.2, Energy_Editor 0.9.1 (same program; attack test and 60 closings run again, clean).
- **Already public with the OLD launcher:** xaction.itch.io/vibecode3dgames and /raylibxtalkgames, published 24 Dec 17:30. Open to the owner only since 25 Dec; replaced by the new zips.
- The web version (LIB_WEB, a cloud session of his) will stand beside the downloads, which are for offline use.

## rn-01: the GitHub pages (first, small)
| Page | Where (25 Dec) |
|---|---|
| LIB_GAMES/README.md | line 19, steps 2 and 3 |
| LIB_DEV/README.md | line 5 (picture note), 19, 114 to 117 (section "One game, one exe"), 126 (Script_Launcher) |
| LIB_ARRAY/README.md | line 13 |
| LIB_EDITOR/README.md | line 17 |
| LIB_CITY/README.md, LIB_VectorMap/README.md | line 17, line 33: "its name says what to play"; keep "double-click it", drop how it works |
| PresentationTube/first_pages/ LIB_GAMES, LIB_DEV, LIB_ARRAY, LIB_EDITOR | the same lines, else they come back |

- **Say instead:** double-click `LIB_SCREENS/games/GameList.exe` as it is, pick a game in the list. (The Game Browser needs an xTalk IDE on GitHub; in the zips it does not.)
- **Check first, with a fresh copy as in tg-10:** GameList.exe with only the four projects; does its list hold every game the page names; what does it show without LIB_GIF's pictures?
- Search again before finishing: `GameList.exe`, `rename`, `name the copy`, `named after`. Also look at LIB_SCREENS/README.md and the org's first page.
- **Ask the owner:** three posts (LIB_PUBLIC/posts 2026-11-29_vectormap, 2026-11-30_raylib_examples_day, 2026-12-15_menu_pictures) tell of it too, and stand in the Discussions. Edit or leave?
- `Game_Player_Kit/README.md` stays on branch `game-player-kit` (ours only). The rest of that branch (0109, 0110) can be merged without it: ask.
- The owner's yes is for the pages. LIB_DEV and LIB_SYSTEM main also hold commits not yet pushed: say so before the push. A push is also a post; keep that post plain ("simpler first steps").

## sc-01: the itch.io programs
**Now:** `Vibecode3D.exe`, `raylib-xtalk-games.exe`, `Energy_Editor.exe` = LIB_DEV's Script_Launcher.exe, renamed by LIB_PUBLIC/itch/make_itch.py. It opens
1. the script named like the program, beside it (so a renamed copy opens another script);
2. any stack given as its first argument: a file dropped on the program is one too. Our own second copies use this: `<exe> <this file> play|bench|tool|comfy <name>`.

**Wanted:** a launcher of their own (LIB_PUBLIC/itch, stack + script), one build for each download, or one build that knows only our three script names.
- The script it opens is written into the program. The program's own name does not matter; a renamed copy still opens the same script.
- Arguments: only the words `play`, `bench`, `tool`, `comfy` and a name, then a port number. No path is ever opened. Anything else: a message, and it ends.
- `play` / `bench` / `comfy`: letters, digits and `_` only, and the game must be in the list the browser shows. `tool`: only lines of `browser_tools.txt` (so no `..` and no full path).
- To change with it: `Kit.Go` in launcher.livecodescript ($2 $3 $4 become $1 $2 $3), launcher_energy.livecodescript, the command line in LIB_DEV game_browser (about line 651) and LIB_COMFY
  Player/comfy_games (about line 903, it hands over a file path today), itch/sweep.py, make_itch.py (`SL`), the START_HERE texts and itch/pages if they speak of it.
- Look at too: the AI port (off until turned on, this PC only, token in C:\LIB_MCP): while on it runs any code sent with the token. Is that said plainly beside the switch and in START_HERE?

**What it cannot do, to tell the owner:** the scripts in the folder are text, made to be changed. Whoever hands on a changed folder hands on changed code, as with any program folder.
A check that says "these files were changed since the download" is possible (a list of fingerprints in the program); it would also speak up for everyone who changes a game as we invite them to. The owner decides.

**Building it (Claude can, through OXT-Beyond's bridge; the owner has it open and allows the runs)**
- Work on a copy. `revIDESetUnedited "<stack>"`, then `revSaveAsStandalone "<stack>", <new empty folder>, false, true`. The run can pass 40 seconds: that is not a fault.
- Take the cREVGeometry... property sets off all objects first. Title, build folder and icon paths in cRevStandaloneSettings must not name the owner's PC. Check the stack file before the build:
  the .exe itself is packed and cannot be searched.
- ISSUES 0109: close the Answer Dialog quietly before the first `answer`. 0099: include the Ask Dialog. 0110: never `quit` inside a closing window (use game_launch's GL.Quit; that fix is on
  branch game-player-kit and must be in what make_itch.py takes: `--ref` or merged).
- LIB_HELP goes into KEEP in make_itch.py now (BitEditor's Help).

**Tests before it is done (real .exe on Windows, from V:\itch_test)**
1. Browser, a game, a tool, a Comfy game, and for raylib the bench: each starts from the browser. Then `sweep.py` over all games and tools. The owner's Documents set aside first.
2. A renamed copy opens the same front window, not a script of the new name lying beside it.
3. A stack as argument, a file dropped on it, `tool ../../x`, `play ../x`, `comfy C:/x`, an unknown word: a message is seen, nothing is run. Use a harmless stack that writes a file; the file must not appear.
4. Closing: exit code 0, ten times. The messages can be seen (a visible window, not only a running program).
5. `run_all_tests.sh`; then the owner tries all three; then the zips are ready for the owner to upload.

## State of the step before this one (tg-18)
- Branch `game-player-kit` in LIB_DEV, not merged, not pushed: starter game, tests, launcher and player fixes, the private guide. Details: end of HANDOFF_2026-12-24_NIGHT_RESTART.md.
- The owner answered "Don't Save" to the builder's question; right, the work copy was already saved.
- To try, for the owner: `V:\itch_test\Game_Player_Kit_try\GemHop.exe`. Still unanswered: can tg-09 leave the tube?
- Tests: see TESTS_LAST_RUN.md in LIB_SYSTEM.

## Done 25 Dec, morning (rn-01, sc-01 and raylib-xtalk)

- `simpler-first-steps`, `itch-launcher` and `examples-download` are MERGED into main (LIB_GAMES, LIB_ARRAY, LIB_EDITOR, LIB_CITY, LIB_VectorMap, LIB_DEV, LIB_PUBLIC, LIB_COMFY). Pushed 25 Dec.
- The owner's raylib-xtalk upload is now the product `raylib-xtalk-examples` 0.2.2 (`make_itch.py examples`): the GitHub release 0.2.1, our program, raylib's example files.
  It loads raylib from its own `extension` folder; the first upload needed C:\xt3d, which only the authors' PC has.
- Final zips, all with the same program (md5 9e0c4863...), in V:\itch_test: Vibecode3D 0.9.1, raylib-xtalk-games 0.2.2, Energy_Editor 0.9.1, raylib-xtalk-examples 0.2.2. Registry: `LIB_PUBLIC/Changes/OUTBOUND.tsv`.
- Tests on these zips: planted script ran in none; 70 of 70 closed with exit code 0; games 64 + 64 and tools 5 + 5 start, 0 script errors; 11 sample examples of 227 run (a test copy). Full test set 298 of 300 (tickets 0074, 0075).
- UPLOADED 25 Dec, all four, and marked in the registry: xaction.itch.io raylib-xtalk, raylibxtalkgames, vibecode3dgames, energy-editor-2d. The numbers are closed: the next build needs a new Version line in Changes. tg-19 done.
- The first raylib-xtalk upload was on 24 Dec (owner). raylib's example files stay in: nothing is sold and no donations are taken (owner, 25 Dec).
