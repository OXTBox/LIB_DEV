######################################################################################
## STACK SCRIPT: "GAME_Browser"  (LIB_DEV, 11 14 2026; the owner's layout)
## A list of the games; each game starts as a program of its own. Built by
## tools/build_game_browser.lc from the owner's layout (GAME_Browser_gui_For_edits.livecode).
##   LEFT   every game in LIB_GAMES/Vibecode3D_Games. Refresh reloads the list.
##          Click (or arrow up/down): its details on the right.
##          Double-click or Return: play it on the engines ticked at the top
##          (Vibecode3d / xt3d / both; none ticked = Vibecode3D).
##          Right-click: pick the engine (Vibecode3D / xt3d games bench),
##          Open script in Explorer, Copy script path.
##   RIGHT  what the game's script says (levels, keys, rules, paths). Notes about a game are written in the game (` or F2).
##   BELOW  how to run the selected line: right-click, Enter or Return (whatever has the focus).
##   GB.Layout turns the owner's older layout (with a note field) into this one; GB.Place fits it to the window.
##   TOOLS (23 Dec 2026, it-01): under the games, from browser_tools.txt beside this script; double-click opens one.
##   AI PORT: the last line. Off until the user turns it on (right-click: on / off, change the number, copy how to
##          connect). Kept by LIB_CONFIG section "ai_port". While on, the browser answers on the port and the game
##          last started on the next one (gVibeKit play mode only).
##   ONE PROGRAM (the itch.io downloads): a launcher script sets the global gVibeKit before opening this stack:
##          ["exe"] the program, ["front"] its script: games, tools and the raylib bench are all started as
##          a second copy of that program. ["bench"] false: no raylib in this download. Empty: works as before.
## Engines (the browser never opens a game window itself)
##   Vibecode3D   starts the Game_Player app (LIB_DEV/Game_Player/Game_Player.exe <Game>): a window
##                "Play <Game>" on the Vibecode3D engine library; its ... menu: Pause, Reset,
##                Levels, Quit. Closing the window quits that program.
##   xt3d         starts the xt3d games bench if it is not running and asks it (LIB_MCP, port
##                8770) to play the game.
######################################################################################

constant kGamesRel = "LIB_GAMES/Vibecode3D_Games"
constant kBenchRel = "xt3D_Raylib_Livecode_Bridge/standalone/xt3d_Bench_LibMCP/xt3d_Bench_LibMCP.exe"
constant kBenchStack = "xt3dTestBenchLibMCP"   -- the bench window (testbench/xt3d_testBench_lib_mcp.livecodescript)
constant kBenchServer = "xt3d_Bench_LibMCP"    -- the small server window, the .exe's own stack
constant kBenchPort = 8770     -- LIB_PORTS/ports.tsv: xt3d-bench-mcp
constant kPingMs = 1500        -- is the bench there? (LIB_PORTS rule 3: a health check waits at most 2 s)
constant kWide = 542, kHintHigh = 34
constant kRunMs = 15000        -- a request to the bench

local sGameCount   -- the games alone; sCount is every line of the list (headings and tools too)
local sGames, sCount, sCurrent, sInfo
local sSplit   -- where the list ends and the details begin (the bar between them drags it)
local sHttp    -- [socket] ["state"] empty / done / error, ["data"]: GB.Http's requests in flight
local sBusy    -- what the browser is waiting for (one bench request at a time)

on openStack
   GB.Layout
   GB.Refresh
   focus on field "Games_List"
end openStack

on resizeStack pWide, pHigh
   GB.Place pWide, pHigh
   pass resizeStack
end resizeStack

-- the list's own handlers catch these while it has the focus; here they work after a click anywhere else too
on returnKey
   GB.PlayCurrent
end returnKey

on enterKey
   GB.PlayCurrent
end enterKey

-------------------------------------------------------------------- the window

