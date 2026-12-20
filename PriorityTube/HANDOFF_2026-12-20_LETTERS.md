# HANDOFF 20 Dec 2026, fo-02 + fo-03 (Opus): the JSON export and the one letter table. START HERE

Both built, tested without a window, committed on branches. NOT merged, NOT pushed: they wait for the owner's look.

| Bubble | Branch | Repos |
|---|---|---|
| fo-02 | `font-json` | LIB_BIT |
| fo-03 | `letter-table` | LIB_FONT, LIB_SCREENS, LIB_ig3d, LIB_GAMES, xt3D_Raylib_Livecode_Bridge, LIB_PUBLIC, Vibecode3D |

Merge the seven `letter-table` branches together. LIB_FONT is on this computer only: before the others are pushed it needs a GitHub repository (owner's
word). Without it a copy from GitHub still works, with the built-in letters.

## fo-02: BitEditor, File > Export Font As JSON...
`CellMap.FontToJSON` (lib_cellmap), `Ed.ExportFont` (editor_stack); BitEditor.livecode rebuilt. A font now keeps its credit and settings in its `.font.txt`.
Test: `python3 -I LIB_BIT/editor/tests/py_font_json_test.py` (9 checks: our three fonts equal the files they came from). Headless 9.6.3 server only.
Not tried: the menu pick itself, the file dialog, its Cancel, pasting into the web page, OXT-Beyond.

## fo-03: `LIB_FONT/Data/Scripts/GUI/Text`
- `letters.txt`: 61 signs, read by the engine (both editions), the menus and the Maker. The Sequencer asks the engine (`VectorText.Table()`).
- `<Style>/<style>_001.txt`: Plain, Wide, Tall, Dotted, Broken; LIB_SCREENS only, not the games' own text.
- The user's own: `Documents/Vibecode3D/Data/Scripts/GUI/Text`, first. A new folder is a new style in the Maker's list after a restart.
- Copies built into the programs are made from it: `LIB_FONT/tools/sync_letters.py` (`--check`), then the bridge's `tools/make_vibe_xt3d.py`.
- Tests: `LIB_FONT/tests/letters_headless.txt`, 26 checks an engine, all pass. Letters compared point by point before and after: only the changes below.
- 136 older test files before and after: the same, except two that failed once under load (t76_bigball_rain, t76_eagle_dive; 6 of 6 passes each when
  repeated, with the old code and the new) and t80, which failed before and passed after. 22 others fail as they did before.
- Speed the same. Python window: Thrmnlra, VectorToss, BankShotBounce ran; "(" comes out there too.

## What looks different
- Game text gets 15 signs it left blank: ( ) [ ] < > = _ % # * ; \ " &. Seen in the texts of BankShotBounce, Genetic Anomaly, Amazing Couple and the E cards.
- `?` and `,` in game text have the menus' shape now (the xRay script had its own two).
- The Sequencer has `&`.

## Waits for the owner
Merge? Push (and LIB_FONT public)? Are the Sigils letters mirrored? May GLfontMaker and the two Python scripts be copied into LIB_FONT?

## Next
s1-18 (ready-made screens). V: is not refreshed.
