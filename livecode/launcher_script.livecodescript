######################################################################################
## STACK SCRIPT: "Script_Launcher"  (LIB_DEV, 11 30 2026)
## One launcher for stacks that are not games: copy it, rename the copy after the stack it should open.
##   ExamplesBrowser_Launcher.livecode  (or ExamplesBrowser.exe, ExamplesBrowser_Launcher.exe)
##   opens ExamplesBrowser.livecodescript, else ExamplesBrowser.oxtstack, else ExamplesBrowser.livecode,
##   from the SAME folder as the launcher. Nothing beside it: it says so and quits (it never searches).
## The name: the first command-line argument (an exe only; a whole path to a file opens that file),
## else the launcher's own file name without its extension, " - Copy" and a trailing "_Launcher".
## A launcher whose name holds "Script_Launcher" or "Script Launcher" names nothing: in the IDE it
## just shows itself (so it can be edited and built); as an exe it says how to use it and quits.
## In the IDE: opens the stack at the launcher's top left, then closes and frees itself (the owner's
## ExamplesBrowser_Launcher pattern). As an exe: hides itself, goes in front and quits when the last window closes.
## Built from the owner's pattern (28 Nov) + Renameable_Game_Player_Launcher's name rule (30 Nov).
## Every start is logged to LIB_LLMIN/LIB_DEV/launcher_log.txt when that folder is above it.
######################################################################################

local sSelf       -- the long id of this launcher stack
local sOpened     -- the long id of the stack it opened

-- once in front (exe), every stack's openStack passes through here: act only on the launcher's own first one
on openStack
   if sSelf is empty then
      put the long id of me into sSelf
      send "SL.Go" to me in 10 milliseconds
   end if
   pass openStack
end openStack

command SL.Go
   local tTarget, tWhy
   if SL.IsExe() then hide me
   put SL.Target() into tTarget
   SL.Log "Script_Launcher start: " & tTarget & " | " & the effective filename of me
   if tTarget is empty then
      if SL.IsExe() then
         answer "Script_Launcher: copy this program and rename the copy after a stack beside it" & return & \
               "(ExamplesBrowser.exe opens ExamplesBrowser.livecodescript), or give a stack as its first argument."
         quit
      end if
      exit SL.Go   -- in the IDE: just show, so it can be edited and built
   end if
   if char 1 of tTarget is "!" then
      put char 2 to -1 of tTarget into tWhy
      SL.Log "Script_Launcher FAILED: " & tWhy
      answer "Script_Launcher:" && tWhy
      if SL.IsExe() then quit
      exit SL.Go
   end if
   put SL.Open(tTarget) into tWhy
   if tWhy is not empty then
      SL.Log "Script_Launcher FAILED " & tTarget & ": " & tWhy
      answer "Script_Launcher could not open" && tTarget & ":" & return & tWhy
      if SL.IsExe() then quit
      exit SL.Go
   end if
   SL.Log "Script_Launcher opened " & tTarget
   if SL.IsExe() then
      insert the script of me into front   -- its closeStack below hears every window that closes, before the stack can swallow it
      send "SL.QuitIfAlone" to me in 2 seconds   -- a stack that opened no window: nothing to wait for
   else
      send "SL.CloseSelf" to me in 300 milliseconds
   end if
end SL.Go

function SL.IsExe
   return the environment is "standalone application"
end SL.IsExe

-- the file to open, or "!why" when a name was given but nothing matches, or empty when no name
function SL.Target
   local tArg, tName, tErr, tFile
   if SL.IsExe() then
      try
         put $1 into tArg
      catch tErr
         put empty into tArg
      end try
   end if
   replace quote with empty in tArg
   put word 1 to -1 of tArg into tArg
   if tArg is not empty then
      replace "\" with "/" in tArg
      if there is a file tArg then return tArg
      set the itemDel to "/"
      put SL.NameFromProgram(item -1 of tArg) into tName
      if tName is empty then
         put item -1 of tArg into tName
      end if
   else
      put SL.NameFromProgram(the effective filename of me) into tName
   end if
   if tName is empty then return empty
   put SL.FindBeside(SL.Folder(), tName, the effective filename of me) into tFile
   if tFile is empty then return "!nothing named" && tName && "(.livecodescript, .oxtstack, .livecode) beside it in" && SL.Folder()
   return tFile
