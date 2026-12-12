# Handoff for 12 Dec 2026 (written 11 Dec, late night)

## Done: tube top n-78f67f16, VectorMap step 2 (merged + pushed 11 Dec night on his word)
- Every working session as a small city on one calendar: `LIB_VectorMap/VectorGrid.exe` (or `Game_Player.exe VectorGrid`).
  Plan, his answers and what was built: LIB_VectorMap/PLAN.md ("Step 2 plan" to "Your look (12 Dec)"); README "Step 2".
- His look: roads dropped (no information, killed the frame rate); neighbourhoods closer; a building is at least 3 letters
  of its repo's label wide with the whole label as the gap after it; no streets drawn. "That's fine for now."
- A working session = no commit in any repo for 3 hours (53 so far). Old branch names come back from merge commits.
- Public maps: commit notes are filtered (`PUBLIC_WORDS` in make_vectormap.py) for the old engine's version, the genre
  word and private folder names.

## First thing every session from now on
    python3 -I LIB_VectorMap/tools/make_vectormap.py --all-sessions
    python3 -I LIB_VectorMap/tools/make_grid.py
Freezes the sessions that ended (before their branches are deleted) and adds them to the calendar; nothing placed moves.
**Delete a merged branch only after the session it was made in is frozen**: a deleted branch's commits count as
"main" (a fast-forward merge leaves no merge commit to name it). Right now LIB_VectorMap, LIB_DEV and LIB_SYSTEM keep
a LOCAL branch `grid-plan` (recreated from its fork, not on GitHub) for that reason: after the freeze has written
`maps/sessions/2026-12-11_2009.vmap`, delete it (`git branch -d grid-plan` in each).
Never use `--force` with `--all-sessions` while a session is running: it freezes the running one half done (if it
happens, delete that file and run `--sessions`). Commit the new maps on a branch with the rest of the day's work.

## VectorMap: open, waits for his word (not in the tube yet; ask before starting)
- The frame rate in a real window is not measured. Headless while turning: 35-37 ms a frame on the busiest session,
  26-27 over the whole calendar (the day card: 8). If it is slow for him: leave the other sessions' sticks out of the
  whole-calendar view (about 10 ms), or draw the day cells as one outline a week.
- The day card (VectorMap.exe, one day) still uses the old tight layout; the new spacing could go there too.
- 3 hours of quiet as a session's end was my choice (2 h = 69 sessions, 4 h = 44).
- A picture for the README / public page: only one he picks.

## Next in the tube (rev 72)
2. f1-12 Review Energy Editor errors (45 min), 3. f1-13 BitEditor missing glyphs, 4. m1-01 LIB_MENU (the folder is still
checked out on `menu-contrast`, waiting for his look), 5. f1-14 tools by hand, 6. f1-16 picks online (ask what is left).

House rules: a branch per piece of work; merge only on his word; push only on "push", and every push gets a post
(`LIB_BAT/forum_post.py`). New files on his review list (`LIB_DEV/tools/for_review.py add` with a full path). Plain words.
