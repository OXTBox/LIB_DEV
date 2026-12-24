# HANDOFF 19 Dec 2026, ds-01 (Opus): nine more games with drawing scripts. START HERE

The owner tried a few of the games ("everything is working fine"). MERGED to main (the bridge: master) and PUSHED on their word, 19 Dec, in
LIB_GAMES, LIB_ig3d, xt3D_Raylib_Livecode_Bridge, LIB_EDITOR, LIB_PUBLIC, LIB_DEV, LIB_SYSTEM. ds-01 is done and off the Priority Tube.

## What is there
- 34 drawing scripts in LIB_GAMES/Vibecode3D_Games/<Game>/Data/Scripts/Wireframe/<Kind_Name>/; the nine games ask with `Mesh.Drawn`.
- Numbered kinds: `Shape.Drawing` (LIB_ig3d/livecode/contract_calls) looks for the kind's own folder, then for the one without the number.
  Vine_Pit, Vine_Floor and Land_Rock are such families.
- Install: DATA_DIRS in vibeinstall.py and nine rows of catalog.tsv.

## Tested, both engines (OXT-Beyond and 9.6.3)
- drawing_games_headless.txt: the 34 new lines. On the games before the change every mesh was the same as its line; after it too. New: levels 1
  to 5, each kind has its script (a missing one is a box and nobody is told); the bat's width by level; the family rule. Seen to fail when a
  script is taken away and when the bat ignores its level.
- drawing_scripts_headless.txt, shape_games.sh with the nine: all pass.
- 83 older OXT-BEYOND test files before and after: the same result line for line, 4299 pass. 17 of the 83 fail, the same 17 before. t70: 168 pass before and after.
- Python window: the nine run 520 frames, every script found, none failed. A picture of each looked at: cannon, gems, lander and fish are
  pointed, nothing is a box that should not be.
- Speed: Soft Landing's level start 3 ms before, 4 ms now (18 rocks).

## Not done, to tell the owner
- The Shape tab works on one number of a family only (one pit, one rock). A file of the user's in a family folder (Vine_Pit) is not used, and
  nobody is told (read from the code, not tried). A way for the whole family is not built.
- The installed copy on V: is not refreshed. The xRay bench was not run with the nine.
- `vibeinstall.py catalog` would add 16 games that catalog.tsv does not list (Bank Shot Bounce, Nine Ball, Meadow Marsh, the Sonnet games ...) and move
  Photon Ball's beta to main. Not taken: the owner's choice.
- ISSUES 0066: the Python window keeps a hidden stack for each drawing script.
- The older tests here are 83, a wider pick than the 52 of HANDOFF_2026-12-19_END.md. So 11 more failing ones than it names: t15 t17 t21 t23 t26 t29 t30 t39 t46 t56 t82. They failed before this work; the causes
  were not looked into (t15 t21 t23 t26 stop at Camera.Reset, like 0065).

## Next
The top of the Priority Tube: fo-01 (LIB_FONT: catalogue our ways of making fonts), then s1-18 (ready-made screens), unless the owner moves them.
PRIORITY_ORDER.txt still shows ds-01 first until the Tube app is opened again: skip it.
Not on the tube, not decided: drawing scripts for the bigger games. Those that swap shapes (Dead Days, Meadow Marsh, Vector Toss) need a thought first.
