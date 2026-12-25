# LIB_EDITOR

Tools for changing a game while it runs, first the Entity Editor (glow, colour and shape of anything on screen), and fifteen small lessons in level editing (0.9, early access).

<!-- PICTURE SLOT: the Entity Editor beside Rock Field, one rock glowing -->

**You need:** Windows, and the five parts that play a game in the same folder as this repo: [LIB_GAMES](https://github.com/OXTBox/LIB_GAMES), [LIB_DEV](https://github.com/OXTBox/LIB_DEV), [LIB_SCREENS](https://github.com/OXTBox/LIB_SCREENS), [LIB_GIF](https://github.com/OXTBox/LIB_GIF) and [raylib-xtalk](https://github.com/OXTBox/raylib-xtalk) (saved as `xt3D_Raylib_Livecode_Bridge`). Also [LIB_CONFIG](https://github.com/OXTBox/LIB_CONFIG), to keep what you change.

**Start it:**

**Players**
1. Set up a game as on the first page of [LIB_GAMES](https://github.com/OXTBox/LIB_GAMES), then in the same folder:
   ```
   git clone https://github.com/OXTBox/LIB_EDITOR
   git clone https://github.com/OXTBox/LIB_CONFIG
   ```
2. Double-click `GameList.exe` in `LIB_SCREENS/games` and pick Rock Field. Windows warns that the program is not signed: choose **More info**, then **Run anyway**.
3. Click **...** at the top right, choose **Entities...**, pick an object and move a slider. The window shows the script line that does the same, ready to copy.

**Developers**
1. Clone or download this repo.
2. Read the lessons in `examples/`, `E01_Blocks` to `E15_Undo`: one method each, explained at the top of the file. Playing them needs our test bench for now.
3. Read `entity_editor/README.md` for the script lines behind every slider.

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_EDITOR/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
