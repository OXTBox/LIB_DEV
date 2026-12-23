# HANDOFF 22 Dec 2026, late (Opus): tg-07, the open Python tickets: MERGED + PUSHED. START HERE

The owner looked at the pictures and said merge (22 Dec): on main in xtalk_py, LIB_SYSTEM, LIB_DEV. tg-06 and tg-07 pushed
22 Dec on his word, one post for both: LIB_PUBLIC/posts/2026-12-22_python_games_and_tickets.md.

- **0028** a click in a list sends selectionChanged; **0035** the cursor names and infinity; **0037** script locals declared below a handler;
  **0058** a see-through graphic lets the click through, a disabled control too: all measured in LiveCode 9.6.3, most in OXT-Beyond too.
- **0051** Library, Comfy Games, BitEditor have their dark fields again. The fields had their own colour; the window missed one of its names.
  Also changed by it: the sound window (dark fields again), the boards and HOWTO (dark scrollbar strip), plain buttons in light stacks (a little darker grey, as measured).
- **0046** Project Map: a still board 53 -> 34 ms a frame, panning 122 -> 75 ms, pictures the same but for the scrollbar strip.
- **0045** GIFs play (since 20 Dec, now tested); hidden runs draw a steady 60 FPS. **0050** a plain note in the README.
- New: **0086** four small gaps (a polygon's rect, the `group` command, the star sign in Comfy Games, game drawing runs its slower version).
- Checked: 67 games as before (65 clean, Simple_Test2 and demo with their known button; errors, frames, share of the picture lit); 227 examples ok; run_all_tests: see LIB_SYSTEM/TESTS_LAST_RUN.md.

## His look
LIB_LLMOUT/tg-07_pictures, _before and _after: Library, ComfyGames, BitEditor, AUDIO (the big changes); ProjectMap, PriorityTube,
OnGitOrNot, HOWTO, Status_Browser (small ones).

## Good to know
- `lcmcp harvest` of LIB_DEV/Status_Browser/Status_Browser.livecode hangs, and then no Windows program starts from WSL: stop the waiting
  `cmd.exe /c start ... xt3d_MCP_1.exe` line, then Client.kill_slot(1). Use the harvest in LIB_LLMOUT/Read/LIB_XTJSON.
- The 9.6.3 standalone CAN click: `go stack` a small stack off the screen, then `click at` (docs/LIVECODE_FACTS.md, end).
- A new .livecode app made for OXT-Beyond: add its stack name to xtalk_py/data/oxt_stacks.txt.

Next: tg-08 (the 227 examples: they run clean hidden; his sessions of about 20, with a "what you should see" list).
