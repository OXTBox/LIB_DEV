# What a public release must not forget

The Presentation Tube's first bubbles (tg-15). Gathered 22 Dec 2026 from what we already know: LIB_PUBLIC/install/LAYOUT.md and
ESCAPES_RESULTS.md, LIB_EDITOR/iGame3D_XT/RELEASE_CHECKLIST.md, the bridge's docs/RELEASE_PREP.md, LIB_COMFY/PLAN_STANDALONE.md,
and the owner's standing rules. Each line: the detail, where it comes from. Kept between releases: the next one starts here.

## Words and names
- Public text says **xTalk** (the HyperCard family), never the LiveCode version name. (owner's rule)
- Product names: iGame3D XT, xRay (xt3d), Box2DXT, xRayBox; itch.io handle xAction; GitHub organisation OXTBox. raylib-xtalk is the
  bridge's public name; its handlers keep the xt3d_ names.
- No genre words for the games in public text. Testers are never named in public folders.
- 32 of the 59 OXTBox repos have no GitHub description: each needs one line.

## Licences and credits
- xTalk work: GPL-3.0 (the engine's licence makes it so); Python and non-LiveCode work: MIT. Each repo has its LICENSE.
- A way to get the source for every build (the repos are public: say where on every download page).
- Credits: the 2008 iGame3D team, Animazoo and Carnegie Mellon (motion clips), Scott Rossi (shaped windows), Scott McDonald
  (raycaster, in memory), raylib (zlib licence), the engine's makers. Draft: RELEASE_CHECKLIST.md section 6.
- Held until the owner says: the 2008 Help texts, the Aquarius character set, iGame3D XT itself (HOLD in vibeinstall.py).

## What never ships
- The owner's private things: the V: drive's documents, LIB_USERS/BILL, CASE, the inbox (LIB_LLMIN keeps only its READMEs in git),
  anything from the D: drive, TRON texts, his photos (an image's saved fileName can point into his Pictures).
- GIF logs and screenshots: only his hand-picks.
- Files a game reads only through the WSL fallback on this PC (`//wsl$/.../projects`): a stranger has no such folder.

## Installing (LAYOUT.md, ESCAPES_RESULTS.md)
- Program: `Program Files (x86)\Vibecode3D\vibeapps\common\<Game>\`, shared libraries in Vibecode3D Common, appmanifests.
- What the program keeps itself: `Documents\My Games\Vibecode3D\...` (settings, logs, a game's state, lag tests). What can go to
  another computer: `Documents\Vibecode3D\Data\Games\<Game>\` (drawing scripts, games saved as another).
- "(x86)" in a path breaks batch `if ( )` blocks; the Play .cmd files run `chcp 65001` for accented paths.
- Started inside a zip or copied out of its folder: the program should say "Extract all first" (not built yet).
- The uninstaller keeps any folder holding a file it did not install.
- Long paths: this PC has LongPathsEnabled=1, a stranger's usually has 0.

## The first run on someone else's PC
- The program is not signed: "Windows protected your PC" on every download. Decided: accept it for the beta, say so on the page.
- A clean PC check: no projects folder, no WSL, no OXT-Beyond (RELEASE_CHECKLIST E6; tube p1-02, ISSUES 0018).
- The persona simulation (escape_sim.py): Dana unzips and plays, Taylor runs it inside the zip, Sam unzips deep / onto a USB stick.
- Where notes go: the in-game notes (F2) write `Data/Games/<Game>/LIB_LLM/tell_<when>.txt`; a tester pack gathers them
  (LIB_TEST play_report.py + LIB_BAT tester_pack.bat). Developers: GitHub issues. Later idea (owner): feedback through our
  apps goes to an LLM more than to the project.

## Per product
- **raylib-xtalk:** the shipped .lce comes from the owner's Extension Builder > Package (the repo's .lce files are stale); id
  org.xtalk.raylibxtalk; make_release.py -> dist zip; default branch master; BINDINGS.md PR raysan5/raylib#6456.
- **Vibecode3D Library:** Library.exe is built in OXT-Beyond (revSaveAsStandalone); libraryfolders.txt relative to the exe.
- **Comfy Games:** needs ComfyUI and Python; one installer is a bubble of its own (n-cf46e52a). Ships in this first beta and on V: (owner 22 Dec).
- **Game Player kit:** Renameable_Game_Player_Launcher + its scripts ship inside the Library and raylib-xtalk installs, documented.
- **Always** ship the scripts and stacks with every product (owner 22 Dec).
- **xtalk_py:** Python 3 + requirements.txt (raylib, imgui-bundle); on Windows the Tk shell needs Windows Python.
- **iGame3D XT:** held; its own checklist (RELEASE_CHECKLIST.md) waits on nine answers from the owner.

## The release itself
- Merge on his word, push on his word, and every push gets a post (LIB_BAT/forum_post.py, OXTBox discussions).
- Finished bubbles come off the tube before every push.
- Version numbers (decided 22 Dec): 0.9 "early access" for everything, raylib-xtalk 0.2 (0.1.0 is out).
- Pictures: taken in the screenshot sessions (PLAN.md, "The screen"), picked by him.
