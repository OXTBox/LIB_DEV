# Syntax Audit

What the LIB_ARRAY is written with, counted: xTalk words, Vibecode3D calls, raylib calls, how each runs in
plain Python, and what a 2D or 3D physics engine would replace in the games.

**Use it:** open `SyntaxAudit_Launcher.livecode`, change the list, click GET IT DONE.
Without the stack: `python3 -I Syntax_Audit/syntax_audit.py`

| File | What it is |
|---|---|
| `SyntaxAudit.livecodescript` | the window: the list, the button, the status |
| `audit_list.txt` | the list: on or off, kind, where, what |
| `syntax_audit.py` | does the counting and writes the report and tables |
| `xtalk_count.py` | reads the scripts (with xtalk_py's own xTalk reader) and sorts every name into one group |
| `py_equivalents.txt` | each xTalk word in plain Python, written by hand |
| `physics_table.txt` | what a physics engine would replace, judged by a reader; the program checks the handler names |
| `tests/run_tests.sh` | tests the window without a screen, on a copy; writes nothing real |

**What comes out**, in LIB_DEV:

| File | What it is |
|---|---|
| `Syntax_Audit_<date>.txt` | the directive for the AI, then the status in plain words |
| `Syntax_Audit_<date>_data/` | the tables (`.tsv`, open in any spreadsheet) and `summary.json` |

A second run on the same day replaces that day's results and keeps the directive.
Needs the other projects beside LIB_DEV, above all xtalk_py (the reader and its xTalk dictionary).
A new game: add it to `physics_table.txt`. The report says so when one is missing.
