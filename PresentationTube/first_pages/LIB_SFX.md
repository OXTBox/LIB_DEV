# LIB_SFX

Game sound effects made from numbers inside xTalk (coin, laser, explosion, jump and more), plus a kit of ready sounds and songs.

<!-- PICTURE SLOT: the sound demo window: preset buttons, the drawn wave and the numbers -->

**You need:** Windows. To make sounds: an xTalk IDE that loads extensions, and Visual Studio with "Desktop development with C++" to build the DLL once. The ready `.wav` files in `kit/` need nothing.

**Start it:**
1. Close the IDE and run `build.bat` once. It installs into `C:\xtsfx\extension`. If your IDE is not in the default place, first set `XTSFX_LIVECODE` to its folder (the one holding `Toolchain`).
2. Open `demos/sfx_demo.livecodescript` from this folder and click a preset.
3. In your own stack: `start using stack "<path>/LIB_SFX/livecode/lib_sfx.livecodescript"`, then `Sfx.Start`, `Sfx.Make "pickup", "coin", 7`, `Sfx.Play "pickup"`

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_SFX/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
