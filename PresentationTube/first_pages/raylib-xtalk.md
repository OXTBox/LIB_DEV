# raylib-xtalk

Call the [raylib](https://www.raylib.com) graphics library straight from xTalk, the HyperCard family of languages: windows, 2D, 3D, shaders and sound, with raylib's own function names.

<!-- PICTURE SLOT: the Examples browser beside one 3D example running in its raylib window -->

**You need:** Windows 64-bit; a 64-bit xTalk IDE that loads extensions, such as OXT-Beyond; the [Microsoft Visual C++ Redistributable (x64)](https://aka.ms/vs/17/release/vc_redist.x64.exe), which most PCs already have. No other OXTBox repo.

**Start it:**
1. Download `raylib-xtalk-0.2.1-win64.zip` from [Releases](https://github.com/OXTBox/raylib-xtalk/releases) and unzip it on a local drive. (Had an older version? Uninstall it in the Extension Manager and restart the IDE first.)
2. In the IDE: Tools > Extension Manager > "+" > choose `extension/org.xtalk.raylibxtalk.0.2.1.lce`. Then type `put xt3d_Version()` in the Message Box: it answers `xt3d 0.2.1 / raylib 6.2`.
3. Open `examples_xt/ExamplesBrowser_Launcher.livecode`, pick one of the 227 examples and press **Run in xt3d**. Esc ends it.

**Ask or report:** [Issues](https://github.com/OXTBox/raylib-xtalk/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
