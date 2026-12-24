# LIB_RAYCAST

A grid raycaster in plain xTalk that draws a first-person 3D view as lines and polygons, made in memory of Scott McDonald.

<!-- PICTURE SLOT: a vector corridor from the Corridor Lab game, with its floor grid -->

**You need:** an xTalk IDE such as OXT-Beyond. Nothing else for the library: it does the maths and your script draws. The first game using it, Corridor Lab, is in the OXTBox repo LIB_GAMES.

**Start it:**
1. Load it: `start using stack "<path>/LIB_RAYCAST/livecode/lib_raycast.livecodescript"`
2. Give it a map and a camera: `Ray.SetMap "#####" & return & "#...#" & return & "#####"` then `Ray.Camera 2.5, 1.5, 0, 66, 640, 360, 160, 0.5`
3. Read the walls to draw, far ones first: `put Ray.Faces()`

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_RAYCAST/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