end SL.Target

-- ".../ExamplesBrowser_Launcher - Copy.exe" -> ExamplesBrowser. Empty for the launcher itself.
function SL.NameFromProgram pPath
   local tName, tKnown, tSuffix
   replace "\" with "/" in pPath
   set the itemDel to "/"
   put item -1 of pPath into tName
   set the itemDel to "."
   put "exe livecode oxtstack livecodescript rev app" into tKnown
   if the number of items of tName > 1 then
      put item -1 of tName into tSuffix
      if tSuffix is among the words of tKnown then
         delete item -1 of tName
      end if
   end if
   put word 1 to -1 of tName into tName
   if tName contains "Script_Launcher" or tName contains "Script Launcher" then return empty
   -- Windows' copies: "Name - Copy", "Name - Copy (2)"
   if offset(" - Copy", tName) > 0 then put char 1 to offset(" - Copy", tName) - 1 of tName into tName
   if tName ends with "_Launcher" then delete char -9 to -1 of tName
   return word 1 to -1 of tName
end SL.NameFromProgram

-- the first of <name>.livecodescript, .oxtstack, .livecode in pFolder that is not the launcher's own file
function SL.FindBeside pFolder, pName, pSelfFile
   local tSuffix, tFile
   replace "\" with "/" in pSelfFile
   repeat for each item tSuffix in "livecodescript,oxtstack,livecode"
      put pFolder & "/" & pName & "." & tSuffix into tFile
      if there is a file tFile and tFile is not pSelfFile then return tFile
   end repeat
   return empty
end SL.FindBeside

-- the folder this launcher (or its exe) is in
function SL.Folder
   local tPath
   put the effective filename of me into tPath
   replace "\" with "/" in tPath
   set the itemDel to "/"
   return item 1 to -2 of tPath
end SL.Folder

-- opens the stack at the launcher's top left; empty when it worked, else why
function SL.Open pFile
   local tErr, tStack, tTopLeft
   put the topLeft of me into tTopLeft
   try
      open stack pFile
      put the long id of stack pFile into tStack
      set the topLeft of tStack to tTopLeft
      show tStack
   catch tErr
      return "error: " & line 1 of tErr
   end try
   if the result is not empty then return the result
   put tStack into sOpened
   return empty
end SL.Open

-- in the IDE: the launcher's work is done; free it (LIB_ALPHA 12b)
command SL.CloseSelf
   set the destroyStack of me to true
   set the destroyWindow of me to true
   close me
end SL.CloseSelf

-- as a frontscript (exe only): any window closing may have been the last one (SL.QuitIfAlone checks for an exe)
on closeStack
   if sSelf is not empty then send "SL.QuitIfAlone" to sSelf in 300 milliseconds
   pass closeStack
end closeStack

command SL.QuitIfAlone
   if not SL.IsExe() then exit SL.QuitIfAlone
   if SL.OtherWindows() is 0 then
      SL.Log "Script_Launcher: last window closed, quitting"
      quit
   end if
end SL.QuitIfAlone

-- how many visible stacks are open besides this launcher
function SL.OtherWindows
   local tStack, tCount
   put 0 into tCount
   repeat for each line tStack in the openStacks
      if the long id of stack tStack is the long id of me then next repeat
      if the visible of stack tStack then add 1 to tCount
   end repeat
   return tCount
end SL.OtherWindows

-- the nearest folder above holding LIB_LLMIN/LIB_DEV gets the log; none (a shipped copy): no log
command SL.Log pText
   local tPath
   put the effective filename of me into tPath
   replace "\" with "/" in tPath
   set the itemDel to "/"
   repeat while the number of items of tPath > 1
      delete item -1 of tPath
      if there is a folder (tPath & "/LIB_LLMIN/LIB_DEV") then
         put the short date && the long time & tab & pText & return after URL ("file:" & tPath & "/LIB_LLMIN/LIB_DEV/launcher_log.txt")
         exit SL.Log
      end if
   end repeat
end SL.Log

on closeStackRequest
   if the long id of this stack is the long id of me then set the destroyStack of me to true
   pass closeStackRequest
end closeStackRequest
