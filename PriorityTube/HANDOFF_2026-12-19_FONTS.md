# HANDOFF 19 Dec 2026, fo-01 (Opus): LIB_FONT, the catalogue of our ways of making fonts. START HERE

New LIB on this computer only: `LIB_FONT` (main, committed, NOT pushed, not on GitHub: a new public repository needs the owner's word).
The thing to read is `LIB_FONT/CATALOG.md`. Nothing was moved, built or converted.

## Tested 19 Dec, both headless engines
- LIB_FONT/tests/font_chain.txt (new): one letter from font file to numbers to squares to outline and back, 6 checks an engine, all pass.
- LIB_SCREENS t94 (vector letters): passes.
- t33 (Aquarius models): stops at Camera.Reset as before (ISSUES 0065). On a copy with the ticket's one-line fix it passes. The test itself is unchanged.
- cellmap.py fonts, on a copy: the three kept fonts come out the same, byte for byte.
- EnochianGovernor.ttf against its JSON: 86 of 86 glyphs equal, with the low bit as the left column.

## Found
- Nothing of ours writes a .ttf (the BitFontMaker2 web page does), and the BitEditor saves .font.txt only.
  The JSON that page wants: the export code is in the owner's BitFontMaker stack (their word, 19 Dec), not yet in the BitEditor.
- The two Python scripts in LIB_LLMIN/LIB_DEE count a row's bits from the other end: bitmaps_to_json.py makes mirrored letters (read, not run). Not mended. If it made
  the Sigils font, as its page says, that font is a mirror image: the owner can tell by looking.
- The stroke table of the line letters is kept in four places; the same except ? and , in the xRay bench.

## Read only, not run
GLfontMaker, the BitFontMaker stack, the two Python scripts, the xRay font examples.

## The owner, after reading the report
Creating fonts is not a priority: organize, put concepts in place (LIB_FONT/CONCEPTS.md). Later through FontForge or a Python library.

## Waits for the owner
- Text drawing in `Data/Scripts/GUI/Text` (the place they named), one table for all programs: yes or no? Nothing built.
- Are the Sigils letters mirrored, against the pictures they were drawn from?
- May GLfontMaker and the two Python scripts be copied into LIB_FONT? (Not in git now. The BitFontMaker stack is: xtalk_py/corpus/originals.)
- "More to come" in the inbox note: LIB_LLMIN/LIB_FONT is empty and ready.

## Next
The top of the Priority Tube: s1-18 (ready-made screens), unless the owner moves it. Still open from the last handoff (HANDOFF_2026-12-19_NINE.md, "Not done"): the V: copy, vibeinstall catalog, whole-family shapes.
