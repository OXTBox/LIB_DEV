# LIB_USERS

A small xTalk library that words window titles by who is at the controls, plus made-up player profiles for testing installs.

<!-- PICTURE SLOT: two title bars: "FOR OWNER | ..." and "Opus | ..." -->

**You need:** an xTalk IDE such as OXT-Beyond. Nothing else.

**Start it:**
1. Load it: `start using stack "<path>/LIB_USERS/livecode/lib_users.livecodescript"`
2. `Users.Take "OPUS"` (an AI takes the controls), then `put Users.Title("Theme_Studio")` gives `Opus | Theme_Studio`
3. `Users.HandTo`, then `Users.TitleStack "MyStack", "press Save"` sets that window's title.

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_USERS/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
