######################################################################################
## STACK SCRIPT: "Renameable_Game_Player_Launcher"  (LIB_DEV, 11 30 2026)
## Build THIS stack as a standalone ONCE, named Game_Player (steps in LIB_DEV/README.md).
## The GAME_Browser starts it as   Game_Player.exe <GameName>   : one program per game, so a
## game never runs inside the browser and closing the browser leaves the game running.
## At each start it loads LIB_DEV/livecode/game_launch.livecodescript from disk (GL.Open) and
## opens the game in its own window; closing that window quits this program. Everything it
## loads comes from disk, so the AI's updates need no rebuild.
## The game's name: the first command-line argument, else THIS PROGRAM'S OWN NAME (copy the exe,
## rename the copy VectorMap.exe: it plays VectorMap, from any folder; 29 Nov), else the request
## file the browser writes (<temporary folder>/game_player_request.txt). A program whose name holds
## "Game_Player", "Game Player" or "Launcher" names no game.
## The projects folder: the nearest folder above this program that holds
## LIB_DEV/livecode/game_launch.livecodescript. No paths are written into the program.
## In the IDE it does nothing but show itself (so it can be built).
## Every start is logged to LIB_LLMIN/LIB_DEV/launcher_log.txt.
######################################################################################

on openStack
   if the environment is not "standalone application" then exit openStack   -- in the IDE: just show
   send "Launcher.Go" to me in 10 milliseconds
end openStack

command Launcher.Go
   local tProjects, tLaunch, tGame, tErr, tWhy
   hide stack "Renameable_Game_Player_Launcher"
   put Launcher.Projects() into tProjects
   put Launcher.GameName() into tGame
   if tProjects is empty then
      Launcher.Say "Game_Player: no projects folder above this program." & return & "Put it in (or below) the folder that holds LIB_DEV."
      quit
   end if
   put tProjects & "/LIB_DEV/livecode/game_launch.livecodescript" into tLaunch
   Launcher.Log tProjects, "Game_Player start: " & tGame & " | " & the effective filename of this stack
   if tGame is empty then
      Launcher.Say "Game_Player: no game named. Start it from the GAME_Browser."
      quit
   end if
   if there is not a file tLaunch then
      Launcher.Say "Game_Player: not found:" & return & tLaunch
      quit
   end if
   try
      start using stack tLaunch
      put GL.Open(tProjects, tGame, true) into tWhy
   catch tErr
      put "error: " & line 1 of tErr into tWhy
   end try
   if tWhy is not empty then
      Launcher.Log tProjects, "Game_Player FAILED " & tGame & ": " & tWhy
      Launcher.Say "Game_Player could not start" && tGame & ":" & return & tWhy
      quit
   end if
   Launcher.Log tProjects, "Game_Player playing " & tGame
end Launcher.Go

-- a message that is waited for. A program built in OXT-Beyond starts with its Answer Dialog marked as open, and then "answer" comes
-- back at once, unseen (ISSUES 0109): close it first. Built in LiveCode it is not open, and nothing is done.
command Launcher.Say pText
   if there is a stack "Answer Dialog" then
      if the mode of stack "Answer Dialog" is not 0 then
         lock messages
         close stack "Answer Dialog"
         unlock messages
      end if
   end if
   answer pText
end Launcher.Say

-- the game: the command line first, else this program's own name, else the browser's request file
function Launcher.GameName
   local tName, tFile, tErr
   try
      put $1 into tName
   catch tErr
      put empty into tName
   end try
   if tName is empty then put Launcher.NameFromProgram(the effective filename of this stack) into tName
   if tName is empty then
      put specialFolderPath("temporary") & "/game_player_request.txt" into tFile
      if there is a file tFile then put line 1 of textDecode(URL ("binfile:" & tFile), "UTF-8") into tName
   end if
   replace quote with empty in tName
   -- Windows may hand the name over as a path (launch <name> with <app>): keep the last part
   replace "\" with "/" in tName
   set the itemDel to "/"
   put item -1 of tName into tName
   return word 1 to -1 of tName
end Launcher.GameName

-- a renamed copy names its game: ".../VectorMap.exe" -> VectorMap. Empty for the launcher itself
-- (any name holding Game_Player, Game Player or Launcher, e.g. "Renameable_Game_Player_Launcher - Copy")
-- and for anything not an .exe.
function Launcher.NameFromProgram pPath
   local tName
   replace "\" with "/" in pPath
   set the itemDel to "/"
   put item -1 of pPath into tName
   set the itemDel to "."
   if the number of items of tName < 2 or item -1 of tName is not "exe" then return empty
   delete item -1 of tName
   put word 1 to -1 of tName into tName
   if tName contains "Game_Player" or tName contains "Game Player" or tName contains "Launcher" then return empty
   return tName
end Launcher.NameFromProgram

-- the nearest folder above this program that holds LIB_DEV/livecode/game_launch.livecodescript; empty if none
function Launcher.Projects
   local tPath
   put the effective filename of this stack into tPath
   replace "\" with "/" in tPath
   set the itemDel to "/"
   repeat while the number of items of tPath > 1
      delete item -1 of tPath
      if there is a file (tPath & "/LIB_DEV/livecode/game_launch.livecodescript") then return tPath
   end repeat
   return empty
end Launcher.Projects

command Launcher.Log pProjects, pText
   local tFile
   put pProjects & "/LIB_LLMIN/LIB_DEV/launcher_log.txt" into tFile
   if there is not a folder (pProjects & "/LIB_LLMIN/LIB_DEV") then exit Launcher.Log
   put the short date && the long time & tab & pText & return after URL ("file:" & tFile)
end Launcher.Log
