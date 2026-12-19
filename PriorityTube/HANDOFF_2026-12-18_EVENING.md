# HANDOFF 18 Dec 2026, evening (Opus): the Entity Editor MERGED + PUSHED after the owner's look

The owner on the Effects page: "menu is bulky and weird for so many options without live update, we should make specific editor stack" and
"everything should be entity oriented from scripts". His template and pictures: LIB_LLMOUT/Read/LIB_Entity_Editor.

Branches `entity-editor` (made on top of `effects-page` where there was one): LIB_EDITOR, LIB_DEV, LIB_SCREENS, LIB_PUBLIC, LIB_SYSTEM, LIB_ig3d,
LIB_GAMES, xt3D_Raylib_Livecode_Bridge. Merged together and pushed on the owner's word: "that's all working great".
`effects-page` is inside it: merging `entity-editor` brings the Glow fix (ISSUES 0063) too.

## After the merge, same evening: the Object tab, BUILT on `object-tab`, waits for the owner's look
The owner's list: name, label, opaque, visible, disabled, showName, antialiased, lineSize, dashes, arrows, points, markers. Branch `object-tab` in LIB_EDITOR,
LIB_DEV, LIB_ig3d, LIB_GAMES, xt3D_Raylib_Livecode_Bridge, LIB_SYSTEM: merge together; not merged, not pushed.
- Calls: `Entity.SetGraphic who, property, value` (and Get / Shown / Clear). Kept per game, LIB_CONFIG `object_<game>`. What each does: LIB_EDITOR/entity_editor/README.md.
- The player: properties go into the batch signature; opaque ones into `VB_OP_n`, ordered by distance, HUD above (Player.OpaqueDraw).
- The owner's look: the tab looks good. Their word: Opaque out of the window for now (objects are drawn together; Entity.SetGraphic still takes it),
  marker size and shape in (done, same branch); **they look once more, then merge**.
- Their idea for the drawing: many objects in ONE graphic, `points` = where they are, `markerPoints` = the shape (300 bouncing balls = 300 points).
  Probed in both engines: 300 triangles in one graphic, lineSize 0, draws fine. All in it share shape, size and color, flat to the screen.
  Not built: a kind drawn as one marker an object, at its place on the screen.
- Found: markers draw only in the polygon style, line color = hiliteColor, filling = borderColor; `opaque` does nothing on separate segments, so the
  outline is filled; a message in the editor was wiped within a quarter second ("copied"): now it stays 3 seconds.
- Tests, both engines: entity_editor 82 (with letters typed into Label), entity_graphic 26, entity_effects 20. The 46 files: the same six fail as below.
- Not seen in a real window. V: not refreshed.

## What is there
1. **Script calls** (LIB_ig3d contract_calls, so in the engine library for XT and xRay): `Entity.SetEffect who, effect, settings`, `Entity.GetEffect`,
   `Entity.ShownEffect`, `Entity.ClearEffects`. Who: an id, `kind:<mesh>`, `all`, `words`, `shots`, `particles`. Kept in gEntityFx.
2. **The window**: LIB_EDITOR/entity_editor (no new LIB). EFFECTS on the pause screen, or ... > Entities... . It only writes those calls, and
   shows the line. The game stands still without its menu while it is open; Play lets it run. At the screen's left; the game window
   moves right when both fit, and back.
3. The Effects page (LIB_SCREENS GUI/Effect_Options) is gone; its saved values are turned into whole effects at the next start (he has some:
   effects_BatDuel).

## Choices made for him, easy to change
- Drawn tabs, not his native Tab Menu (the LIB_THEME house rule). One effect's settings at a time, not five windows.
- Action and Shape only tell facts. The ? tab is help.
- One object's effects ARE kept, by id, as on the page he tried (his Duel.Ball_5). Still his question: in a game that makes objects at random
  the id may be another one next time. The owner: games may need rewriting around a more dynamic way of drawing; for now we see what goes right
  and wrong.

## Tests (both engines)
LIB_EDITOR/tests/entity_editor_headless.txt 47 (real player + editor, replaces LIB_SCREENS t113), entity_effects_headless.txt 20. Then every
test file that loads the player, the engine or lib_screens (46 files): failures only in
- t33, t34, t35, t36: Camera.Reset, the tests' own fault (ISSUES 0065, cause found, one-line fix written there, not applied);
- t48: pairs today's player with the older engine on V:, passes with the project's engine (so it passes again when V: is refreshed);
- t85: LIB_ig3d/Data/Core/Vibecode3D_core does not compile; that file was not touched here. Not looked into.
Script time a frame, 60 objects, no window: 12.1 ms before and after, +0.3 ms with a glow on all of them (painting not in it).

## Not known
- Seen by the owner in a real window: works well, settings subtle. Not reported one by one: sliders while dragging, Other... (the system's color dialog), the two windows'
  places, typing a number, fps with effects. Pictures without a window: LIB_LLMOUT/entity_editor_pictures.
- The Python window: not tried (ISSUES 0064 was open before).
- His saved Glow is still ON (200%, Bat Duel 400%), so games glow until it is turned off on the Screen page.
- V: not refreshed.

## A trap
Making any new stack while the engine library is in use lets the engine hear it open and build its own start scene over the game's. Lock messages
around the create, and give the new stack empty preOpenStack / openStack / openCard handlers (entity_editor does).

NEXT after the look: click an object in the game to pick it; Action and Shape that change things. Then the tube's order.
