# The 22 Dec pass: TOP GOALS, then the first beta from GitHub

The owner's word, 22 Dec 2026: *"update TOP GOALS of priority tube with as many steps as necessary to assure the xray, python,
elements work as much as possible in this pass; when that is done, refresh the V: drive installation as if we are shipping products
to beta testers/developers for the first time, through github as individual parts ... so I can test it by hand as confused as anyone
else will be. Plan for a period where you will control the screen and take screenshots to support your documentation and
presentation. Perhaps copy Priority_tube and create Presentation_Tube that remembers all the important details of a public release."*

The steps are bubbles **tg-01 to tg-17** at the top of the Priority Tube (`extra_items.txt`; the why of each says `TOP GOAL n`,
which `tools/tube_items.py` puts above everything, in order). x1-20 (the Python review) is folded into tg-08. The Project Map's GOAL
card has two new lines. Work from the top, one bubble at a time; merge and push only on his word.

## The three engines (the names used below)
- **XT**: Vibecode3D, the pure xTalk engine, played in the Game Player (LiveCode 9.6.3 / OXT-Beyond).
- **xRay**: the raylib-xtalk bridge (xt3d.lcb -> xt3d.dll -> raylib 6.2), played in the xRay bench. `vibe_engine_xt3d.livecodescript`
  is GENERATED from the XT source: never edit it.
- **Python**: xtalk_py, which reads the same xTalk scripts and runs them in its own window.

## Part 1. Make everything work (tg-01 to tg-09)
1. **tg-01 The big table first.** Everything we know about xRay (STATUS.md, 11 Nov) and Python (GAMES_SURVEY.md, 26 Nov) is weeks
   old. One table, measured now, hidden, in parallel parts: every game x {XT, xRay, Python}; our apps x {XT, Python}; the 227 raylib
   examples x {xRay, Python}. Result: ok / error (where) / hang (where) / slow (fps). File: `ENGINE_TABLE.md` here. Every later
   step names its rows in it, and the table is measured again at the end of Part 1 to show the pass worked.
2. **tg-02 Tests green.** One script runs every test set in parts at once (LIB_SYSTEM/tools/run_all_tests.sh); stale tests fixed
   (ISSUES 0005, 0006, 0011, 0021, 0065, 0072, t89), the rest ticketed. From then on it runs before every merge.
3. **xRay (tg-03 to tg-05):** games in the bench from the table; the owner plays three in a window; tickets 0038, 0041, 0042; a true
   STATUS.md; raylib-xtalk 0.2 (his Package step for the .lce, then make_release.py; publishing on his word).
4. **Python (tg-06 to tg-09):** the games survey again (now 67 games) and its fixes; the Python tickets (0028, 0035, 0037, 0045, 0046,
   0051, 0058; 0050 explained, not fixed: LIB_SFX is Windows only); the 227 examples (x1-20) hidden first, then his sessions of about
   20 with a "what you should see" list; our own apps in the Python window.

## Part 2. The first beta, from GitHub, as parts (tg-10 to tg-14)
The idea: a beta tester or developer meets us on GitHub (OXTBox, 59 public repos), not on this PC. So the test must use only what
GitHub gives.
- **tg-10 Every part stands alone.** For each public repo: download it fresh into a scratch folder that has no `~/projects`, with the
  WSL fallback switched off (`global bNoWSL`, see Game.FindFile), and follow its README word for word. The trap this catches: on this
  PC every game silently finds missing files in `//wsl$/.../projects`, so a hand test here passes when a stranger's would fail.
