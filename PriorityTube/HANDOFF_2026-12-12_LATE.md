# Handoff for 12 Dec 2026 (written 11 Dec, late night)

## Done on 11 Dec, late night: tube top n-78f67f16, VectorMap step 2
- Plan written, his 4 answers: a neighbourhood = a WORKING SESSION; make all maps now; show a CALENDAR; ROADS first.
- Built on branch `grid-plan` (LIB_VectorMap, LIB_DEV, LIB_SYSTEM). Not merged, not pushed. What: LIB_VectorMap/PLAN.md
  ("Step 2 plan", "Your answers", "Built") and README "Step 2".
- He plays it with LIB_VectorMap/VectorGrid.exe (or Game_Player.exe VectorGrid). It opens on the whole calendar.
- Waits for his look: does the calendar read well, are the roads worth following, the speed in a real window
  (headless 46-55 ms a frame, the day card 8), and whether a session = 3 hours quiet is right (2 h = 69, 4 h = 44).

## First thing each session from now on
`python3 -I LIB_VectorMap/tools/make_vectormap.py --all-sessions` then `python3 -I LIB_VectorMap/tools/make_grid.py`
(freezes yesterday's sessions before their branches are deleted; nothing already placed moves).

## Before any push of LIB_VectorMap
Some frozen maps quote commit subjects containing words the public rules keep out (the old engine's version number,
"shooters"). Grep `maps/` and decide with him: filter the note column, or leave it.

## Next in the tube (rev 72)
2. f1-12 Review Energy Editor errors, 3. f1-13 BitEditor missing glyphs, 4. m1-01 LIB_MENU (still on `menu-contrast`),
5. f1-14 tools by hand, 6. f1-16 picks online (ask what is left).
