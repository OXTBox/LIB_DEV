# LIB_BIT

Black-and-white pixel grids kept as plain text, for sprites, fonts and maps, with an editor that turns drawings into 3D levels.

<!-- PICTURE SLOT: the BitEditor with a glyph on the drawing board, the map grid and the 3D preview -->

**You need:** OXT-Beyond or another xTalk IDE. Nothing else for the library; keep the folder name `LIB_BIT`. Rebuilding the editor also needs LIB_THEME beside it.

**Start it:**
1. Load the library: `start using stack "<path>/LIB_BIT/livecode/lib_bit.livecodescript"`
2. Make a grid: `put Bit.Maze(8, 8, 1) into tGrid`
3. Show it on an image: `set the text of image "sprite" to Bit.ToPBM(tGrid)` (or open `editor/BitEditor.livecode` to draw by hand)

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_BIT/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
