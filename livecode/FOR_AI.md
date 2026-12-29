# For an AI working in a downloaded Vibecode3D

The user turned the AI port on in the Game Browser. You can make and change games here, start them, see them and read their errors.

**Connect.** `http://127.0.0.1:PORT` (8771 unless the user changed it). Every request needs the header `X-Token:` with line 1 of
`C:\LIB_MCP\devtoken_PORT.txt`. A game started while the port is on listens on PORT + 1, with its own token file. Bodies are UTF-8 text.

- **From WSL, use `curl.exe`, not `curl`.** WSL's `127.0.0.1` is usually not Windows' own, so plain `curl` is refused. The token is at `/mnt/c/LIB_MCP/`.
- **A game that was already open when the port was turned on cannot be reached:** PORT + 1 refuses, even if an old token file for it is there.
  Ask the user to close it and start it again from the Game Browser, or start it yourself with `GB.PlayVibe` (below).

| Request | What it does |
|---|---|
| `GET /ping` | is it there |
| `POST /run` | runs xTalk statements in the Game Browser (or in the game, on PORT + 1); what they `put` comes back |
| `POST /eval` | the value of one expression |
| `POST /compile` | a whole script: "COMPILES OK", or the errors with their lines |
| `GET /snap?file=C:/some/folder/look.png` | a picture of the window, written to that file |

**Make a game**
1. Read `projects/Vibecode3D/LiveCode_Claude_Kit/kit/docs/game-cards.md` (how a game is written) and a short game in
   `projects/LIB_GAMES/Vibecode3D_Games`, such as `Vibecode3D_Play_BounceRally.livecodescript`.
2. Write `projects/LIB_GAMES/Vibecode3D_Games/Vibecode3D_Play_<Name>.livecodescript`. Lines starting with `##` at the top become the
   text the browser shows: a line with `CONTROLS`, a line with `RULES`. Send it to `/compile` first.
3. On PORT, `/run`: `GB.Refresh`, then `GB.PlayVibe "<Name>"`. (`GB.PlayXt3d "<Name>"` draws it with raylib, in the raylib download.)
4. On PORT + 1, `/snap` shows it; `C:\LIB_MCP\livecode_errors.txt` has every script error.
   To ask the game itself something: `/eval?in=server` with `value("Prefix.State()", card 1 of stack "Play <Name>")`. Give your game a
   `<Prefix>.State` function, and a `<Prefix>.TestKeys` handler that stands in for the keysDown, and you can play it from here.
   `Vibecode3D_Play_SoftLanding.livecodescript` shows both.
5. Changed it? Close the game (`/run` with `quit`) and start it again. One game at a time has the port.

**Manners.** Write only inside this folder unless the user asks. Copy a game before you change it. Ask before you delete anything.
