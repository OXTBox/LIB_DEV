script "audit"
######################################################################################
## AUDIT  (LIB_DEV/Audit, 29 December 2026, Claude Opus, from the owner's note)
## Collects facts about this computer for the makers of Vibecode3D, into one text file: audit_<date>.md.
## It sends nothing anywhere: the person saves the file, reads it, and gives it to whom they like.
##
##   Property List   what can be collected        Collect List   what will be collected
##   to the Collect List: double click, Enter, Right arrow, >>      back: double click, Left arrow, <<
##   right mouse button on a list, or its ...  : add a line, take one out, edit its script
##   Collect          runs the scripts of the Collect List, hides the names, asks where to save
##
## THE SCRIPTS  one text file a property, the inside of a function that ends in "return <text>" (README.md):
##   properties/<Property>.txt                                         ours, beside this file
##   Documents/Vibecode3D/Data/Audit/properties/<Property>.txt         the person's own; the same name there wins
## Each is read when Collect is pressed, so a changed file counts at once. helpers.txt goes with every one of them.
## NAMES  the user's name, their folder and the computer's name are hidden once, in the finished text (Audit.Hide),
##        so that a script somebody adds is covered too.
## REMEMBERS  both lists, with LIB_CONFIG: Documents/My Games/Vibecode3D/Config/audit.txt
## NEEDS  LIB_CONFIG and LIB_DATA beside LIB_DEV; without them it works and remembers nothing
######################################################################################

constant kW = 650
constant kH = 560
constant kFirstCollect = "Application Logs"
constant kFirstProperties = "Processor,GPU,RAM,VRAM,Screen Size,Install Path,Data Path,MCP Port,Python Path"
-- what the first Audit came with (29 Dec 2026): settings saved by it do not say which properties they know
constant kKnownAtFirst = "Application Logs,Processor,GPU,RAM,VRAM,Screen Size,Install Path,Data Path,MCP Port"
constant kBg = "15,9,21"
constant kPanel = "34,34,42"
constant kText = "220,220,224"
constant kDim = "150,150,164"
constant kAccent = "64,224,255"
constant kBorder = "70,70,86"

global gVibeKit          -- set by the program that opened this tool: ["exe"] ["projects"] ["name"]

local sUserFolder        -- Audit.UseFolder (tests), else empty
local sPopupFor          -- the list the menu was opened on
local sSaved             -- the last file saved
local sBuilt

-------------------------------------------------------------------- opening and closing

on preOpenStack
   if the short name of the owner of the target is not the short name of me then pass preOpenStack
   set the title of me to "Audit | facts about this computer, in a file you save"
   set the resizable of me to false
   set the backgroundColor of me to kBg
   set the rect of me to 200, 32, 200 + kW, 32 + kH
   Audit.UseLib "LIB_CONFIG/livecode/lib_config.livecodescript"
   Audit.UseLib "LIB_DATA/livecode/lib_data.livecodescript"
   if sBuilt is not true then Audit.Build
   put true into sBuilt
   Audit.LoadLists
end preOpenStack

on openStack
   focus on field "Property List" of card "Audit" of me
   pass openStack
end openStack

on closeStackRequest
   set the destroyStack of me to true
   close stack (the mainStack of me)
end closeStackRequest

command Audit.UseLib pFile
   local tPath, tErr
   put Audit.Projects() & "/" & pFile into tPath
   if there is not a file tPath then exit Audit.UseLib
   try
      start using stack tPath
   catch tErr
      Audit.Say "Could not use" && pFile
   end try
end Audit.UseLib

-- the folder this file is in
function Audit.Folder
   local tF
   put the effective filename of me into tF
   set the itemDelimiter to "/"
   return item 1 to -2 of tF
end Audit.Folder

function Audit.Projects
   local tF
   put Audit.Folder() into tF
   set the itemDelimiter to "/"
   return item 1 to -3 of tF
end Audit.Projects

-------------------------------------------------------------------- the window