command GB.Layout
   local tName, tScript
   GB.UseMe
   if there is a field "RunHint" then
      GB.Place the width of stack "GAME_Browser", the height of stack "GAME_Browser"
      exit GB.Layout
   end if
   repeat for each item tName in "Feedback,FeedbackLabel"
      if there is a field tName then delete field tName
   end repeat
   if there is a button "Submit" then delete button "Submit"
   if there is a graphic "FeedbackDrag" then delete graphic "FeedbackDrag"
   if there is a graphic "SideDrag" then
      set the script of graphic "SideDrag" to "on mouseDown" & return & "   GB.SideMove" & return & "end mouseDown"
   end if
   if there is a button "TellClaude" then
      set the label of button "TellClaude" to "Tools"
      set the script of button "TellClaude" to "on mouseUp" & return & "   GB.ToTools" & return & "end mouseUp"
   end if
   -- the owner's right-arrow key opens the window to its full width
   put the script of field "Games_List" into tScript
   replace "to 450" with "to" && kWide in tScript
   set the script of field "Games_List" to tScript
   create field "RunHint"
   set the lockText of field "RunHint" to true
   set the traversalOn of field "RunHint" to false
   set the opaque of field "RunHint" to false
   set the showBorder of field "RunHint" to false
   set the borderWidth of field "RunHint" to 0
   set the hScrollbar of field "RunHint" to false
   set the vScrollbar of field "RunHint" to false
   set the textAlign of field "RunHint" to "center"
   set the textSize of field "RunHint" to 14
   set the foregroundColor of field "RunHint" to "128,255,128"
   put "Right Click or Enter to Run Selected" into field "RunHint"
   set the width of stack "GAME_Browser" to kWide
   set the height of stack "GAME_Browser" to the height of stack "GAME_Browser" + kHintHigh
   GB.Place the width of stack "GAME_Browser", the height of stack "GAME_Browser"
end GB.Layout

-- list | bar | details, the line about running under them
command GB.Place pWide, pHigh
   local tLow
   if there is not a field "RunHint" of stack "GAME_Browser" then exit GB.Place
   GB.UseMe
   if sSplit is empty then put 186 into sSplit
   put pHigh - kHintHigh - 2 into tLow
   set the rect of field "Games_List" to 0, 50, sSplit - 4, tLow
   set the rect of field "LLMNote" to sSplit + 4, 2, max(pWide - 6, sSplit + 200), tLow
   if there is a graphic "SideDrag" then set the rect of graphic "SideDrag" to sSplit - 4, 1, sSplit + 4, tLow
   if there is a button "TellClaude" then set the topRight of button "TellClaude" to sSplit - 4, 1
   set the rect of field "RunHint" to 0, tLow + 6, pWide, pHigh
end GB.Place

-- the bar between the list and the details follows the mouse
on GB.SideMove
   GB.UseMe
   put max(180, min(the mouseH, the width of stack "GAME_Browser" - 200)) into sSplit
   GB.Place the width of stack "GAME_Browser", the height of stack "GAME_Browser"
   if the mouse is down then send "GB.SideMove" to stack "GAME_Browser" in 33 milliseconds
end GB.SideMove

-- run from a launcher standalone: closing the browser quits the app
on closeStack
   global gGameBrowserLauncher
   if gGameBrowserLauncher is true and the environment is "standalone application" then quit
   pass closeStack
end closeStack

-- every entry point: our own controls, whatever window was used last
command GB.UseMe
   set the defaultStack to "GAME_Browser"
end GB.UseMe

-------------------------------------------------------------------- files

-- the projects folder: the nearest folder above this stack that holds LIB_LLMOUT
function GB.Projects
   local tPath
   put the effective filename of stack "GAME_Browser" into tPath
   set the itemDel to "/"
   repeat while the number of items of tPath > 1
      delete item -1 of tPath
      if there is a folder (tPath & "/LIB_LLMOUT") then return tPath
      if there is a file (tPath & "/LIB_DEV/livecode/game_launch.livecodescript") then return tPath
   end repeat
   return "//wsl$/Ubuntu/home/igame3d/projects"
end GB.Projects

function GB.GameFile pName
   get GL.BaseGame(GB.Projects(), pName)      -- saved as another: the script is the first game's
   if it is not empty then put it into pName
   return GB.Projects() & "/" & kGamesRel & "/Vibecode3D_Play_" & pName & ".livecodescript"
end GB.GameFile

function GB.ReadText pPath
   local tText
   if there is not a file pPath then return empty
   put textDecode(URL ("binfile:" & pPath), "UTF-8") into tText
   replace numToChar(13) & numToChar(10) with return in tText
   replace numToChar(13) with return in tText
   return tText
end GB.ReadText

function GB.Win pPath
   replace "/" with "\" in pPath
   return pPath
end GB.Win

-- the shared script (GL.Info), also used by the Game_Player app
command GB.UseLaunch
   local tFile
   if "GameLaunch" is among the lines of the stacksInUse then exit GB.UseLaunch
   put GB.Projects() & "/LIB_DEV/livecode/game_launch.livecodescript" into tFile
   if there is a file tFile then start using stack tFile
end GB.UseLaunch

-------------------------------------------------------------------- the list

