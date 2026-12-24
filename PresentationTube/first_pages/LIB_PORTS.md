# LIB_PORTS

One list of the network ports our programs listen on, with rules, checks and a small window that shows who is listening.

<!-- PICTURE SLOT: the Ports window with the port list, one row marked as answering -->

**You need:** Windows (the checks ask Windows' `netstat`) and an xTalk IDE such as OXT-Beyond. Python 3 for the command-line check.

**Start it:**
1. Open `Ports.oxtstack` in OXT-Beyond and click a row to see its entry.
2. Or from a script: `start using stack "<path>/LIB_PORTS/livecode/lib_ports.livecodescript"`
3. Then: `put Ports.Number("mcp-ide")` (8766), or in a terminal `python3 -I tools/ports_check.py live`

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_PORTS/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
