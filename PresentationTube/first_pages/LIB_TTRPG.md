# LIB_TTRPG

A small tabletop role-playing game where AI models on your own PC are the game master and the characters, and you type what you do.

<!-- PICTURE SLOT: the TTRPG Studio window with a scene, the story log and the character list -->

**You need:** [LM Studio](https://lmstudio.ai) with a small model (the default is `gemma-2-2b-it-abliterated`), and either Python 3 (terminal version) or an xTalk IDE such as OXT-Beyond (window version).

**Start it:**
1. Download the model in LM Studio.
2. In the LIB_TTRPG folder: `python3 ref/ttrpg_ref.py play "a flooded crypt under a chapel"`, or open `TTRPG_Studio.livecode`, press Load, then New Scene.
3. Type what your character does. When you finish: `python3 ref/ttrpg_ref.py unload` (the window unloads when closed).

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_TTRPG/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
