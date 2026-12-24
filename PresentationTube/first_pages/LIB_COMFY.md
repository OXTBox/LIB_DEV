# LIB_COMFY

Comfy Games: small vector games put together from parts, 35 ready to play, and a button that builds a new one in about a second (0.9, early access).

<!-- PICTURE SLOT: the Comfy Games window with genres, games and stars, one Worm game running -->

**You need:** Windows, an xTalk IDE such as OXT-Beyond, and three neighbours in the same folder: [LIB_DEV](https://github.com/OXTBox/LIB_DEV), [LIB_GAMES](https://github.com/OXTBox/LIB_GAMES) and [raylib-xtalk](https://github.com/OXTBox/raylib-xtalk) (it holds the engine file), saved as `xt3D_Raylib_Livecode_Bridge`. Python 3 for the "Make a new one" button. ComfyUI only if you want to build games as node graphs.

**Start it:**

**Players**
1. Make an empty folder, open a command window in it, and get the four parts (needs [Git](https://git-scm.com)):
   ```
   git clone https://github.com/OXTBox/LIB_COMFY
   git clone https://github.com/OXTBox/LIB_DEV
   git clone https://github.com/OXTBox/LIB_GAMES
   git clone https://github.com/OXTBox/raylib-xtalk xt3D_Raylib_Livecode_Bridge
   ```
2. In the IDE, open `LIB_COMFY/Player/ComfyGames.livecode`.
3. Pick a genre, pick a game, press **PLAY**. **Make a new one** builds another of that genre.

**Developers**
1. Get the four parts as above.
2. Build a game without ComfyUI: in `LIB_COMFY`, `py -3 tools/make_game.py Worm --seed 7`. It prints the new file; `--list` names the genres.
3. For ComfyUI, copy `ComfyUI-Vibecode3D` into its `custom_nodes`, put a file `config.json` in the copy with `{"projects": "C:/you/games"}` (your folder from step 1), restart ComfyUI, and drag in `workflows/brick_variants.json`.

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_COMFY/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
