# xtalk_py

Run xTalk scripts, the language family of HyperCard, in Python: our games and stacks play in a Python window from the same script files (0.9, early access, for developers).

<!-- PICTURE SLOT: the same game side by side: in the Game Player and in the Python window -->

**You need:** Python 3. The language alone needs nothing more. For the window: the packages in `requirements.txt`, and the repos you want to play from in a folder called `projects` in your home folder, beside this one: [raylib-xtalk](https://github.com/OXTBox/raylib-xtalk) (saved as `xt3D_Raylib_Livecode_Bridge`), and for games LIB_GAMES and LIB_DEV.

**Start it:**
1. In a terminal (Linux, or WSL on Windows):
   ```
   mkdir -p ~/projects && cd ~/projects
   git clone https://github.com/OXTBox/xtalk_py
   git clone https://github.com/OXTBox/raylib-xtalk xt3D_Raylib_Livecode_Bridge
   cd xtalk_py
   ```
2. Try the language: `python3 -c "from xtalk import Interp; print(Interp().run('return 6 * 7'))"` prints `42`.
3. Open a window (on Ubuntu, first `sudo apt install python3-venv`): `python3 -m venv .venv && .venv/bin/pip install -r requirements.txt`, then `tools/play_example_xt.sh core_basic_window`. Esc ends it.

**Ask or report:** [Issues](https://github.com/OXTBox/xtalk_py/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
