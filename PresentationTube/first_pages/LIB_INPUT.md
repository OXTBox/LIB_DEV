# LIB_INPUT

Keyboard, mouse and game controller as named actions, so a game asks "is jump down?" and players can change the keys.

<!-- PICTURE SLOT: the Controls window with a list of actions and their keys -->

**You need:** OXT-Beyond or another xTalk IDE. The Controls windows also need LIB_GUI and LIB_THEME beside it; saving choices needs LIB_DATA.

**Start it:**
1. `start using stack "<path>/LIB_INPUT/livecode/lib_input.livecodescript"`
2. `Input.Load "MyGame", "<path>/MyGame.input.txt"` (the file format is in this README)
3. Each step: `Input.Poll`, then `if Input.Down("jump") then ...`

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_INPUT/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
