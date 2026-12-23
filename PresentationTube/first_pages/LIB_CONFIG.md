# LIB_CONFIG

A tiny library that remembers a user's settings between runs, in plain text files.

<!-- PICTURE SLOT: a settings text file open beside an options screen -->

**You need:** OXT-Beyond or another xTalk IDE. Nothing else.

**Start it:**
1. `start using stack "<path>/LIB_CONFIG/livecode/lib_config.livecodescript"`
2. Save a setting: `Config.Set "screens", "scale", 1.15`
3. Read it later (with a default): `put Config.Get("screens", "scale", 1) into tScale`

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_CONFIG/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