- **tg-11 A first page for strangers** in every repo (32 of 59 have no GitHub description yet).
- **tg-12 His release questions on one page** (RELEASE_QUESTIONS.md, drafted now). Nothing in Part 2 goes ahead of his answers.
- **tg-13 Install from GitHub only.** A staging folder filled from OXTBox (release zips + each repo's main, as get_everything does),
  then `vibeinstall.py` installs from the staging folder onto V: (`VIBE_PROJECTS` points at it). The old V: install goes first,
  through its own `uninstall.log` (it keeps folders holding files it did not install). His own V: folders (APPS, Documents,
  Screenshots, his private documents) are never touched or copied.
- **tg-14 The fresh V:** + `Start Here.txt` on the Public Desktop. Claude runs the personas (escape_sim.py) and a no-WSL check; then
  **he tries it by hand, as confused as anyone**, with notes going through the in-game notes (F2) as always. p1-02 / ISSUES 0018 (the
  missing library on the tester's PC) is part of this check.

**The owner's answers (22 Dec, RELEASE_QUESTIONS_With_Answers.md): the products, in this order.**
Always ship the scripts and stacks too (players and developers both: two "Start here" lines on one page).

| # | Product | What a stranger downloads | Bubble |
|---|---|---|---|
| 1 | Game Player kit: Renameable_Game_Player_Launcher and the scripts it is built of, organized and documented | inside the Library and raylib-xtalk installs | tg-18 |
| 2 | Vibecode3D Library (the games; the betas Dead Days, Grid Sprint, Interceptor Run shown) | release zip: Library.exe + games + Common | tg-13, tg-14 |
| 3 | raylib-xtalk 0.2 | release zip: extension + examples | tg-05 |
| 4 | Energy Editor (LIB_EMITTERS), as soon as raylib-xtalk is done | the repo + its stack | tg-19 |
| 5 | xtalk_py (for developers) | the repo; Python 3 + requirements.txt | tg-06 .. tg-09 |
| 6 | Menu Screen Maker with LIB_SCREENS | the repo (stack + launcher) | tg-10, tg-11 |
| 7 | Comfy Games: ship it now (owner: "let the world have a taste of it"), on V: too | LIB_COMFY; one installer later (n-cf46e52a) | tg-13, tg-14 |
| 8 | XTJSON: a window for it first ("time for a GUI") | the repo + the new window | tg-20 |
| - | iGame3D XT stays held | | |

Decided too: versions 0.9 "early access", raylib-xtalk 0.2 (owner: "follow your lead"); the unsigned-program warning accepted
and said on the page; the shortcut on the Public Desktop; tester notes through the in-game notes (F2) + the tester pack,
developers through GitHub issues. The owner's idea for later: in the ideal case a tester's feedback goes through our applications
**to an LLM** more than to the project (the game notes already write LIB_LLM/tell files: a model could read and answer them).
The game wishes p1-27 can wait; p1-17 is cleared (the dig was meant for Squad Buggy, done); p1-02 belongs to this pass.
The screenshot bubble (tg-16) waits ready; the owner says when a session starts.

## Part 3. Pictures and pages (tg-15 to tg-17)
- **tg-15 The Presentation Tube** (design below). Its first bubbles come from `RELEASE_DETAILS.md` (written now).
- **tg-16 The screenshot sessions**: see "The screen" below.
- **tg-17 The pages**: a getting-started page per product with his picked pictures, a "Start here" landing page
  (LIB_PUBLIC/index.html), the post; then the link goes to the first testers on his word.

## The screen (tg-16): Claude drives, the owner watches
Standing rule (19 Nov and 25 Nov): never a picture of the whole screen; private windows and private photos were caught twice.
- **He starts each session.** He closes private windows first and says "go"; he can stop it at any word.
- **Only our windows, one at a time:** a stack's own `export snapshot from this card` (OXT-Beyond bridge look_at_card), raylib's
  `TakeScreenshot` of its own window, the Python window's own frame (xtpy_snap). No `from rect` of the screen, ever.
- Before a stack picture: every image whose fileName points outside our repos is blanked (the 25 Nov private-photo case).
- Pictures go to `LIB_LLMOUT/Screens_<date>/` (local, not in git), each with a one-line caption file.
- **He picks** which go public; only those are copied into the repos (as with the GIFs: only his hand-picks go online).
- A shot list per product is written before the session, so it is short: start screen, one game playing, the pause screen,
  the title card, the Maker, the xRay bench, the Python window, the Library on V: as installed.
- Windows that are scaled (scaleFactor 0.95) are pictured at scale 1 (the offset trap).

## The Presentation Tube (tg-15): design
A copy of the Priority Tube that never touches the Priority Tube's files.
- Folder `LIB_DEV/PresentationTube/` (this one): the stack, `items.txt`, `extra_items.txt`, `sizes.txt`, `tools/`.
- Its own inbox files in `LIB_LLMIN/LIB_DEV/`: `PRESENTATION_ORDER.txt`, `PRESENTATION_REMOVED.txt`; comments on the board
  `PRESENTATION TUBE` in the shared BOARD_COMMENTS.txt (the board name keeps them apart).
- The one change to the tube's script: the file names come from one place (the stack's folder name picks them), so both tubes run
  the same script. t40 runs for both.
- Its bubbles are not work steps but **things a release must not forget** (RELEASE_DETAILS.md), each with done / open, kept
  between releases: the next release starts from the same tube.

## Not done tonight
Nothing is built, installed or pictured. Written: this plan, RELEASE_DETAILS.md, RELEASE_QUESTIONS.md, the 17 bubbles, the GOAL lines,
the hand-off. V: is untouched.
