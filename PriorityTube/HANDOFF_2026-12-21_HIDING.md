# HANDOFF 21 Dec 2026, fifth (Opus): hl-01 Hiding review. START HERE

MERGED + PUSHED 21 Dec evening on the owner's word (City Editor, VectorMap, Hunter, Canyon stay as they are). Was built on branches `hiding-review` in LIB_EDITOR, Vibecode3D, xt3D_Raylib_Livecode_Bridge (its main is `master`), LIB_GAMES,
LIB_DEV, LIB_SYSTEM. Not merged, not pushed: waits for the owner's look. The tube bubble hl-01 stays open until then.
The whole write-up, the table and what is left for the owner: LIB_GAMES/tests/hiding/HIDING_REVIEW.md.

## In one line
Hiding did nothing because the buildings were lines only. Now they are closed solids (same lines when Hiding is off), so
modes 1-3 hide their far sides and what is behind them, in XT and xRay.

## Look at it
Game Player (or the xRay bench), the Screen page's Hiding line, try 0 and 3 in:
1. **DeadDays**: the houses' far walls, windows and roofs go; a house hides what is behind it.
2. **MeadowMarsh**: the same for the village houses.
3. **Block City Hustle / Fare Dash**: the blocks hide their far edges and the cars behind them.
4. **uDead**: with Hiding 1-3 the walls are solid boxes (as in uDead_CullTest), off: the wire walls as always.
The Python window already showed DeadDays at mode 3 with no errors, and its houses drawn without their far sides.

## Changed
- LIB_EDITOR `iGame3D_XT/Tools/v3d_buildings.livecodescript`: Bld.Hull, Bld.Face; Bld.Box has faces.
- Vibecode3D engine source: Mesh.CullLinesOnFaces (called from Mesh.CullTables); bridge `vibe_engine_xt3d` regenerated.
- LIB_GAMES: Hust.AddBox, Fare.AddBox (faces), uDead (BuildSolids + ShowChunks swap on Cull.Mode()).
- Tests: LIB_EDITOR/tests/hiding_buildings_headless.txt (OLD_BLD = old tool for the same-picture check),
  bridge tests/hiding_buildings_bench_headless.txt, LIB_GAMES/tests/hiding/ (survey, same_picture.sh, uDead walls).

## Questions for the owner (in HIDING_REVIEW.md)
City Editor buildings (8 edges, no footprint on purpose: make them solids?), VectorMap, open sheets (Hunter, Canyon),
Tabletop Racers' slow mode 3. Mode 3 costs a lot in XT on busy scenes (DeadDays 41 -> 96 ms, city games 11 -> ~70 ms).

## Traps met
- Bld.Face with `param()`: start at param 2 and stop at the first non-number (paramCount gave one more corner).
- A test mesh must be `Mesh.Get` (finalized) before Mesh.CullBuild, or it reads as not closed.
- In a bare Vibe.Begin scene the camera looks toward smaller z: "behind" is a smaller z.
- First-person games (uDead) show very little in one headless frame: whole-frame counts say little there.
- t34 throws on main too (ISSUES 0011); t56 as well, its stack was removed 22 Nov (ISSUES 0072, new).

## Next in the tube
After his look: merge on his word; then s1-33.
