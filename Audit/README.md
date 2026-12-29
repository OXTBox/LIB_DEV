# Audit

Collects facts about a computer, and the program's logs, in one text file: `audit_<date>.md`. For a test PC where something goes wrong.
It sends nothing: the person saves the file, reads it, and gives it to whom they like.

**Use it:** open Audit from the Tools of the Vibecode3D Library. Move what you want into the Collect List, press Collect, choose where to save.

| To do | How |
|---|---|
| put a line in the Collect List | double click, Enter, Right arrow, `>>` |
| put it back | double click, Left arrow, `<<` |
| the other list | Tab |
| add or take out a line, make a new property, edit a script | right mouse button on a list, or its `...` |

The lists are remembered; a property that comes with a newer version joins the Property List by itself. "Back to the first lists" is in the menu.

**For an AI, through the AI port:** Collect ends in a window that asks a person where to save. Without it: `/run?in=server` with
`dispatch "Audit.Save" to stack "audit" with value("Audit.Report()", stack "audit"), "C:/some/folder/audit.md"` saves what is in the Collect List.

## The scripts

One text file a property, `properties/<Property>.txt`: the inside of an xTalk function that ends in `return <text>`. Each is read when Collect is pressed,
so a changed file counts at once. Yours go in `Documents/Vibecode3D/Data/Audit/properties/`; there, a file with the same name as one of ours replaces it.
"Edit" in the menu makes that copy and opens it in your text editor. "New..." makes a script that says nothing yet: Edit it next. A script that fails says why under its heading, and the others go on.

Ready to call from a script (`helpers.txt`):

| Function | Gives |
|---|---|
| `Audit.PowerShell(code)` | what PowerShell answers; single quotes only inside the code |
| `Audit.Tail(file, lines)` | the last lines of a file, as a block |
| `Audit.FileText(file)` | a whole text file |
| `Audit.Path(path)` | a path as Windows writes it |

`gVibeKit["exe"]` is the program that opened the tool. A script can do whatever a program can: only use scripts you trust.

## The names

The user's name, any folder under `Users` but Public, the computer's name and a company's name after `OneDrive - ` are taken out of the finished text, whatever script
they came from: `<User>`, `<Computer>`, `<Company>`. A name written as part of a longer word stays, so read the file before you give it away.
Other folder names (`V:\my_work\...`) and the names of games in the logs stay as they are.

Test: `tests/t_audit.txt` in LIB_DEV.
