# HANDOFF 20 Dec 2026, fo-02 + fo-03 (Opus): the JSON export and the one letter table. START HERE

Both MERGED and PUSHED 20 Dec on the owner's word, with a post (https://github.com/orgs/OXTBox/discussions/33). LIB_FONT is public: github.com/OXTBox/LIB_FONT. After the merge the letter tests, t94 and the export test pass again.

| Bubble | Branch | Repos |
|---|---|---|
| fo-02 | `font-json` | LIB_BIT |
| fo-03 | `letter-table` | LIB_FONT, LIB_SCREENS, LIB_ig3d, LIB_GAMES, xt3D_Raylib_Livecode_Bridge, LIB_PUBLIC, Vibecode3D |

Without LIB_FONT beside them the programs draw
with their built-in letters.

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

## BitFontMaker2 scripts (the owner, 20 Dec: "can move to LIB_FONT")
`LIB_FONT/bitfontmaker2`: `bitmaps_to_json.py`, `bitfontmaker2_reader.py`, moved from LIB_LLMIN/LIB_DEE (the originals are in LIB_FONT's history). The mirrored
bit order is mended, they take a folder or file as an argument. README there: using a font's JSON without installing a `.ttf`.
Test: `LIB_FONT/tests/bitfontmaker2_test.py`, 9 checks pass; it needs Pillow, which no Python of ours has (installed in a temporary folder for the test).

## What looks different
- Game text gets 15 signs it left blank: ( ) [ ] < > = _ % # * ; \ " &. Seen in the texts of BankShotBounce, Genetic Anomaly, Amazing Couple and the E cards.
- `?` and `,` in game text have the menus' shape now (the xRay script had its own two).
- The Sequencer has `&`.

## Waits for the owner
Is the 24 Seniors font the right way round (explained to them 20 Dec)?
GLfontMaker: obsolete, not copied; its see-through PNG method is written in LIB_FONT/CATALOG.md, section 4.

## Next
s1-18 (ready-made screens). V: is not refreshed.
