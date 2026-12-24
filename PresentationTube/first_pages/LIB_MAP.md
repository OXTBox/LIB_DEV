# LIB_MAP

An xTalk library that turns grids of 1s (walls) and 0s (floor) into game levels: joined sections, paths for enemies, and 3D mesh data.

<!-- PICTURE SLOT: a small text grid beside the same level drawn in 3D, with the found path marked on it -->

**You need:** an xTalk IDE such as OXT-Beyond. Nothing else: the library only takes data and gives data back; your engine draws it.

**Start it:**
1. Load the library: `start using stack "<path>/LIB_MAP/livecode/lib_map.livecodescript"`
2. Make a tiny world: `put "11111" & return & "10001" & return & "11111" into tWorld`
3. Ask for a path (cells are column,row from 1): `put Map.FindPath(tWorld, "2,2", "4,2")`

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_MAP/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
