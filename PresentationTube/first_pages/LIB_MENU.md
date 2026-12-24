# LIB_MENU

An xTalk library that gives every window the same kind of menus, including menus built from plain text files you can edit.

<!-- PICTURE SLOT: a popup menu open under a title, showing "Open in", "Leave comment..." and "Explore here..." -->

**You need:** an xTalk IDE such as OXT-Beyond, on Windows (the Explorer and "Open in" choices are Windows ones). Optional: the OXTBox repo LIB_DATA, only for your own menu files in your Data folder; without it the shipped menus are used.

**Start it:**
1. Load it: `start using stack "<path>/LIB_MENU/livecode/lib_menu.livecodescript"`
2. In a card script: `get Menu.MakeTitle("File", "8,1,50,19")`, then `set the cMenuText of it to "New" & return & "Open"`
3. Catch the picks: `on menuPopPick pMenu, pItem` ... `end menuPopPick`, then click the title.

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_MENU/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
