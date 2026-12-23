# LIB_POWERBAR

A script library for a row of power buttons, as in role-playing games: pages of slots on the same keys, with cooldowns and costs.

<!-- PICTURE SLOT: the two power bars of the SPELL SPLAT duel, one slot cooling down -->

**You need:** an xTalk IDE such as OXT-Beyond. Nothing else. To see it in a game, get [LIB_EMITTERS](https://github.com/OXTBox/LIB_EMITTERS), whose duel uses it.

**Start it:**
1. Clone or download this repo.
2. Make a new stack, put this in a button's script, with your own folder, and click the button:
   ```
   on mouseUp
      start using stack "C:/you/LIB_POWERBAR/livecode/lib_powerbar.livecodescript"
      PowerBar.New "demo", 1, 3                       -- name, pages, slots
      PowerBar.Set "demo", 1, 1, "fire ball"          -- page 1, slot 1
      PowerBar.SetInfo "demo", "fire ball", "F", 10, 2  -- letter, cost, cooldown in seconds
      PowerBar.Draw "demo", 20, 20, 48                -- on this card
      put PowerBar.Fire("demo", 100)                  -- 100 = the energy you have
   end mouseUp
   ```
3. The bar appears and the Message Box says `fire ball`. In a game, call `PowerBar.Step` with the time passed and `PowerBar.Refresh` every few frames; `bars/` has two ready-made bars for `PowerBar.Load`.

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_POWERBAR/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