on GB.Refresh
   local tFolder, tWas, tFiles, tLine, tName, tOut, tN
   GB.UseMe
   GB.UseLaunch
   put GB.Projects() & "/" & kGamesRel into tFolder
   put empty into sGames
   put 0 into tN
   if there is a folder tFolder then
      put the defaultFolder into tWas
      set the defaultFolder to tFolder
      put the detailed files into tFiles
      set the defaultFolder to tWas
      sort lines of tFiles ascending by urlDecode(item 1 of each)
      repeat for each line tLine in tFiles
         put urlDecode(item 1 of tLine) into tName
         if not (tName begins with "Vibecode3D_Play_") then next repeat
         if not (tName ends with ".livecodescript") then next repeat
         put char 17 to -16 of tName into tName
         add 1 to tN
         put tName into sGames[tN]["name"]
         put item 5 of tLine into sGames[tN]["modified"]
         put tName & return after tOut
      end repeat
   end if
   -- the user's own, saved from a game with "Save game as...", under the games
   put GL.SavedGames(GB.Projects()) into tFiles
   set the itemDelimiter to tab
   repeat for each line tLine in tFiles
      add 1 to tN
      put item 1 of tLine into sGames[tN]["name"]
      put item 2 of tLine into sGames[tN]["base"]
      put item 1 of tLine & return after tOut
   end repeat
   put tN into sGameCount
   -- the tools, then the AI port
   put GB.Tools() into tFiles
   if tFiles is not empty then
      add 1 to tN
      put "head" into sGames[tN]["kind"]
      put "--- TOOLS ---" & return after tOut
   end if
   repeat for each line tLine in tFiles
      add 1 to tN
      put "tool" into sGames[tN]["kind"]
      put item 1 of tLine into sGames[tN]["name"]
      put item 2 of tLine into sGames[tN]["path"]
      put item 3 of tLine into sGames[tN]["about"]
      put item 1 of tLine & return after tOut
   end repeat
   if GB.InKit() then
      add 1 to tN
      put "port" into sGames[tN]["kind"]
      put "AI port" into sGames[tN]["name"]
      put GB.PortLabel() & return after tOut
   end if
   set the itemDelimiter to comma
   delete the last char of tOut
   put tN into sCount
   put tOut into field "Games_List"
   put empty into sCurrent
   put empty into sInfo
   put sGameCount && "games in" && kGamesRel & return & return & \
         "Click a game: its details here." & return & \
         "Double-click, Enter or Return: play it on the engine(s) ticked above (none = Vibecode3D)." & return & \
         "Right-click: pick the engine (Vibecode3D or xt3d games bench)." & return & \
         "Under the games: the tools." & return & \
         "In the game window: ... (top right) for Pause, Reset, Levels, Quit; Escape pauses." into field "LLMNote"
end GB.Refresh

-------------------------------------------------------------------- one game's details

on GB.Clicked pLine
   local tName, tI, tWhen
   GB.UseMe
   if pLine is empty or pLine < 1 or pLine > sCount then exit GB.Clicked
   if sGames[pLine]["kind"] is "head" then
      put empty into sCurrent
      exit GB.Clicked
   end if
   put pLine into sCurrent
   put sGames[pLine]["name"] into tName
   if sGames[pLine]["kind"] is not empty then
      GB.ShowOther pLine
      exit GB.Clicked
   end if
   GB.UseLaunch
   put GL.Info(GB.Projects(), tName) into sInfo
   put sGames[pLine]["modified"] into tWhen
   if tWhen is a number then convert tWhen from seconds to short date and short time
   put sInfo into tI
   if sGames[pLine]["base"] is not empty then put "   (saved from" && sGames[pLine]["base"] & ")" after tI["title"]
   put tName & "   " & tI["title"] & return & \
         "Last Change: " & tWhen & return & \
         "Genre: " & return & \
         "# Levels: " & GB.LevelWord(tI) & return & \
         "Win State / Lose State / Rewards / Enemies: see RULES" & return & \
         "MouseLook: " & tI["mouselook"] & return & \
         "KEYS:" & return & tI["keys"] & \
         "RULES:" & return & tI["rules"] & \
         "ABOUT:" & return & tI["about"] & return & \
         "Paths:" & return & "  " & GB.Win(GB.GameFile(tName)) into field "LLMNote"
   set the vScroll of field "LLMNote" to 0
end GB.Clicked

function GB.LevelWord pInfo
   if pInfo["levels"] > 0 then return pInfo["levels"] && "(... > Levels in the game window)"
   return "one (no level menu)"
end GB.LevelWord

