# LIB_SCREENS

The Menu Screen Maker, a tool for making game menus by typing a list and picking the look, and the library that shows those menus, pause and options screens in a game (0.9, early access).

<!-- PICTURE SLOT: the Menu Screen Maker with a glowing title menu over a running game -->

**You need:** an xTalk IDE such as OXT-Beyond. Nothing else to make menus. To see a menu over one of our games: [LIB_GAMES](https://github.com/OXTBox/LIB_GAMES) and [raylib-xtalk](https://github.com/OXTBox/raylib-xtalk) (saved as `xt3D_Raylib_Livecode_Bridge`) in the same folder.

**Start it:**

**Game makers**
1. Clone or download this repo.
2. In the IDE, open `menu_maker/Menu_Screen_Maker_Launcher.livecode`. It opens the Maker and closes itself.
3. Type your menu, one line an item, and pick font, colour and glow. Walk it with the arrow keys. **File > Start from** has ready-made screens; **File > Save** keeps yours as a text file.

**Developers**
1. Clone or download this repo.
2. Show a saved menu on a card of your own stack, with your own folder:
   ```
   start using stack "C:/you/LIB_SCREENS/default/lib_screens.livecodescript"
   put Screens.LoadMenu("C:/you/LIB_SCREENS/Data/Default/MyGame/Screens/Example.txt") into tMenu
   Screens.BuildMenu tMenu, the long id of this card
   ```
3. `Screens.ClearMenu the long id of this card` takes it away; `Screens.MenuHost` tells your script what was picked (below).

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_SCREENS/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
