# LIB_DEV

The Game Player kit, the window and small program that play one of our games each, plus the boards we plan our own work with (0.9, early access).

<!-- PICTURE SLOT: one game in the Game Player with its pause screen up; beside it GameList.exe renamed as three games -->

**You need:** Windows to play, and three neighbours in the same folder: [LIB_GAMES](https://github.com/OXTBox/LIB_GAMES), [LIB_SCREENS](https://github.com/OXTBox/LIB_SCREENS) and [raylib-xtalk](https://github.com/OXTBox/raylib-xtalk) (it holds the engine file), saved under the folder name `xt3D_Raylib_Livecode_Bridge`. Developers also need an xTalk IDE such as OXT-Beyond.

**Start it:**

**Players**
1. Make an empty folder, open a command window in it, and get the four parts (needs [Git](https://git-scm.com)):
   ```
   git clone https://github.com/OXTBox/LIB_GAMES
   git clone https://github.com/OXTBox/LIB_DEV
   git clone https://github.com/OXTBox/LIB_SCREENS
   git clone https://github.com/OXTBox/raylib-xtalk xt3D_Raylib_Livecode_Bridge
   ```
2. In `LIB_SCREENS/games`, copy `GameList.exe` (it is this kit's launcher, already built) and name the copy after a game, such as `Canyon.exe`. It works anywhere inside your folder.
3. Double-click it. Windows warns that the program is not signed: choose **More info**, then **Run anyway**. The **...** at the top right has Pause, Reset, Levels and Quit.

**Developers**
1. Get the four parts as above. The kit is three scripts in `livecode/`: `launcher_game_player` finds the folder and the game's name, `game_launch` opens the game, `game_player` is its window.
2. In the IDE's Message Box, with your own folder:
   ```
   start using stack "C:/you/games/LIB_DEV/livecode/game_launch.livecodescript"
   put GL.Open("C:/you/games", "Canyon", false)
   ```
   It answers nothing when the game opened, or says what is missing.
3. To build the program yourself, open `livecode/Renameable_Game_Player_Launcher.livecode` and use File > Save as Standalone Application. It loads everything from disk at each start, so changing a script needs no new build.

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_DEV/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