-- a popup menu's text: white in OXT-Beyond, black in LiveCode (owner, 12 Dec 2026; its background is not ours).
-- Asked just before every popup command, so a built app gets the colour of the engine it runs in.
function GB.MenuInk
   local tErr
   try
      if the version contains "Beyond" then return "255,255,255"
   catch tErr
      -- the Python window has no "the version"
   end try
   return "0,0,0"
end GB.MenuInk

on GB.RightClicked pLine
   local tItems
   GB.UseMe
   if pLine is empty or pLine < 1 or pLine > sCount then exit GB.RightClicked
   set the hilitedLine of field "Games_List" to pLine
   GB.Clicked pLine
   if sCurrent is empty then exit GB.RightClicked
   switch sGames[sCurrent]["kind"]
      case "tool"
         set the text of button "ReviewMenu" to "Open this tool" & return & "Show in Explorer"
         break
      case "port"
         set the text of button "ReviewMenu" to "Turn the AI port" && GB.OnOff(not GB.PortOn()) & return & \
               "Change the port number..." & return & "Copy how to connect"
         break
      default
         put "Play in Vibecode3D" & return into tItems
         if GB.HasBench() then put "Play in xt3d (games bench)" & return after tItems
         set the text of button "ReviewMenu" to tItems & "-" & return & "Open script in Explorer" & return & "Copy script path"
   end switch
   set the foregroundColor of button "ReviewMenu" to GB.MenuInk()
   popup button "ReviewMenu"
end GB.RightClicked

on GB.MenuPicked pItem
   GB.UseMe
   if sCurrent is empty then exit GB.MenuPicked
   switch pItem
      case "Open this tool"
         GB.OpenTool sCurrent
         break
      case "Show in Explorer"
         GB.Explore GB.Projects() & "/" & sGames[sCurrent]["path"]
         break
      case "Turn the AI port on"
         GB.PortSwitch true
         break
      case "Turn the AI port off"
         GB.PortSwitch false
         break
      case "Change the port number..."
         GB.PortAsk
         break
      case "Copy how to connect"
         set the clipboardData["text"] to GB.PortHowTo()
         GB.Say "Copied: paste it to your AI."
         break
      case "Play in Vibecode3D"
         GB.PlayVibe sGames[sCurrent]["name"]
         break
      case "Play in xt3d (games bench)"
         GB.PlayXt3d sGames[sCurrent]["name"]
         break
      case "Open script in Explorer"
         GB.Explore GB.GameFile(sGames[sCurrent]["name"])
         break
      case "Copy script path"
         set the clipboardData["text"] to GB.Win(GB.GameFile(sGames[sCurrent]["name"]))
         break
   end switch
end GB.MenuPicked

-- double-click, Return: the engines ticked at the top (Vibecode3d, xt3d; both = both;
-- none = Vibecode3D)
on GB.PlayCurrent
   local tVibe, tXt
   GB.UseMe
   get the hilitedLine of field "Games_List"
   if it is a number and it is not sCurrent then GB.Clicked it
   if sCurrent is empty then exit GB.PlayCurrent
   if sGames[sCurrent]["kind"] is "tool" then
      GB.OpenTool sCurrent
      exit GB.PlayCurrent
   end if
   if sGames[sCurrent]["kind"] is "port" then
      GB.PortSwitch (not GB.PortOn())
      exit GB.PlayCurrent
   end if
   put (there is a button "VibeCheck" and the hilite of button "VibeCheck") into tVibe
   put (there is a button "xt3dCheck" and the hilite of button "xt3dCheck") into tXt
   if tVibe or not tXt then GB.PlayVibe sGames[sCurrent]["name"]
   if tXt then GB.PlayXt3d sGames[sCurrent]["name"]
end GB.PlayCurrent

on GB.Explore pPath
   if the platform is not "Win32" then exit GB.Explore
   set the cursor to busy
   open process ("explorer.exe /select," & quote & GB.Win(pPath) & quote) for neither
end GB.Explore

-------------------------------------------------------------------- Vibecode3D: its own program

