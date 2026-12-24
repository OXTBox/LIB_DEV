# LIB_GAMES

More than 50 small vector games, each one a plain text script you can read, change and play (0.9, early access).

<!-- PICTURE SLOT: four games in a square: Canyon, Rock Field, Squad Buggy, Dot Maze -->

**You need:** Windows, [Git](https://git-scm.com), and three neighbours in the same folder: [LIB_DEV](https://github.com/OXTBox/LIB_DEV) (the game window), [LIB_SCREENS](https://github.com/OXTBox/LIB_SCREENS) (the player program and pause screen) and [raylib-xtalk](https://github.com/OXTBox/raylib-xtalk) (it holds the engine file), saved under the folder name `xt3D_Raylib_Livecode_Bridge`.

**Start it:**

**Players**
1. Make an empty folder, open a command window in it, and get the four parts:
   ```
   git clone https://github.com/OXTBox/LIB_GAMES
   git clone https://github.com/OXTBox/LIB_DEV
   git clone https://github.com/OXTBox/LIB_SCREENS
   git clone https://github.com/OXTBox/raylib-xtalk xt3D_Raylib_Livecode_Bridge
   ```
2. In `LIB_SCREENS/games`, copy `GameList.exe` and name the copy `Canyon.exe`. Leave it in that folder.
3. Double-click `Canyon.exe`. Windows warns that the program is not signed: choose **More info**, then **Run anyway**. Escape pauses. Other games work the same way: name a copy after the part of its file name that follows `Vibecode3D_Play_`. A few need more parts beside these four: Vector Toss and Photon Ball [LIB_MOCAP](https://github.com/OXTBox/LIB_MOCAP); Dead Days LIB_MOCAP and [LIB_EDITOR](https://github.com/OXTBox/LIB_EDITOR); Amazing Couple LIB_MOCAP and [LIB_BIT](https://github.com/OXTBox/LIB_BIT); Dot Maze Lean LIB_BIT; Corridor Lab [LIB_RAYCAST](https://github.com/OXTBox/LIB_RAYCAST); Face [LIB_MCP](https://github.com/OXTBox/LIB_MCP) and [LIB_MAP](https://github.com/OXTBox/LIB_MAP); Meadow Marsh [LIB_EMITTERS](https://github.com/OXTBox/LIB_EMITTERS); Cone Probe 3D [LIB_POWERBAR](https://github.com/OXTBox/LIB_POWERBAR).

**Developers**
1. Get the four parts as above.
2. In an xTalk IDE such as OXT-Beyond, type in the Message Box, with your own folder:
   ```
   start using stack "C:/you/games/LIB_DEV/livecode/game_launch.livecodescript"
   put GL.Open("C:/you/games", "Canyon", false)
   ```
3. Change `Vibecode3D_Games/Vibecode3D_Play_Canyon.livecodescript` in any text editor, close the game and open it again.

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_GAMES/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
