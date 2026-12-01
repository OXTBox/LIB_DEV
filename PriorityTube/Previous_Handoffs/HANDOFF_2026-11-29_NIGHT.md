# Handoff, 29 Nov 2026 night (Opus): START HERE next session

Read first, as always: LIB_SYSTEM/LIB_ALPHA.md, LIB_SYSTEM/STATUS.md (top entry), LIB_LLMIN/LIB_GAMES/GAME_NOTES.txt,
LIB_DEV/ProjectMap MAP_NOTES, LIB_LLMOUT/FOR_REVIEW.txt feedback. Then work from the top of the Tube
(LIB_LLMIN/LIB_DEV/PRIORITY_ORDER.txt, now rev 9 · 6d278d51; items.txt rev 8 · 067dd115:
`python3 -I LIB_DEV/PriorityTube/tools/tube_stamp.py` says if it moved since).

## What happened today (29 Nov), all on main and PUSHED unless said
- VectorMap step 1 (the 29 Nov session as a neon city) built, liked, merged.
  **LIB_VectorMap is now PUBLIC**: github.com/OXTBox/LIB_VectorMap (LICENSE GPL-3.0 + Python MIT, picture
  screens/VectorMap_11292026.png). Added to both get_everything lists (LIB_ARRAY .sh, LIB_BAT .bat).
- Two community posts on LIB_PUBLIC main: posts/2026-11-29_since_the_last_post.md (24-29 Nov) and
  posts/2026-11-29_vectormap.md (with the owner's picture; LIB_PUBLIC ignores *.png, so `git add -f`).
- Tube stamp (t1-01): every Tube write starts "# tube rev N | hash | when | who".
- Copy-and-rename launcher (t1-02 step 1): a Game Player copy named after a game plays it
  (Launcher.NameFromProgram in LIB_DEV/livecode/launcher_game_player.livecodescript; t_launcher_name 7/7 both engines).
  The owner rebuilt; **VectorMap.exe (LIB_VectorMap) and CityEditor.exe (LIB_CITY) are committed + pushed** there.
  Both were seen playing in LIB_LLMIN/LIB_DEV/launcher_log.txt (from LIB_DEV/Game_Player, before the move; not yet
  started from their new folders).
- play_vectormap.bat deleted (his word).

## Waiting for his word
- **LIB_DEV branch `launcher-by-name`** (pushed, NOT merged): the launcher script + his rebuilt
  Game_Player_Launcher.livecode. Merge only when he says.
- **Game_Player.exe in LIB_DEV/Game_Player is still the 14 Nov build** (no name reading). His rebuild when he likes.
- Tube/board edits of tonight are committed on LIB_DEV main, NOT pushed (push on his word).

## His files, left alone
- LIB_DEV/livecode/VectorMap_Launcher.livecode (untracked, his, 29 Nov 19:09). Ask what it is before touching.
- LIB_DEV/PriorityTube/PriorityTube.oxtstack (modified by his running Tube).

## Next, top of the Tube
1. **t1-02 step 2: Script_Launcher** for stacks that are not games: his pattern
   xt3D_Raylib_Livecode_Bridge/examples_xt/ExamplesBrowser_Launcher.livecode + `$1` + the name-from-program rule.
   Built WITH him in OXT-Beyond, then a test exe (sized 90 min). Memory: launcher-stack-pattern.
2. x1-16 (raylib examples, his rank), x1-07, ... as the order says.
- **VectorMap step 2** (n-78f67f16, 60 min, plan only): "all our sessions as one great game grid of adventurous
  passages". The running Tube put it at the BOTTOM (rank 17); the old step-2 bubble (procedural style per library)
  is gone with the board change. Ask him where it goes. Plan questions: which sessions (days? conversations?),
  what a passage is, how passages join, what stays from step 1 (table, colours, Lean outlines).

## Offers still open (small)
- Smooth camera glide between VectorMap views (~20 min); a console-settable HUD text height.
- 7 fps seen once in the ISO view with a pick (labels drawn every frame?): look if it repeats.

## Rules to keep
Merge only on his word, push only when he says push. No git lingo with him. Public text: xTalk / OXT-Beyond,
never LiveCode 9.6.3, no tester names, nothing personal. Launch his Game Player detached:
`cd /mnt/c && (setsid cmd.exe /c start "" "\\\\wsl$\\Ubuntu\\...\\X.exe" </dev/null >/dev/null 2>&1 &)`.