-- Game_Player.exe <Game> (LIB_DEV/livecode/launcher_game_player.livecodescript, built once
-- as a standalone); the name also goes in a request file in case the command line loses it
on GB.PlayVibe pName
   local tExe
   GB.UseMe
   if GB.InKit() then
      GB.StartKit "play", pName, "Starting" && pName && "in its own window."
      exit GB.PlayVibe
   end if
   put GB.PlayerExe() into tExe
   if tExe is empty then
      GB.Say "The Game_Player app is not built yet (once only, see LIB_DEV/README.md):" & return & \
            "open LIB_DEV/livecode/Renameable_Game_Player_Launcher.livecode, File > Save as Standalone Application," & return & \
            "into LIB_DEV/Game_Player. Then pick the game again."
      exit GB.PlayVibe
   end if
   put textEncode(pName, "UTF-8") into URL ("binfile:" & specialFolderPath("temporary") & "/game_player_request.txt")
   -- Windows' start: a new program every time (LiveCode's launch refuses a second copy of an
   -- app it started), and the browser does not wait for it
   if the platform is not "Win32" then
      GB.Say "Game_Player runs on Windows only."
      exit GB.PlayVibe
   end if
   GB.Start tExe, pName
   if the result is "process is already open" then
      GB.Say pName && "is already open in a Game_Player window."
   else if the result is not empty then
      GB.Say "Game_Player did not start:" && the result
   else
      GB.Say "Starting" && pName && "in its own Game_Player window."
   end if
end GB.PlayVibe

-- start a program without waiting for it. No shell: on 18 Nov every shell() took 20-50 s to start
-- (antivirus scanning cmd.exe), so "start" froze the browser; open process took 15 ms.
-- LiveCode refuses the same command line twice while it runs: the result is "process is already open".
command GB.Start pExe, pArg
   local tCmd
   set the cursor to busy
   put quote & GB.Win(pExe) & quote into tCmd
   if pArg is not empty then put " " & quote & pArg & quote after tCmd
   open process tCmd for neither
   return the result
end GB.Start

-- Game_Player.exe as LiveCode builds it, in LIB_DEV/Game_Player (or the inbox)
function GB.PlayerExe
   local tRoot, tTry
   put GB.Projects() into tRoot
   repeat for each item tTry in "LIB_DEV/Game_Player,LIB_DEV/Game_Player/Game_Player,LIB_DEV/Game_Player/Windows x86-64,LIB_LLMIN/LIB_DEV/Game_Player"
      if there is a file (tRoot & "/" & tTry & "/Game_Player.exe") then return tRoot & "/" & tTry & "/Game_Player.exe"
   end repeat
   return empty
end GB.PlayerExe

-------------------------------------------------------------------- xt3d: the games bench

on GB.PlayXt3d pName
   local tExe, tCode, tReply, tStart
   GB.UseMe
   if GB.InKit() then
      if GB.HasBench() then
         GB.StartKit "bench", pName, "Starting" && pName && "in the raylib games bench."
      else
         GB.Say "This download has no raylib in it: see raylib-xtalk at xaction.itch.io."
      end if
      exit GB.PlayXt3d
   end if
   if sBusy is not empty then
      GB.Say "Still waiting for the bench (" & sBusy & "); try again in a moment."
      exit GB.PlayXt3d
   end if
   put "checking the xt3d games bench" into sBusy
   GB.Say "Checking the xt3d games bench..."
   if not GB.BenchAlive() then
      put GB.Projects() & "/" & kBenchRel into tExe
      if there is not a file tExe then
         put empty into sBusy
         GB.Say "No xt3d games bench at" && GB.Win(tExe) & return & "(build it: xt3D_Raylib_Livecode_Bridge/standalone/README.md)"
         exit GB.PlayXt3d
      end if
      put "starting the xt3d games bench" into sBusy
      GB.Say "Starting the xt3d games bench..."
      GB.Start tExe, empty
      put the milliseconds into tStart
      repeat until GB.BenchAlive() or the milliseconds - tStart > 30000
         set the cursor to busy
         wait 500 milliseconds with messages
      end repeat
      if not GB.BenchAlive() then
         put empty into sBusy
         GB.Say "The xt3d games bench did not answer on port" && kBenchPort && "within 30 seconds."
         exit GB.PlayXt3d
      end if
      wait 4 seconds with messages            -- it opens its window and raylib after the server
   end if
   put "asking the bench to play" && pName into sBusy
   -- the bench program keeps running when its window is closed (only the small server window stays): open the bench
   -- window again from its file first (testbench/ beside standalone/), else "can't find handler xbListGames" (owner, 16 Dec)
   put "if " & quote & kBenchStack & quote && "is not among the lines of the openStacks then" & return & \
         "set the itemDel to " & quote & "/" & quote & return & \
         "go stack (item 1 to -4 of the effective filename of stack " & quote & kBenchServer & quote & \
         " & " & quote & "/testbench/xt3d_testBench_lib_mcp.livecodescript" & quote & ")" & return & \
         "wait 4 seconds with messages" & return & \
         "end if" & return into tCode
   put "xbListGames" & return & "xbPlayGame" && quote & pName & quote after tCode
   put GB.Bench("POST", "/run", tCode, kRunMs) into tReply
   put empty into sBusy
   GB.Say "xt3d games bench:" && pName && tReply
