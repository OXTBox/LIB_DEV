# LIB_AUDIO

Sound for xTalk games: a hidden stack of ready-made players, filled one file at a time so the game does not freeze.

<!-- PICTURE SLOT: the AUDIO window with its list of games and sound words -->

**You need:** OXT-Beyond or another xTalk IDE, and your own sound files in `Documents/Data/Sounds/` (no sounds are in this repo). LIB_DATA is used if it is loaded. The sound editor also reads LIB_SFX.

**Start it:**
1. Load the library: `start using stack "<path>/LIB_AUDIO/livecode/lib_audio.livecodescript"`
2. Open the hidden stack, list your games, pick one: `Audio.Open`, `Audio.Refresh tGamesFolder`, `Audio.Select "MyGame"` (game scripts are named `Vibecode3D_Play_<Game>.livecodescript`)
3. Play a sound by its name: `Audio.Play "Explode"` (silent if the sound is missing or not ready)

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_AUDIO/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
