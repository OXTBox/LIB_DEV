# LIB_LOADING_SCREEN

The screen between game levels: the old picture dims, green text types out while the next level is built, then the new level draws itself in.

<!-- PICTURE SLOT: the black veil with green command-line text, then the level growing out from the player -->

**You need:** OXT-Beyond or another xTalk IDE. The full effect needs a host that knows it: the game player (LIB_DEV) or the xt3d bench (raylib-xtalk), with the Vibecode3D scripts they use.

**Start it:**
1. Keep `LIB_LOADING_SCREEN` beside your game's folders; the game player and bench find it by themselves.
2. Or load it: `start using stack "<path>/LIB_LOADING_SCREEN/livecode/lib_loading.livecodescript"`
3. Where your game changes level, write `Loading.Go sLevel + 1` (it calls your `<Prefix>.StartLevel`).

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_LOADING_SCREEN/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