end GB.PlayXt3d

function GB.BenchToken
   set the cursor to busy
   return line 1 of GB.ReadText("C:/LIB_MCP/devtoken_" & kBenchPort & ".txt")
end GB.BenchToken

function GB.BenchAlive
   if GB.BenchToken() is empty then return false
   return GB.Bench("GET", "/ping", empty, kPingMs) begins with "OK"
end GB.BenchAlive

function GB.Bench pMethod, pRoute, pBody, pTimeoutMs
   return GB.Http(pMethod, kBenchPort, pRoute, pBody, GB.BenchToken(), pTimeoutMs)
end GB.Bench

-------------------------------------------------------------------- HTTP without curl

-- one request to 127.0.0.1:pPort over a socket of our own. No shell (curl.exe could take 50 s
-- just to start), and the window keeps working while it waits: the busy cursor turns, clicks and
-- keys are handled. Returns the body, or "(no answer in N ms)" / "(error: ...)".
function GB.Http pMethod, pPort, pRoute, pBody, pToken, pTimeoutMs
   local tSock, tReq, tBytes, tStart, tState, tData, tAt
   put "127.0.0.1:" & pPort & "|gb" & the milliseconds into tSock
   put textEncode(pBody, "UTF-8") into tBytes
   put pMethod && pRoute && "HTTP/1.1" & crlf & "Host: 127.0.0.1:" & pPort & crlf & \
         "X-Token: " & pToken & crlf & "Connection: close" & crlf into tReq
   if pMethod is "POST" then
      put "Content-Type: text/plain; charset=utf-8" & crlf & \
            "Content-Length: " & the number of bytes of tBytes & crlf after tReq
   end if
   put crlf after tReq
   put empty into sHttp[tSock]["state"]
   put empty into sHttp[tSock]["data"]
   put textEncode(tReq, "UTF-8") & tBytes into sHttp[tSock]["send"]
   put the milliseconds into tStart
   set the cursor to busy
   open socket to tSock with message "GB.HttpOpen"
   if the result is not empty then
      delete variable sHttp[tSock]
      return "(error:" && the result & ")"
   end if
   repeat until sHttp[tSock]["state"] is not empty or the milliseconds - tStart > pTimeoutMs
      set the cursor to busy
      wait 20 milliseconds with messages
   end repeat
   put sHttp[tSock]["state"] into tState
   put sHttp[tSock]["data"] into tData
   if tState is empty then
      -- still connecting: closing it now lets its late error land on the next socket (18 Nov,
      -- error 10038 on the request after a timeout). It is closed when it answers or fails.
      put "abandoned" into sHttp[tSock]["state"]
      return "(no answer in" && pTimeoutMs && "ms)"
   end if
   delete variable sHttp[tSock]
   close socket tSock
   if tState begins with "error" then return "(" & tState & ")"
   put offset(crlf & crlf, tData) into tAt
   if tAt > 0 then delete char 1 to tAt + 3 of tData
   return textDecode(tData, "UTF-8")
end GB.Http

on GB.HttpOpen pSock
   if pSock is not among the lines of the keys of sHttp then exit GB.HttpOpen
   if sHttp[pSock]["state"] is "abandoned" then
      delete variable sHttp[pSock]
      close socket pSock
      exit GB.HttpOpen
   end if
   write sHttp[pSock]["send"] to socket pSock
   read from socket pSock with message "GB.HttpRead"
end GB.HttpOpen

on GB.HttpRead pSock, pData
   if pSock is not among the lines of the keys of sHttp then exit GB.HttpRead
   if sHttp[pSock]["state"] is "abandoned" then exit GB.HttpRead
   put pData after sHttp[pSock]["data"]
   if GB.HttpComplete(sHttp[pSock]["data"]) then
      put "done" into sHttp[pSock]["state"]
   else
      read from socket pSock with message "GB.HttpRead"
   end if
end GB.HttpRead

-- the whole reply is in: the head, and as many body bytes as its Content-Length
function GB.HttpComplete pData
   local tAt, tHead, tLen, tLine
   put offset(crlf & crlf, pData) into tAt
   if tAt is 0 then return false
   put char 1 to tAt of pData into tHead
   replace numToChar(13) with empty in tHead
   put empty into tLen
   repeat for each line tLine in tHead
      if tLine begins with "Content-Length:" then put word 2 of tLine into tLen
   end repeat
   if tLen is not an integer then return false      -- no length: wait for the server to close
   return the number of bytes of pData - (tAt + 3) >= tLen
