# HANDOFF 20 Dec 2026, s1-25 (Opus): uDead plays itself through. START HERE

Built on branches `udead-run` in LIB_GAMES, LIB_DEV, LIB_SCREENS and LIB_PUBLIC. Not merged, not pushed: it waits for the
owner's look. The s1-25 bubble stays on the tube until then.

## Before it, the same evening
- The owner's answer to the overlay question: yes, an overlay's console lines may run in the Maker's picture ("a consistent
  console GUI available from every screen of a standalone game (or any app)"). Written into HANDOFF_2026-12-20_OVERLAYS.md,
  the big plan (answer 5) and the s1-27 bubble.
- New bubble **ac-01 App-Console Review/Plan**, at the bottom of the tube, placed there by their word (tube rev 156).
  Committed on LIB_DEV main (8d0108b), LIB_SCREENS main (1078a7e).
- The owner named s1-25, so it came first, though s1-32 and s1-29 sit above it in the tube.

## Look at it
Open uDead in the Game Player. Escape: uDead's own pause screen, with LEVELS, CHARACTERS, HIGH SCORES and ROBOT RUN.
- **ROBOT RUN**: the game goes on and the robot plays the 30 maps of 2009, LivingInn to ArcadeTwoHard. On each map the dead
  rush for 6 seconds, then the robot cheats (J). The title says "LEVEL n OF 30   ROBOT RUN". A whole run should take about 5 minutes
  in a window (a guess from the game's clock: 6 s rush + up to 2.5 s a map; not measured in a window). ROBOT RUN again stops it. The console (F4) does the same: `uDead.Run` (`uDead.Run 0`: cheat at once,
  `uDead.Run "stop"`).
- After a run (or part of one): **LEVELS** lists the maps reached (picking one plays that 2009 map), **CHARACTERS** the cast of
  those maps by their 2008 model names (picking one is kept, and the runs file names it), **HIGH SCORES** the whole run first,
  then each map's best.
- Before any run, LEVELS shows Level 1 to 5 as before (the generated maps).

## What there is
- uDead (LIB_GAMES): `uDead.Run`, `uDead.RobotStep`, the runs file `Documents/My Games/Vibecode3D/uDead/uDead_runs.txt` (a
  line a map won: run, level, map, score, living, taken before the cheat, dead at the end, seconds, who), `uDead.MenuList`
  (level, character, high score, score), `uDead.MenuPick` (play level, character, robot; anything else is passed on). R's rush
  is now its own handler, uDead.Rush. Notes in uDead/DESIGN.md.
- The score is made up from the run, not the 2009 game's: 100 for each living the dead took before the cheat, 10 for each dead
  standing at the end, less 2 a second. Headless runs scored 10050 to 10630 (the game has chance in it); the rush takes 17 to 22 of the living before the cheat.
- Game Player (LIB_DEV): `Player.MenuList` asks the game first for every list, `level` too; Level 1..n only when it gives none.
  **The F4 console now reaches the game's own handlers**: a line whose first word is an on / command / function of the game's
  card (`uDead.Run 0`, `uDead.State()`) runs on the card (Player.GameHandles); before, the Game Player's console ran lines in
  the player only, so no game handler was found there (the Maker's overlay console already ran them in the game).
- After a run, LEVELS and a level picked put the game on the 2009 maps for the session: "..." > Level 3 is then SnipersAlley.
- Each run is named by its date and time to the second; the runs file keeps its header line.
- LIB_SCREENS: `Data/GUI/Menus/uDead_pause.txt` (the default pause screen plus four lines, lines 46 high so ten fit);
  MANIFEST.md, the big plan, menu_actions.txt and one Maker tooltip say uDead answers. Test **t116** (35 checks).
- LIB_PUBLIC: installs ship uDead_pause.txt (vibeinstall.py). V: not refreshed.

## Tests
- t116 (35 checks) passes on OXT-Beyond, LiveCode 9.6.3 and the Python runtime. A whole run headless: 6929 steps, about 20 s.
  It also covers: a level picked on the paused LEVELS page (the game goes on, on that map), the console line `uDead.Run 0`
  and `uDead.Run "stop"`, the real Player.Tick (step and draw) carrying the robot to map 2 (about 112 ticks), a second
  session reading the same runs file (lists, high scores, the character kept), two runs kept apart.
- t67 (Game Player console) passes on both engines; in Python it has the same 3 failures as before this change.
- All 31 LIB_SCREENS tests pass on both engines (2382 checks). In Python 17 clean (the 16 of before + t116); the others fail
  as before (the Maker is a binary stack there; t85, t95).
- LIB_GAMES run_tests.py 6 of 6. OXT-BEYOND t34 still stops at Camera.Reset (ISSUES 0065, open, not this) and t30 at
  Antack.FindFile on OXT-Beyond (it was like that before).

## Not tried
Nothing was seen in a real window: the pause screen's look with ten lines (headless it is only known that ten lines are on it), the robot in a moving window, the time a whole run
takes there, a level or character pick from a real click.

## If the Maker is open in OXT-Beyond
put_script.py rewrote the Maker stack's script (one tooltip). Close and reopen the Maker before saving it there, or the old
script comes back.

## Questions for the owner
- Characters are the 2008 model names as they are in the files (`thug fatjack`, `tomdrinman1 3k`, `civilianmale3TB`): 62 of
  them. Keep them raw, or tidy them (drop `3k`, `TB`), or only the named ones (thugs, chick, scientist...)?
- A character picked only gives the runs a name ("THUG FATJACK" in the high scores). Should it change anything in play?
- The Maker still shows made-up names with uDead under it. Should it ask the game under it (a small step)?
