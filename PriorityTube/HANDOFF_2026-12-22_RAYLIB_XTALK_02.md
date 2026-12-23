# HANDOFF 22 Dec 2026, evening (Opus): tg-04 merged + pushed; tg-05 raylib-xtalk 0.2.0 PUBLISHED. START HERE

- **tg-04**: MERGED + PUSHED (raylib-xtalk, xtalk_py, LIB_SYSTEM, LIB_DEV, LIB_PUBLIC), post = discussion 46. Whole test run 273 of 275, 0 without a ticket.
- **tg-05**: branch **raylib-xtalk-0.2** in the bridge, xtalk_py and LIB_DEV. MERGED, PUSHED, PUBLISHED on his word
  ("extension works in livecode and OXT-Beyond"): https://github.com/OXTBox/raylib-xtalk/releases/tag/v0.2.0
  The zip: bridge `dist/raylib-xtalk-0.2.0-win64.zip`, a copy on V:\Users\Public\Desktop. How it is made and what was checked: bridge docs/RELEASE_PREP.md.
  His Package step is no longer needed: `tools/make_lce.py` does the same.
- The zip is the extension + the 227 examples. The bubble's "menus, title card, Hiding" belong to our games bench, which the zip never held.
- His first product, the Game Player kit (tg-18), is not built yet, so it is not in this zip.

## His try (about 10 minutes, on V:)
1. Unzip `raylib-xtalk-0.2.0-win64.zip` (on V:'s Public Desktop).
2. IDE: Tools > Extension Manager: uninstall raylib-xtalk 0.1.0 if it is listed. Start the IDE again.
3. Extension Manager > "+" > `extension\org.xtalk.raylibxtalk.0.2.0.lce`. Message Box: `put xt3d_Version()` -> `xt3d 0.2.0 / raylib 6.2`.
4. Open `examples_xt\ExamplesBrowser_Launcher.livecode`, run a few (one with no pictures: textures_image_text).

## After his word
run_all_tests, merge, tube tg-05 done, push + post, tag v0.2.0, publish the release with docs/RELEASE_NOTES_0.2.0.md. Then tg-06 (Python games).
0084 reported to raylib by the owner, 22 Dec: raysan5/raylib issues 6505 and 6506.