-- colour the template before every create (the owner's rule)
command Audit.Field pName, pRect, pText, pList
   reset the templateField
   set the textFont of the templateField to "Arial"
   set the textSize of the templateField to 13
   set the threeD of the templateField to false
   set the lockText of the templateField to true
   set the foregroundColor of the templateField to kText
   set the backgroundColor of the templateField to "22,22,28"
   set the borderColor of the templateField to kBorder
   set the hiliteColor of the templateField to kAccent
   set the opaque of the templateField to (pList is true)
   set the showBorder of the templateField to (pList is true)
   set the traversalOn of the templateField to (pList is true)
   set the listBehavior of the templateField to (pList is true)
   set the dontWrap of the templateField to (pList is true)
   if pList is true then
      set the textSize of the templateField to 14
      set the margins of the templateField to "8,8,4,2"
   end if
   create field pName
   set the rect of it to pRect
   set the text of field pName to pText
   reset the templateField
end Audit.Field

-- no tooltips: with one, the next click was lost in the real program (29 Dec; seen with posted clicks, not tried with a real mouse)
command Audit.Button pName, pLabel, pRect
   reset the templateButton
   set the style of the templateButton to "rectangle"
   set the threeD of the templateButton to false
   set the opaque of the templateButton to true
   set the showBorder of the templateButton to true
   set the borderColor of the templateButton to kBorder
   set the backgroundColor of the templateButton to kPanel
   set the foregroundColor of the templateButton to kText
   set the hiliteColor of the templateButton to "60,100,160"
   set the textFont of the templateButton to "Arial"
   set the textSize of the templateButton to 14
   set the traversalOn of the templateButton to false       -- Tab goes between the two lists only
   create button pName
   set the rect of it to pRect
   set the label of button pName to pLabel
   reset the templateButton
end Audit.Button

-- the ... of a list: a filled graphic (an unfilled one gets no click); its menu is made when it is wanted
command Audit.Dots pName, pRect
   reset the templateGraphic
   set the style of the templateGraphic to "rectangle"
   set the opaque of the templateGraphic to true
   set the backgroundColor of the templateGraphic to kBg
   set the foregroundColor of the templateGraphic to "255,255,255"
   set the borderColor of the templateGraphic to kBg
   set the lineSize of the templateGraphic to 0
   set the textFont of the templateGraphic to "Arial"
   set the textSize of the templateGraphic to 18
   set the textStyle of the templateGraphic to "bold"
   create graphic pName
   set the rect of it to pRect
   set the label of graphic pName to "..."
   set the showName of graphic pName to true
   reset the templateGraphic
end Audit.Dots

command Audit.Build
   local tWas
   put the short name of this stack into tWas
   set the defaultStack to the short name of me
   lock screen
   lock messages
   set the name of card 1 of me to "Audit"
   Audit.Field "Heading", "20,12,630,44", "AUDIT"
   set the textSize of field "Heading" to 20
   set the foregroundColor of field "Heading" to kAccent
   Audit.Field "About", "20,44,630,120", Audit.AboutText()
   Audit.Field "Label Property List", "20,124,230,148", "Property List"
   Audit.Field "Label Collect List", "375,124,585,148", "Collect List"
   Audit.Dots "Dots Property List", "235,122,275,146"
   Audit.Dots "Dots Collect List", "590,122,630,146"
   Audit.Field "Property List", "20,150,275,400", empty, true
   Audit.Field "Collect List", "375,150,630,400", empty, true
   Audit.Button "To Collect", ">>", "290,220,360,256"
   Audit.Button "To Properties", "<<", "290,270,360,306"
   Audit.Button "Collect", "Collect", "510,414,630,450"
   set the backgroundColor of button "Collect" to kAccent
   set the foregroundColor of button "Collect" to "0,0,0"
   set the textStyle of button "Collect" to "bold"
   Audit.Button "Show File", "Show the file", "375,414,500,450"
   set the visible of button "Show File" to false
   Audit.Field "Keys", "20,408,365,460", "Move a line: double click, Enter or the arrow keys." & return & \
         "Tab: the other list. Right mouse button or ... : the menu."
   set the foregroundColor of field "Keys" to kDim
   set the textSize of field "Keys" to 12
   Audit.Field "Status", "20,464,630,548", empty
   unlock messages
   unlock screen
   set the defaultStack to tWas
end Audit.Build

function Audit.AboutText
   return "This collects data about this computer, for development purposes: it helps us find out why something goes wrong here." && \
         "Nothing is sent: Collect makes one text file, and you say where it is saved. Your user name and the name of this computer" && \
         "are taken out. Read the file before you give it to anybody."
end Audit.AboutText

command Audit.Say pText
   if there is a field "Status" of card 1 of me then put pText into field "Status" of card 1 of me
end Audit.Say

-------------------------------------------------------------------- the two lists

function Audit.Other pList
   if pList is "Collect List" then return "Property List"
   return "Collect List"
end Audit.Other

function Audit.List pList
   return the text of field pList of card "Audit" of me
end Audit.List

-- pLine: the line to choose after it, none when empty
command Audit.SetList pList, pText, pLine
   filter pText without empty
   set the text of field pList of card "Audit" of me to pText
   if pLine is empty or pText is empty then
      set the hilitedLines of field pList of card "Audit" of me to empty
   else
      set the hilitedLines of field pList of card "Audit" of me to max(1, min(pLine, the number of lines of pText))
   end if
end Audit.SetList

function Audit.Chosen pList
   return line 1 of the hilitedLines of field pList of card "Audit" of me
end Audit.Chosen

-- the chosen line of a list goes to the end of the other one
command Audit.Move pFrom
   local tN, tText, tLine, tTo
   put Audit.Chosen(pFrom) into tN
   put Audit.List(pFrom) into tText
   if tN is empty or tN is 0 or line tN of tText is empty then
      Audit.Say "Choose a line in the" && pFrom && "first."
      exit Audit.Move
   end if
   put Audit.Other(pFrom) into tTo
   put line tN of tText into tLine
   delete line tN of tText
   lock screen
   Audit.SetList pFrom, tText, tN
   put Audit.List(tTo) into tText
   if tText is not empty then put return after tText
   put tLine after tText
   Audit.SetList tTo, tText, the number of lines of tText
   unlock screen
   Audit.Say empty
   Audit.SaveLists
end Audit.Move

command Audit.AddLine pList, pName
   local tText
   put Audit.List(pList) into tText
   if tText is not empty then put return after tText
   put pName after tText
   Audit.SetList pList, tText, the number of lines of tText
   Audit.SaveLists
end Audit.AddLine

-- out of the list only: the script stays, and Add shows it again
command Audit.DeleteLine pList
   local tN, tText, tName
   put Audit.Chosen(pList) into tN
   if tN is empty or tN is 0 then exit Audit.DeleteLine
   put Audit.List(pList) into tText
   put line tN of tText into tName
   delete line tN of tText
   Audit.SetList pList, tText, tN
   Audit.SaveLists
   Audit.Say tName && "is out of the list. Its script is still there: Add brings it back."
end Audit.DeleteLine

command Audit.FirstLists
   Audit.SetList "Property List", replaceText(kFirstProperties, comma, return), 1
   Audit.SetList "Collect List", kFirstCollect, empty
end Audit.FirstLists

-- LIB_CONFIG keeps one line a key: "|" between the names (no file name can hold one), "-" for a list emptied on purpose
command Audit.SaveLists
   local tList, tText, tErr
   repeat for each item tList in "Property List,Collect List"
      put Audit.List(tList) into tText
      replace return with "|" in tText
      if tText is empty then put "-" into tText
      try
         Config.Set "audit", tList, tText
      catch tErr
         -- no LIB_CONFIG, or a folder that cannot be written: the lists hold until the window closes
      end try
   end repeat
   try
      Config.Set "audit", "Known", replaceText(kFirstCollect & comma & kFirstProperties, comma, "|")
   catch tErr
   end try
end Audit.SaveLists

command Audit.LoadLists
   local tList, tText, tErr
   Audit.FirstLists
   repeat for each item tList in "Property List,Collect List"
      put empty into tText
      try
         put Config.Get("audit", tList, empty) into tText
      catch tErr
      end try
      if tText is empty then next repeat
      if tText is "-" then put empty into tText
      replace "|" with return in tText
      Audit.SetList tList, tText, empty
   end repeat
   Audit.AddNew
   Audit.SetList "Property List", Audit.List("Property List"), 1
end Audit.LoadLists

-- a property that came with a newer Vibecode3D than the saved lists goes at the end of the Property List;
-- one the user took out was known when the lists were saved, and stays out
command Audit.AddNew
   local tKnown, tName, tErr, tText
   try
      put Config.Get("audit", "Known", empty) into tKnown
   catch tErr
   end try
   if tKnown is empty then put replaceText(kKnownAtFirst, comma, "|") into tKnown
   replace "|" with return in tKnown
   put Audit.List("Property List") into tText
   repeat for each item tName in kFirstProperties
      if tName is among the lines of tKnown then next repeat
      if tName is among the lines of tText or tName is among the lines of Audit.List("Collect List") then next repeat
      if tText is not empty then put return after tText
      put tName after tText
   end repeat
   Audit.SetList "Property List", tText, empty
end Audit.AddNew

-------------------------------------------------------------------- mouse and keys

-- the list under the message: a list itself, or empty
function Audit.ListOf pTarget
   if pTarget is among the items of "Property List,Collect List" then return pTarget
   return empty
end Audit.ListOf

on mouseUp pButton
   local tName, tList, tLine
   put the short name of the target into tName
   put Audit.ListOf(tName) into tList
   if pButton is 3 then
      if tList is empty then pass mouseUp
      put word 2 of the mouseLine into tLine
      if tLine is a number and line tLine of Audit.List(tList) is not empty then
         set the hilitedLines of field tList of card "Audit" of me to tLine
      end if
      Audit.Menu tList
      exit mouseUp
   end if
   switch tName
      case "To Collect"
         Audit.Move "Property List"
         break
      case "To Properties"
         Audit.Move "Collect List"
         break
      case "Dots Property List"
      case "Dots Collect List"
         Audit.Menu (word 2 to -1 of tName)
         break
      case "Collect"
         Audit.Collect
         break
      case "Show File"
         Audit.ShowInFolder sSaved
         break
      default
         pass mouseUp
   end switch
end mouseUp

-- the second click of a double click; below the last line there is nothing to move
on mouseDoubleUp pButton
   local tList, tLine
   put Audit.ListOf(the short name of the target) into tList
   if tList is empty then
      -- two quick clicks on an arrow button are two moves (on Collect they are one)
      if pButton is not 3 and the short name of the target is among the items of "To Collect,To Properties" then send "mouseUp 1" to the target
      exit mouseDoubleUp
   end if
   if pButton is 3 then exit mouseDoubleUp
   put word 2 of the clickLine into tLine
   if tLine is not a number then exit mouseDoubleUp
   if line tLine of Audit.List(tList) is empty then exit mouseDoubleUp
   set the hilitedLines of field tList of card "Audit" of me to tLine
   Audit.Move tList
end mouseDoubleUp

-- the engine answers for the default stack: in the program that is not always this one
function Audit.Focused
   local tErr, tName
   set the defaultStack to the short name of me
   try
      put the short name of the focusedObject into tName
   catch tErr
   end try
   return Audit.ListOf(tName)
end Audit.Focused

command Audit.GoTo pList
   focus on field pList of card "Audit" of me
   if Audit.Chosen(pList) is among the items of ",0" and Audit.List(pList) is not empty then
      set the hilitedLines of field pList of card "Audit" of me to 1
   end if
end Audit.GoTo

on arrowKey pKey
   if pKey is "right" then
      if Audit.Focused() is not "Collect List" then
         Audit.Move "Property List"
      end if
   else if pKey is "left" then
      if Audit.Focused() is not "Property List" then
         Audit.Move "Collect List"
      end if
   else
      pass arrowKey       -- up and down: the list's own
   end if
end arrowKey

on tabKey
   if Audit.Focused() is "Property List" then
      Audit.GoTo "Collect List"
   else
      Audit.GoTo "Property List"
   end if
end tabKey

command Audit.EnterPressed
   if Audit.Focused() is not "Collect List" then Audit.Move "Property List"
end Audit.EnterPressed

on returnKey
   Audit.EnterPressed
end returnKey

on enterKey
   Audit.EnterPressed
end enterKey

on returnInField
   Audit.EnterPressed
end returnInField

on enterInField
   Audit.EnterPressed
end enterInField

-------------------------------------------------------------------- the menu of a list

-- white in OXT-Beyond, black in LiveCode (owner, 12 Dec 2026)
function Audit.MenuInk
   local tErr
   try
      if the version contains "Beyond" then return "255,255,255"
   catch tErr
   end try
   return "0,0,0"
end Audit.MenuInk

function Audit.MenuText pList
   local tOut, tName, tAny
   repeat for each line tName in Audit.Scripts()
      if tName is among the lines of Audit.List("Property List") then next repeat
      if tName is among the lines of Audit.List("Collect List") then next repeat
      put true into tAny
      put "Add:" && tName & return after tOut
   end repeat
   if tAny is not true then put "(Every script is in a list" & return after tOut
   put "New..." & return & "-" & return after tOut
   if Audit.Chosen(pList) is among the items of ",0" then
      put "(Edit" & return & "(Delete from the list" & return after tOut
   else
      put "Edit" & return & "Delete from the list" & return after tOut
   end if
   return tOut & "-" & return & "Back to the first lists"
end Audit.MenuText

command Audit.Menu pList
   local tWas
   put pList into sPopupFor
   put the short name of this stack into tWas
   set the defaultStack to the short name of me
   if there is not a button "Audit Popup" of card "Audit" of me then
      reset the templateButton
      set the style of the templateButton to "menu"
      set the menuMode of the templateButton to "popup"
      set the visible of the templateButton to false
      set the traversalOn of the templateButton to false
      set the foregroundColor of the templateButton to Audit.MenuInk()
      create button "Audit Popup"
      reset the templateButton
   end if
   set the text of button "Audit Popup" of card "Audit" of me to Audit.MenuText(pList)
   set the foregroundColor of button "Audit Popup" of card "Audit" of me to Audit.MenuInk()
   popup button "Audit Popup" of card "Audit" of me at the mouseLoc
   set the defaultStack to tWas
end Audit.Menu

on menuPick pItem
   if the short name of the target is not "Audit Popup" then pass menuPick
   Audit.Picked sPopupFor, pItem
end menuPick

command Audit.Picked pList, pItem
   if pItem begins with "Add: " then
      Audit.AddLine pList, char 6 to -1 of pItem
      exit Audit.Picked
   end if
   switch pItem
      case "New..."
         ask "What is the new property called? (letters, numbers and spaces)"
         if it is empty or the result is "Cancel" then exit Audit.Picked
         Audit.NewScript pList, it
         break
      case "Delete from the list"
         Audit.DeleteLine pList
         break
      case "Edit"
         Audit.OwnScript line Audit.Chosen(pList) of Audit.List(pList)
         break
      case "Back to the first lists"
         Audit.FirstLists
         Audit.SaveLists
         Audit.Say "The lists are as they were at first. Scripts you made are still there: Add."
         break
   end switch
end Audit.Picked

-------------------------------------------------------------------- the script files

-- another folder for the person's own scripts (tests); empty = the normal one
command Audit.UseFolder pFolder
   put pFolder into sUserFolder
end Audit.UseFolder

function Audit.UserFolder
   local tDocs
   if sUserFolder is not empty then return sUserFolder
   put specialFolderPath("documents") into tDocs
   if tDocs is empty then put $HOME into tDocs
   return tDocs & "/Vibecode3D/Data/Audit/properties"
end Audit.UserFolder

-- every property there is a script for, one a line
function Audit.Scripts
   local tFolder, tFile, tOut, tName
   repeat for each line tFolder in Audit.Folder() & "/properties" & return & Audit.UserFolder()
      if there is not a folder tFolder then next repeat
      repeat for each line tFile in files(tFolder)
         if not (tFile ends with ".txt") then next repeat
         put char 1 to -5 of tFile into tName
         if tName is not among the lines of tOut then put tName & return after tOut
      end repeat
   end repeat
   sort lines of tOut
   return tOut
end Audit.Scripts

-- the file of a property: the person's own first; empty when there is none
function Audit.ScriptFile pName
   local tFile
   if pName contains "/" or pName contains "\" or pName contains ".." then return empty
   put Audit.UserFolder() & "/" & pName & ".txt" into tFile
   if there is a file tFile then return tFile
   put Audit.Folder() & "/properties/" & pName & ".txt" into tFile
   if there is a file tFile then return tFile
   return empty
end Audit.ScriptFile

function Audit.Read pFile
   local tText
   if pFile is empty then return empty
   if there is not a file pFile then return empty
   put textDecode(url ("binfile:" & pFile), "UTF-8") into tText
   replace numToChar(13) & numToChar(10) with return in tText
   replace numToChar(13) with return in tText
   return tText
end Audit.Read

-- empty when it went well, else why not
function Audit.Write pFile, pText
   local tErr, tWhy
   try
      put textEncode(pText, "UTF-8") into url ("binfile:" & pFile)
      put the result into tWhy
   catch tErr
      put line 1 of tErr into tWhy
   end try
   if tWhy is empty and there is not a file pFile then put "the file is not there" into tWhy
   return tWhy
end Audit.Write

command Audit.MakeFolder pFolder
   local tPart, tPath
   set the itemDelimiter to "/"
   repeat for each item tPart in pFolder
      put tPart & "/" after tPath
      if tPart is empty or tPart ends with ":" then next repeat
      if there is not a folder tPath then create folder (char 1 to -2 of tPath)
   end repeat
end Audit.MakeFolder

command Audit.NewScript pList, pName
   local tFile, tWhy
   put word 1 to -1 of pName into pName
   if pName is empty or not matchText(pName, "^[A-Za-z0-9][A-Za-z0-9 _-]*$") then
      Audit.Say "A name can have letters, numbers and spaces."
      exit Audit.NewScript
   end if
   if Audit.ScriptFile(pName) is not empty then
      Audit.Say "There is a" && quote & pName & quote && "already. Add it from the menu, or choose its line and use Edit."
      exit Audit.NewScript
   end if
   Audit.MakeFolder Audit.UserFolder()
   put Audit.UserFolder() & "/" & pName & ".txt" into tFile
   put Audit.Write(tFile, Audit.Read(Audit.Folder() & "/new_property.txt")) into tWhy
   if tWhy is not empty then
      Audit.Say "Could not make the script:" && tWhy
      exit Audit.NewScript
   end if
   Audit.AddLine pList, pName
   Audit.Say quote & pName & quote && "is in the list. Its script says nothing yet: Edit, in the same menu, opens it."
end Audit.NewScript

-- Edit: opens the script in the text editor of this computer. One of ours is copied to Documents first: that copy may be changed, and it wins
command Audit.OwnScript pName
   local tFile, tFrom, tWhy
   if pName is empty then exit Audit.OwnScript
   put Audit.UserFolder() & "/" & pName & ".txt" into tFile
   if there is not a file tFile then
      put Audit.ScriptFile(pName) into tFrom
      if tFrom is empty then
         Audit.Say "There is no script called" && quote & pName & quote & "."
         exit Audit.OwnScript
      end if
      Audit.MakeFolder Audit.UserFolder()
      put Audit.Write(tFile, Audit.Read(tFrom)) into tWhy
      if tWhy is not empty then
         Audit.Say "Could not copy the script:" && tWhy
         exit Audit.OwnScript
      end if
   end if
   Audit.Say "Open in your text editor. Save it there, and the next Collect uses it:" & return & Audit.Native(tFile)
   Audit.OpenText tFile
end Audit.OwnScript

function Audit.Native pPath
   if the platform is "Win32" then replace "/" with "\" in pPath
   return pPath
end Audit.Native

-- the program this computer opens .txt files with; Notepad when there is none
command Audit.OpenText pFile
   local tErr, tWhy
   if the platform is not "Win32" then exit Audit.OpenText
   try
      launch document Audit.Native(pFile)
      put the result into tWhy
      if tWhy is not empty then open process ("notepad.exe" && quote & Audit.Native(pFile) & quote) for neither
   catch tErr
      Audit.Say "Could not open it. It is here:" && Audit.Native(pFile)
   end try
end Audit.OpenText

command Audit.ShowInFolder pFile
   local tErr
   if pFile is empty or the platform is not "Win32" then exit Audit.ShowInFolder
   try
      open process ("explorer.exe /select," & quote & Audit.Native(pFile) & quote) for neither
   catch tErr
      Audit.Say "It is here:" && Audit.Native(pFile)
   end try
end Audit.ShowInFolder

-------------------------------------------------------------------- collecting

-- the text of one property. Its script gets a hidden stack of its own, thrown away after: a bad one stops nobody else
function Audit.Run pName
   local tFile, tScript, tWas, tWhy, tText, tErr, tLine
   put Audit.ScriptFile(pName) into tFile
   if tFile is empty then return "could not be collected: there is no script of that name"
   put "global gVibeKit" & return & "function Audit.Property" & return & Audit.Read(tFile) & return & \
         "end Audit.Property" & return & Audit.Read(Audit.Folder() & "/helpers.txt") into tScript
   put the short name of this stack into tWas
   lock messages
   if there is a stack "audit_run" then delete stack "audit_run"
   create invisible stack "audit_run"
   set the destroyStack of stack "audit_run" to true
   set the script of stack "audit_run" to tScript
   put the result into tWhy
   unlock messages
   if tWhy is empty then
      try
         put value("Audit.Property()", stack "audit_run") into tText
      catch tErr
         put line 1 of tErr into tWhy
         if item 1 of tWhy is a number then
            put item 2 of tWhy into tLine
            put "it stopped with error" && item 1 of tWhy into tWhy
         else
            put "it stopped:" && tWhy into tWhy      -- thrown by the script, in its own words
         end if
      end try
   else
      put item 2 of tWhy into tLine
      put "its script does not compile, error" && item 1 of tWhy into tWhy
   end if
   lock messages
   if there is a stack "audit_run" then delete stack "audit_run"
   unlock messages
   if there is a stack tWas then set the defaultStack to tWas
   if tWhy is not empty then
      if tLine is a number and tLine > 2 then put ", line" && tLine - 2 after tWhy
      return "could not be collected:" && tWhy
   end if
   repeat while char -1 of tText is return
      delete char -1 of tText
   end repeat
   if tText is empty then return "nothing found"
   return tText
end Audit.Run

function Audit.Version
   local tExe, tLine
   put gVibeKit["exe"] into tExe
   if tExe is empty then return "not opened by the program"
   set the itemDelimiter to "/"
   replace "\" with "/" in tExe
   repeat for each line tLine in Audit.Read(item 1 to -2 of tExe & "/CHANGES.txt")
      if word 1 of tLine is "Version" then return word 2 to -1 of tLine
   end repeat
   return "not known"
end Audit.Version

function Audit.Today
   local tD
   put the seconds into tD
   convert tD to dateItems
   return item 1 of tD & "-" & format("%02d", item 2 of tD) & "-" & format("%02d", item 3 of tD)
end Audit.Today

function Audit.Report
   local tOut, tName, tD
   put the seconds into tD
   convert tD to dateItems
   put "# Audit" & return & return & \
         "- Date:" && Audit.Today() && format("%02d:%02d", item 4 of tD, item 5 of tD) & return & \
         "- Vibecode3D:" && Audit.Version() & return & \
         "- System:" && the platform && the systemVersion & return into tOut
   repeat for each line tName in Audit.List("Collect List")
      put return & "## " & tName & return & return & Audit.Run(tName) & return after tOut
   end repeat
   return Audit.Hide(tOut)
end Audit.Report

command Audit.Collect
   local tText, tFolder, tErr
   if Audit.List("Collect List") is empty then
      Audit.Say "The Collect List is empty: put something in it first."
      exit Audit.Collect
   end if
   set the visible of button "Show File" of card "Audit" of me to false
   set the cursor to watch
   Audit.Say "Collecting. This can take up to a minute on a slow computer..."
   wait 50 milliseconds with messages       -- the line is drawn before the work starts
   try
      put Audit.Report() into tText
   catch tErr
      Audit.Say "Could not make the report:" && line 1 of tErr
      exit Audit.Collect
   end try
   set the cursor to arrow
   Audit.Say "Collected. Choose where to save it."
   put specialFolderPath("documents") into tFolder
   ask file "Save the audit as:" with (tFolder & "/audit_" & Audit.Today() & ".md")
   Audit.Save tText, it
end Audit.Collect

-- an empty path = cancelled: nothing is written
command Audit.Save pText, pFile
   local tWhy
   if pFile is empty then
      Audit.Say "Not saved: nothing was written."
      exit Audit.Save
   end if
   set the itemDelimiter to "/"
   if not (item -1 of pFile contains ".") then put ".md" after pFile
   put Audit.Write(pFile, pText) into tWhy
   if tWhy is not empty then
      Audit.Say "Could not save it there:" && tWhy & return & "Press Collect again and choose another folder."
      exit Audit.Save
   end if
   put pFile into sSaved
   set the visible of button "Show File" of card "Audit" of me to (the platform is "Win32")
   Audit.Say "Saved:" && Audit.Native(pFile) & return & "It is plain text: read it before you give it to anybody."
end Audit.Save

-------------------------------------------------------------------- hiding who this is

-- a name as a pattern: any letters, upper or lower case, and not inside a longer word
function Audit.Pattern pName
   return "(?i)(?<![A-Za-z0-9<])\Q" & pName & "\E(?![A-Za-z0-9])"
end Audit.Pattern

-- what to look for, a line each, the longest first:  what <tab> what to write instead
function Audit.Names
   local tOut, tPath, tPart, tLast, tErr, tSeen, tFinal, tLine
   set the itemDelimiter to "/"
   put $USERPROFILE & return & $HOME into tPath
   try
      if the platform is "Win32" then put return & specialFolderPath(40) after tPath      -- the profile, as Windows itself says it
   catch tErr
   end try
   repeat for each line tPart in tPath
      replace "\" with "/" in tPart
      if tPart ends with "/" then delete char -1 of tPart
      put item -1 of tPart into tLast
      if tLast is not empty then put tLast & tab & "<User>" & return after tOut
      try
         put shortFilePath(tPart) into tPart
         replace "\" with "/" in tPart
         put item -1 of tPart into tLast
         if tLast is not empty then put tLast & tab & "<User>" & return after tOut
      catch tErr
      end try
   end repeat
   put $USERNAME & tab & "<User>" & return & $USER & tab & "<User>" & return & \
         $COMPUTERNAME & tab & "<Computer>" & return & $HOSTNAME & tab & "<Computer>" & return & \
         $USERDOMAIN & tab & "<Computer>" & return after tOut
   set the itemDelimiter to tab
   repeat for each line tLine in tOut
      put word 1 to -1 of item 1 of tLine into tLast
      if tLast is empty or tLast contains ":" then next repeat
      if tLast is among the lines of tSeen then next repeat
      put tLast & return after tSeen
      put tLast & tab & item 2 of tLine & return after tFinal
   end repeat
   sort lines of tFinal descending numeric by the number of chars of item 1 of each
   return tFinal
end Audit.Names

-- the passwords of the AI port. No log of ours holds one; this is for a script somebody adds
function Audit.Secrets
   local tFolder, tFile, tOut, tErr
   put "C:/LIB_MCP" into tFolder
   if there is not a folder tFolder then return empty
   try
      repeat for each line tFile in files(tFolder)
         if tFile begins with "devtoken" then put word 1 of Audit.Read(tFolder & "/" & tFile) & return after tOut
      end repeat
   catch tErr
   end try
   return tOut
end Audit.Secrets

-- done once, on the finished text. Folders first: any folder under Users or home is somebody's name, but Public
function Audit.Hide pText
   local tLine
   repeat for each line tLine in Audit.Secrets()
      if the number of chars of tLine > 7 then replace tLine with "<password>" in pText
   end repeat
   -- our own names, whole, in a path or out of it: before the folder rule, which stops at a character no folder can have
   set the itemDelimiter to tab
   repeat for each line tLine in Audit.Names()
      put replaceText(pText, Audit.Pattern(item 1 of tLine), item 2 of tLine) into pText
   end repeat
   put replaceText(pText, "(?i)(?<=[\\/]Users[\\/])(?!Public\b|Default\b|All Users\b)[^\\/:*?" & quote & "<>|\r\n\t\[\]`]+", "<User>") into pText
   put replaceText(pText, "(?i)(?<=[\\/]home[\\/])[^\\/:*?" & quote & "<>|\r\n\t\[\]`]+", "<User>") into pText
   put replaceText(pText, "(?i)(?<=OneDrive - )[^\\/:*?" & quote & "<>|\r\n\t\[\]`]+", "<Company>") into pText
   return pText
end Audit.Hide
