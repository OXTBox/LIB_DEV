# LIB_MOCAP

Python tools and a small clip library that turn captured body motion into animated stick figures and simple 3D bodies for our games.

<!-- PICTURE SLOT: a stick figure walking, beside the blue and red blocky body made by mocap_skin.py -->

**You need:** Python 3 (standard library only). To capture new motion from video you need MoCapAnything, a separate project that is not included. To play the clips in a game: an xTalk IDE, or raylib-xtalk for the 3D body.

**Start it:**
1. Look through `CATALOG.md`: every clip with its length, speed, score and faults.
2. In the LIB_MOCAP folder, make a body from the included example: `python3 -I tools/mocap_skin.py input/Video_To_Mocap_Example_1/0a06d19c-d326-53a4-9d72-a9600deaa733_skeleton.glb --out example`
3. You get `example_skinned.glb` (a moving body) and `example_clip.txt` (joint positions, one line a frame).

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_MOCAP/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
