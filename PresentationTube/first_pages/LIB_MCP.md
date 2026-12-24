# LIB_MCP

A developer tool that lets an AI model or a terminal command run, check and snapshot xTalk code in a running xTalk IDE or app on your own PC.

<!-- PICTURE SLOT: a terminal running a compile check next to the small server window -->

**You need:** Windows. An xTalk IDE such as OXT-Beyond, or the included `standalone/xt3d_MCP.exe` (not signed: Windows will warn; choose "More info", then "Run anyway"). Python 3.8 or newer for the command line and MCP parts, with no extra packages. It runs any code it is sent, from this PC only and only with its token. Use it for development; never ship it inside something you give to others.

**Start it:**
1. In the IDE: `start using stack "<path>/LIB_MCP/livecode/lib_mcp.livecodescript"`
2. Then: `DevServer.Start 8766`
3. In a terminal, in the LIB_MCP folder (WSL): `tools/lcmcp ping`, then `tools/lcmcp run 'put the version'`

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_MCP/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
