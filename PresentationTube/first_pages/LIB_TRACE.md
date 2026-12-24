# LIB_TRACE

An xTalk library that follows the edges of shapes in a black-and-white picture and gives back polygon points.

<!-- PICTURE SLOT: a small bitmap logo with its traced outline drawn over it -->

**You need:** an xTalk IDE such as OXT-Beyond. Nothing else.

**Start it:**
1. Load it: `start using stack "<path>/LIB_TRACE/livecode/lib_trace.livecodescript"`
2. Make a grid: `put "0000" & return & "0110" & return & "0110" & return & "0000" into tGrid`
3. Trace it: `set the points of graphic "outline" to Trace.Contours(tGrid)` (a polygon graphic)

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_TRACE/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