end GB.HttpComplete

on socketClosed pSock
   if pSock is among the lines of the keys of sHttp then
      if sHttp[pSock]["state"] is "abandoned" then
         delete variable sHttp[pSock]
      else
         put "done" into sHttp[pSock]["state"]
      end if
   else
      pass socketClosed
   end if
end socketClosed

on socketError pSock, pErr
   if pSock is among the lines of the keys of sHttp then
      if sHttp[pSock]["state"] is "abandoned" then
         delete variable sHttp[pSock]
      else
         put "error:" && pErr into sHttp[pSock]["state"]
      end if
   else
      pass socketError
   end if
end socketError

-------------------------------------------------------------------- one program (the itch.io downloads), tools, AI port

function GB.InKit
   global gVibeKit
   return gVibeKit["exe"] is not empty
end GB.InKit

function GB.HasBench
   global gVibeKit
   return gVibeKit["bench"] is not false
end GB.HasBench

-- a second copy of the one program: <exe> play|bench|tool <name> [port] (it takes these words and no file: LIB_PUBLIC/itch/program)
command GB.StartKit pWhat, pName, pSay
   global gVibeKit
   local tCmd, tErr
   if the platform is not "Win32" then
      GB.Say "Games start on Windows only."
      exit GB.StartKit
   end if
   set the cursor to busy
   put quote & GB.Win(gVibeKit["exe"]) & quote && pWhat && quote & pName & quote into tCmd
   if GB.PortOn() then put " " & GB.Port() + 1 after tCmd
   open process tCmd for neither
   put the result into tErr
   if tErr is "process is already open" then
      GB.Say pName && "is already open."
   else if tErr is not empty then
      GB.Say pName && "did not start:" && tErr
   else
      GB.Say pSay
   end if
end GB.StartKit

-- browser_tools.txt: name <tab> file, from the projects folder <tab> what it is. Only those that are there.
function GB.Tools
   local tLine, tOut
   set the itemDelimiter to tab
   repeat for each line tLine in GB.ReadText(GB.Projects() & "/LIB_DEV/livecode/browser_tools.txt")
      if tLine is empty or char 1 of tLine is "#" then next repeat
      if there is not a file (GB.Projects() & "/" & item 2 of tLine) then next repeat
      put tLine & return after tOut
   end repeat
   return tOut
end GB.Tools

-- the list scrolled to its tools, the first one picked
on GB.ToTools
   local i
   GB.UseMe
   repeat with i = 1 to sCount
      if sGames[i]["kind"] is not "tool" then next repeat
      set the hilitedLine of field "Games_List" to i
      set the vScroll of field "Games_List" to the formattedHeight of field "Games_List"
      GB.Clicked i
      exit repeat
   end repeat
end GB.ToTools

command GB.ShowOther pLine
   if sGames[pLine]["kind"] is "tool" then
      put sGames[pLine]["name"] & return & return & sGames[pLine]["about"] & return & return & \
            "Double-click or Return: open it." & return & return & \
            "Path:" & return & "  " & GB.Win(GB.Projects() & "/" & sGames[pLine]["path"]) into field "LLMNote"
   else
      put GB.PortText() into field "LLMNote"
   end if
   set the vScroll of field "LLMNote" to 0
end GB.ShowOther

-- in the one program: a copy of it; here: the Script_Launcher, which opens any stack it is given
command GB.OpenTool pLine
   local tExe
   if GB.InKit() then
      GB.StartKit "tool", sGames[pLine]["path"], "Opening" && sGames[pLine]["name"] & "."
      exit GB.OpenTool
   end if
   put GB.Projects() & "/LIB_DEV/Script_Launcher/Windows x86-64/Script_Launcher.exe" into tExe
   if there is not a file tExe then
      GB.Say "Not built here:" && GB.Win(tExe)
      exit GB.OpenTool
   end if
   GB.Start tExe, GB.Win(GB.Projects() & "/" & sGames[pLine]["path"])
   GB.Say "Opening" && sGames[pLine]["name"] & "."
end GB.OpenTool

function GB.OnOff pOn
   if pOn then return "on"
   return "off"
end GB.OnOff

function GB.PortOn
   local tErr
   try
      return DevServer.Running()
   catch tErr
      return false
   end try
end GB.PortOn

