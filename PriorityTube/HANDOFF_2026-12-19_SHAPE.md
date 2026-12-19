# HANDOFF 19 Dec 2026, second (Opus): the Shape tab, first step BUILT on `shape-tab`, waits for the owner's look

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

## For the owner to decide
1. **Keeping.** Now a shape is gone at a new level, at Reset and at the next start (effects come back); its line can be copied into Game.OnStart.
   Should it at least last to the next level? And between starts: Like effects (LIB_CONFIG, per game), or as a skin
   (Skins/<Game>, which iGame3D XT's Replace With Model writes)? Mine: LIB_CONFIG for made models and simple shapes, since they are a line of text.
   An own script kept that way would run at every start of the game: a separate yes.
2. **Games that swap**: now a `~` and a note, nothing locked. Is that enough?
3. **Files** (.wtf, .obj): not in yet.

## Not done, not known
- Nobody has seen the tab in a real window (OXT-Beyond was not open, 19 Dec): look whether the two-line note is cut, and whether Return gives a new line in the script field.
- xRay and the Python window: not run. (By reading: xRay leaves faces that are not drawn unfilled, so a lines-only model should show.)
- iGame3D XT still has its own Skins.ModelMesh: the two should become one (the plan of the first handoff).
- A script that never ends hangs the game. V: not refreshed; an install needs nothing new (the makers are in Vibecode3D Common/Tools), not tried there.

## Tests (no window, both engines)
entity_shape_headless 27, entity_shape_skin_headless 4 (a shape over a skin; off: the skin is back), entity_editor_headless 122, shape_games.sh ten real games (each kind another shape, played, taken off: the same picture),
pick_games.sh, the regression files: the same six fail as before (t33 t34 t35 t36 t48 t85; t48 names player line 105 now, was 104). Contract check clean.
shape_speed_headless, alone, 60 objects a frame: box 14 ms, robot 23, car 40, a 380-line sphere about 220.
