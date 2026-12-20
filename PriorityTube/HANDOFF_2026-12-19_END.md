# HANDOFF 19 Dec 2026, end of the day (Opus)

**ds-01 is built: START from HANDOFF_2026-12-19_NINE.md.**

Merged and pushed on the owner's word, 19 Dec: click-to-pick, the Shape tab, drawing scripts (Bat Duel, Rock Field), Save game / Save game as...,
the fix in xtalk_py. Post: LIB_PUBLIC/posts/2026-12-19_drawing_scripts_save_game.md (discussion 31). No branch is waiting.
How it works: LIB_EDITOR/entity_editor/README.md. Details and the owner's words: HANDOFF_2026-12-19.md, _SHAPE.md, _DRAWING.md.

## NEXT: ds-01, top of the Priority Tube (the owner: "yes put that revision plan at the top of priority tube")
Nine small games get their drawing in scripts of their own, as Bat Duel and Rock Field have. One branch, one batch. The bigger games later.

| Game | Kinds | Watch |
|---|---|---|
| Wall Breaker | Wall.Bat, Ball, Brick | the bat's width changes by level |
| Long Worm | Worm.Seg, Food, Wall, Rim | |
| Sky Raiders | Raid.Raider, Cannon, Shot, Bomb, Shield | Cannon: Pyramid(4, 26, 30) |
| Vine Run | Vine.Runner, Log, Gem, Rope, FloorEnd | Vine.Pit1.., Vine.Floor1..: NUMBERED; Log Prism(8, 16, 30), Gem Pyramid(4, 12, 18) |
| Cross Traffic | Cross.Walker, Car, Strip | |
| Stack Down | Stack.Block, Well | |
| Soft Landing | Land.Lander | Land.Rock1..: NUMBERED, each its own height; Lander Pyramid(4, 16, 26) |
| City Shield | City.Block, Streak, Cross, Burst | Cross Prism(4, 14, 4), Burst Prism(12, 10, 4) |
| Deep Dive | Dive.Diver, Fish, Pearl, Line | Fish Pyramid(3, 14, 36), Pearl Sphere(8, 4, 6) |

1. **Numbered kinds first.** One script for the family: when a kind has no folder of its own, Shape.Drawing looks once more without the digits at
   its end (Vine_Pit3 -> Vine_Pit). The Shape tab then still works on one number only (kind:Vine.Pit3): say so, or find a way for the family.
2. **Each game:** `Mesh.Define "X", Mesh.Drawn("X", w, h, d)`; the numbers are the whole size (a prism's or pyramid's radius twice), the script
   halves them. Files: <Game>/Data/Scripts/Wireframe/<Kind_Name>/<name>_001.txt, first line `-- <Kind>`.
3. **Each game:** a line a kind in LIB_EDITOR/tests/drawing_games_headless.txt (the old mesh call): exactly the same points, faces, radius.
   Run it on the games as they are first, so a line that checks nothing is seen.
4. **Install:** DATA_DIRS in LIB_PUBLIC/install/vibeinstall.py and the data column of catalog.tsv.
5. **Once, at the end:** the 52 older test files (six fail since before: t33 t34 t35 t36 t48 t85), t70, shape_games.sh with the nine, and a picture
   of each in the Python window (a box where none belongs = a script not found or failing: ask Shape.Faults()).

## After that (not decided)
- The bigger games. Those that swap shapes while they play (Dead Days, Meadow Marsh, Vector Toss) need a thought first: a kind for each picture.
- The user's overrides in xRay and the Python window; only the Game Player looks for them.
- A copy of the game's rules with Save game as...; now a saved game points at the first game's script.

## Not known
The xRay bench itself was not run with drawing scripts. Saved games submenu and the lock on swapped kinds: not heard of from the owner.
V: is not refreshed, its launcher does not list saved games.
