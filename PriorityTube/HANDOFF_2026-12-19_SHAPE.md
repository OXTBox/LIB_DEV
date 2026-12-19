# HANDOFF 19 Dec 2026, second (Opus): the Shape tab, BUILT on `shape-tab`, the owner has looked; kept + locked added after it

**MERGED + PUSHED 19 Dec on the owner's word. START from HANDOFF_2026-12-19_END.md; what follows is as it was written.**

Branch `shape-tab` in LIB_EDITOR, LIB_DEV, LIB_ig3d, LIB_GAMES, xt3D_Raylib_Livecode_Bridge, LIB_SYSTEM: checked out in the real folders, so the Game
Player has it. Merge them together. Not merged, not pushed. Click-to-pick (main in the same repos) is not pushed either.

## To try
Any game > ... > Entities... > pick a kind (or click an object) > Shape. A click on a made model puts it on every object of that kind.
Simple shapes: a name and three numbers. Own script: the shape now as a script, to change; "Use this script" runs it.
"The game's own shape" takes it off. Dead Days, Meadow Marsh, Vector Toss: kinds get a `~` when the game swaps them itself (press Play first).

## What is there
- `Entity.SetShape "kind:Rock", shape` (and GetShape, ClearShape): LIB_ig3d contract_calls, ENGINE_CONTRACT.md section 4. What each shape is, and the limits:
  LIB_EDITOR/entity_editor/README.md, "The Shape tab".
- `Mesh.Define` (the bridge's overrides) asks for a shape first: the game defines its mesh again, the shape stays. The mesh's name stays, so effects,
  the list and games that count their kinds see no change.
- Radius and collisions stay; the laser hits the game's own faces when the model has only lines.
- `Entity.SetMesh` notes which kinds a game swaps (gMeshSwaps). Player: Player.ShapeTools, Player.SwapsShapes, Player.ShapeReset.

## The owner's answers, 19 Dec, and what was done
1. **Keeping:** "For now the models and simple shapes should save like effects." DONE: LIB_CONFIG `shapes_<game>`, put on after Game.OnStart, also at a new
   level and Reset. An own script is not kept: it waits for the rewrite below. A script found in the settings file is never run.
2. **Games that swap:** a note is fine for him, "but i'm the dev not an average user, so Lock the Controls so it's clear for them". DONE: a `~` kind is
   dimmed and locked; only "The game's own shape", Copy and Reset work. A kind is known once the game has swapped it; it stays known at a new level and Reset,
   not at the next start of the program.
3. **Files:** left out for now: "Most files aren't optimized for this vector graphics format, and I want to keep as much of the content creation completely
   within the engine instead of chasing files and bloating the downloads."
- He looked at the first version in the real window: the yellow note is not cut off, Return works in the script field. The lock he has not seen.

## NEXT DIRECTION, his words (nothing started)
"we may need to **rewrite the games to use scripts for drawing from the start**, ie, their object drawing functions are not integrated into the game logic
script. At the minimum we'll need to add a '**look for overrides**' option to all the games anyway (or the game player). The 'own script' method should
probably be integrated when we've nailed down this customizable game re-write, which would include '**save game**' and '**save game as...**' options so the
changes stick."

Thoughts for it (mine, to settle with him first): the Game Player is the one place for the overrides (it already puts effects, properties and shapes on after
Game.OnStart); a drawing script has the form the Shape tab uses, `function Shape.Make pKind`; "save game as" would make a copy of the game under a new
name with its drawing scripts beside it, the original untouched. Try it on one small game before touching the others.

## Not done, not known
- xRay and the Python window: not run. (By reading: xRay leaves faces that are not drawn unfilled, so a lines-only model should show.)
- iGame3D XT still has its own Skins.ModelMesh: the two should become one (the plan of the first handoff).
- A script that never ends hangs the game. V: not refreshed; an install needs nothing new (the makers are in Vibecode3D Common/Tools), not tried there.

## Tests (no window, both engines)
entity_shape_headless 27, entity_shape_skin_headless 4 (a shape over a skin; off: the skin is back), entity_editor_headless 130, shape_games.sh ten real games (each kind another shape, played, taken off: the same picture),
pick_games.sh, the regression files: the same six fail as before (t33 t34 t35 t36 t48 t85; t48 names player line 106 now, was 104). Contract check clean.
shape_speed_headless, alone, 60 objects a frame: box 14 ms, robot 23, car 40, a 380-line sphere about 220.
