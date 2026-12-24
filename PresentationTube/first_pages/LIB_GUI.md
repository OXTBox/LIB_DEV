# LIB_GUI

A window described in a small text file, one widget a line, and a library that builds it with real xTalk controls.

<!-- PICTURE SLOT: notes.gui as text beside the window it builds -->

**You need:** OXT-Beyond or another xTalk IDE, and LIB_THEME beside `LIB_GUI` (it is loaded for the colours).

**Start it:**
1. `start using stack "<path>/LIB_GUI/livecode/lib_gui.livecodescript"`
2. `put Gui.Load("<path>/LIB_GUI/gui/notes.gui") into tLayoutA`
3. `Gui.Build tLayoutA, "Notes"`, then `go stack "Notes"`

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_GUI/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
