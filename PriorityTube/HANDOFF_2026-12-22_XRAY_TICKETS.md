# HANDOFF 22 Dec 2026, afternoon (Opus): tg-04 MERGED + PUSHED. START HERE

The one before: HANDOFF_2026-12-22_MERGED.md.
Branch **xray-tickets** in: xt3D_Raylib_Livecode_Bridge, xtalk_py, LIB_SYSTEM, LIB_DEV. MERGED and PUSHED the same afternoon on his word
("merge and push then carry on to tg-05"); he had rebuilt (16:39) and packaged (16:46); his DLL passes tests/lcrun/run.sh.

## What was done
- 0038: the default font has one handle (shim `xt_live_Font`), also after the window is closed and opened again.
- 0041: WaitTime with no window returns at once.
- 0042: the real cause was a missing picture (height 0), not a zero-length segment. All 227 examples were then run without raylib's
  pictures: four more stopped, one crashed. All fixed (examples only).
- 0084 (new): text drawn into a picture crashed the IDE (font missing, empty text, size 0). Guarded in the bridge and in Python.
- docs/STATUS.md written new: each line says how it is known (owner / window / dll / python).
- `xt3d.lcb` did not change. Exports stay 718.
- New test: `tests/lcrun/run.sh DLL [WORK]` (bridge repo; seconds, no IDE). Fails with the 2 Dec DLL, passes with the test build.
- The test DLL was built in C:\xt3d\msvc_test_tg04 (and tested in C:\xt3d\tg04test); his C:\xt3d\extension was not touched.

## His steps
1. Quit LiveCode, OXT-Beyond and the bench.
2. Double-click build.bat in the bridge folder: `\\wsl$\Ubuntu\home\igame3d\projects\xt3D_Raylib_Livecode_Bridge\build.bat`
   (it should say: exports 718).
3. Examples browser: textures / textures_image_text (words on the parrots; hold Space = the font's letters) and
   text / text_words_alignment. They should look as before.
Then his word: merge (and push).

## Tests
Whole run (275 parts, 10 at a time, 5 min): 272 ok. Not ok: t48 (0074) and t104 (0075) as before; t76 Eagle Dive's speed check, 25.1 ms
under that load, 14.5 ms alone three times (new ticket 0085, now on the KNOWN list). TESTS_LAST_RUN.md is from before that line was
added, so it says "Not ok without a ticket: 1": that is t76.
Examples: 227 of 227 check_examples_xt; 227 of 227 in the Python engine with raylib's pictures and 227 of 227 without.

Second whole run before the merge (8 at a time): 273 of 275, 0 without a ticket.

## Next
tg-05: branch raylib-xtalk-0.2 in the bridge.
For tg-05: README.md of the bridge still says 132 examples, 493 functions and "rlgl not included": now 227, 564 + 154 helpers, rlgl partly in.
Not asked yet: report 0084 to raylib?
Open: 0082 (test plays write his real Documents), 0083 (t24 under load).
