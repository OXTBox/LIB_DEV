# LIB_EMITTERS

The Energy Editor, where you make and tune energy weapons drawn as lines (lightning, fire, plasma, sound), and SPELL SPLAT, a duel that uses them (0.9, early access).

<!-- PICTURE SLOT: the Energy Editor with a lightning bolt hitting the dummy, sliders on the right -->

**You need:** an xTalk IDE such as OXT-Beyond, and [LIB_POWERBAR](https://github.com/OXTBox/LIB_POWERBAR) in the same folder as this repo. Optional: [LIB_DATA](https://github.com/OXTBox/LIB_DATA) beside them, to keep your own powers in Documents. No 3D engine needed.

**Start it:**

**Players**
1. Get the two parts side by side (from zips, take `-main` off the folder names):
   ```
   git clone https://github.com/OXTBox/LIB_EMITTERS
   git clone https://github.com/OXTBox/LIB_POWERBAR
   ```
2. In the IDE, File > Open Stack > `LIB_EMITTERS/energy_editor.livecodescript`. It builds its own window.
3. Space fires, 1-9 picks a power, H shows the keys, and the **DUEL** button starts SPELL SPLAT.

**Developers**
1. Get and open it as above: every slider is a number in the plain text files in `powers/`.
2. Read the top of `livecode/lib_emitters.livecodescript`: it is the library the editor draws with, and it needs no 3D engine.
3. Load it in your own script with `start using stack "C:/you/LIB_EMITTERS/livecode/lib_emitters.livecodescript"`; `energy_editor.livecodescript` shows how to use it.

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_EMITTERS/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