function GB.Port
   local tPort
   put 8771 into tPort
   if GL.UseConfig(GB.Projects()) then put Config.Get("ai_port", "port", 8771) into tPort
   if tPort is not an integer or tPort < 1024 or tPort > 65534 then return 8771
   return tPort
end GB.Port

function GB.PortLabel
   if GB.PortOn() then return "AI port: ON (" & GB.Port() & ")"
   return "AI port: off"
end GB.PortLabel

command GB.PortShow
   put GB.PortLabel() into line sCount of field "Games_List"
   if sCurrent is sCount then put GB.PortText() into field "LLMNote"
end GB.PortShow

-- pOn; remembered: a browser closed with the port on opens with it on
command GB.PortSwitch pOn
   local tLib, tSaid
   GB.UseMe
   if pOn then
      put GB.Projects() & "/LIB_MCP/livecode/lib_mcp.livecodescript" into tLib
      if there is not a file tLib then
         GB.Say "Not found:" && GB.Win(tLib)
         exit GB.PortSwitch
      end if
      if "LIB_MCP" is not among the lines of the stacksInUse then start using stack tLib
      DevServer.Start GB.Port(), "GAME_Browser"
      put the result into tSaid
      GB.UseMe
   else if GB.PortOn() then
      DevServer.Stop
      put "The AI port is closed. A game already open keeps its own until you close it." into tSaid
   end if
   if GL.UseConfig(GB.Projects()) then Config.Set "ai_port", "on", GB.PortOn()
   GB.PortShow
   GB.Say tSaid
end GB.PortSwitch

on GB.PortAsk
   ask "Port number for the AI (1024 to 65534). A game uses the next one up." with GB.Port()
   if the result is "Cancel" or it is empty then exit GB.PortAsk
   GB.PortSet it
end GB.PortAsk

command GB.PortSet pPort
   GB.UseMe
   if pPort is not an integer or pPort < 1024 or pPort > 65534 then
      GB.Say "A port is a whole number from 1024 to 65534."
      exit GB.PortSet
   end if
   if not GL.UseConfig(GB.Projects()) then exit GB.PortSet
   Config.Set "ai_port", "port", pPort
   if GB.PortOn() then GB.PortSwitch true
   GB.PortShow
end GB.PortSet

-- as the browser opens: on again if it was left on
command GB.PortStart
   if not GB.InKit() then exit GB.PortStart
   if not GL.UseConfig(GB.Projects()) then exit GB.PortStart
   if Config.Get("ai_port", "on", false) is true then GB.PortSwitch true
end GB.PortStart

function GB.PortText
   return "AI port:" && GB.OnOff(GB.PortOn()) & "   number:" && GB.Port() & return & return & \
         "Lets an AI on this computer make and change games here: it can write a game, start it, look at it" & return & \
         "and read the errors." & return & return & \
         "Double-click or Return: turn it" && GB.OnOff(not GB.PortOn()) & "." & return & \
         "Right-click: change the number, or copy how to connect (paste that to your AI)." & return & return & \
         "BEFORE YOU TURN IT ON: a program that uses it can run any script, with the same rights as you: read," & return & \
         "change and delete files. It answers this computer only, and only with the password in its token file" & return & \
         "(new each time). Turn it off when you are done."
end GB.PortText

function GB.PortHowTo
   return "Vibecode3D is running on this computer and listens on http://127.0.0.1:" & GB.Port() & return & \
         "Every request needs the header X-Token: line 1 of C:\LIB_MCP\devtoken_" & GB.Port() & ".txt" & return & \
         "A game started from the browser listens on" && GB.Port() + 1 && "(its own token file, the same way)." & return & \
         "Read this first:" && GB.Win(GB.Projects() & "/LIB_DEV/livecode/FOR_AI.md") & return & \
         "The games are text files in" && GB.Win(GB.Projects() & "/" & kGamesRel)
end GB.PortHowTo

-- the AI port's /run lands here, so it can use this stack's own handlers
on DevServer.Exec pCode
   local tErr
   try
      do pCode
      return the result
   catch tErr
      return "ERROR:" & return & tErr
   end try
end DevServer.Exec

function DevServer.Eval pCode
   return value(pCode)
end DevServer.Eval

-- a message at the top of the details panel
command GB.Say pText
   GB.UseMe
   put pText & return & "------" & return before field "LLMNote"
   set the vScroll of field "LLMNote" to 0
end GB.Say

-- tests: one line
function GB.State
   return sGameCount & " games|current " & sCurrent & "|" & sInfo["prefix"] & "|" & sInfo["levels"]
end GB.State
