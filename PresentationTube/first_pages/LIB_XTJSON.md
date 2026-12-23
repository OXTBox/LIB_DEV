# LIB_XTJSON

Turns an xTalk stack, the file a HyperCard-style program lives in, into plain JSON and text files, and can build the stack again from them (0.9, early access).

<!-- PICTURE SLOT: a stack on the left; on the right its folder with manifest.json, scripts and assets -->

**You need:** an xTalk IDE such as OXT-Beyond. Nothing else. Put this repo in a folder of its own inside your user folder, such as `C:/Users/you/projects/LIB_XTJSON`: the tool makes its other folders beside it.

**Start it:**

**With the window**
1. Beside `LIB_XTJSON`, make a folder `LIB_LLMIN` with a folder `LIB_XTJSON` in it, and put a **copy** of your stack there. (The tool moves the file away when it is done.)
2. In the IDE, File > Open Stack > `LIB_XTJSON/livecode/XTJSON_Batch.livecodescript`. Its window lists your stack.
3. Press **Run**. The result is in `XTJSON/batch/<your stack>/`, beside `LIB_XTJSON`: start with `manifest.json`. `docs/HARVEST_FORMAT.md` explains the files.

**From a script of your own**
1. Open the stack you want to read, here called MyStack.
2. Run this in a button, with your own folders:
   ```
   create invisible stack "XT_HarvestLib"
   set the script of stack "XT_HarvestLib" to URL "file:C:/you/LIB_XTJSON/livecode/LCHarvest2_livecodescript.txt"
   start using stack "XT_HarvestLib"
   harvestStack "MyStack", "C:/you/MyStack_json"
   put the result
   ```
3. The Message Box says what was harvested, or what went wrong.

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_XTJSON/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.
