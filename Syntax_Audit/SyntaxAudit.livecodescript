script "SyntaxAudit"
######################################################################################
## STACK SCRIPT: "SyntaxAudit"  (LIB_DEV/Syntax_Audit, 12 26 2026)
## An editable list of things to audit in the LIB_ARRAY, and a button to get it done.
## Open it with SyntaxAudit_Launcher.livecode, or this file itself.
##   the list          audit_list.txt beside this file:  on | kind | where | what
##   Get It Done       writes the directive to LIB_DEV/Syntax_Audit_<date>.txt, leaves a line for Claude in
##                     LIB_LLMIN/LIB_DEV/TELL_CLAUDE.txt, and starts syntax_audit.py, which counts and puts
##                     the status in the same file (its tables go to LIB_DEV/Syntax_Audit_<date>_data)
##   Copy for Claude   the directive on the clipboard, to paste to any AI
## The counting runs by itself; this window looks for the answer once a second and never waits for it.
######################################################################################

constant kEnd = "==== END OF THE DIRECTIVE ===="
constant kCounting = "STATUS: counting..."
constant kKinds = "language,engine,raylib,python,physics,ask"
constant kPatience = 180

local sRows       -- the list: on or off, tab, kind, tab, where, tab, what
local sNotes      -- the lines of the list file that begin with #
local sPick       -- the number of the chosen line, 0 for none
local sReport     -- the file being waited for
local sSince      -- the seconds when Get It Done was clicked
local sWaiting    -- the id of the pending look

---------------------------------------------------------------- opening and closing
on preOpenStack
   set the title of this stack to "FOR OWNER | Syntax Audit"
   set the resizable of this stack to false
   set the backgroundColor of this stack to "18,20,28"
   set the width of this stack to 1000
   set the height of this stack to 700
   set the topLeft of this stack to 200,32
   if there is not a field "List" of card 1 of this stack then
      SA.Build
   end if
   SA.LoadList
   SA.ShowList
   SA.ShowLast
end preOpenStack

on closeStackRequest
   SA.StopLooking
   set the destroyStack of me to true
   close stack (the mainStack of me)
end closeStackRequest

---------------------------------------------------------------- the window
command SA.Build
   local tHead
   lock screen
   set the name of card 1 of this stack to "Main"
   SA.Label "Heading", "SYNTAX AUDIT", 20, 12, 500, 34, 20
   SA.Label "ListLabel", "What to audit. Click a line to choose it, click ON or off to switch it.", 20, 46, 700, 22, 12
   SA.Field "List", 20, 70, 980, 260, true
   set the tabStops of field "List" to "50,130,390"
   set the listBehavior of field "List" to true

   SA.Label "KindLabel", "Kind", 20, 268, 130, 20, 12
   SA.Label "WhereLabel", "Where (a project folder)", 160, 268, 250, 20, 12
   SA.Label "WhatLabel", "What", 420, 268, 400, 20, 12
   SA.Button "Kind", "language", 20, 290, 150, 318
   SA.Field "Where", 160, 290, 410, 318, false
   SA.Field "What", 420, 290, 980, 318, false

   SA.Button "OnOff", "On / Off", 20, 328, 120, 358
   SA.Button "Change", "Change the line", 130, 328, 270, 358
   SA.Button "AddNew", "Add as a new line", 280, 328, 430, 358
   SA.Button "Remove", "Remove the line", 440, 328, 580, 358
   SA.Button "Copy", "Copy for Claude", 640, 328, 790, 358
   SA.Button "GetItDone", "GET IT DONE", 800, 328, 980, 358
   set the backgroundColor of button "GetItDone" to "255,205,80"
   set the foregroundColor of button "GetItDone" to "0,0,0"

   SA.Label "StatusLabel", "Status", 20, 366, 960, 22, 12
   SA.Field "Status", 20, 390, 980, 650, true
   set the vScrollbar of field "Status" to true
   set the hScrollbar of field "Status" to true
   SA.Button "Tables", "Open the tables", 20, 660, 160, 690
   SA.Button "About", "About", 880, 660, 980, 690

   -- the real menu stays hidden; the button Kind opens it
   reset the templateButton
   set the style of the templateButton to "menu"
   set the menuMode of the templateButton to "popup"
   set the backgroundColor of the templateButton to "52,62,88"
   set the foregroundColor of the templateButton to "245,247,252"
   set the visible of the templateButton to false
   create button "KindMenu"
   put replaceText(kKinds, comma, return) into button "KindMenu"

   create card "About"
   go card "About"
   SA.Label "AboutHeading", "ABOUT SYNTAX AUDIT", 20, 12, 700, 34, 20
   SA.Field "AboutText", 20, 60, 980, 640, true
   put SA.AboutText() into tHead
   put tHead into field "AboutText"
   SA.Button "Back", "Back", 880, 660, 980, 690
   go card "Main"
   reset the templateButton
   reset the templateField
   unlock screen
end SA.Build

-- a line of plain text on the window
command SA.Label pName, pText, pLeft, pTop, pWide, pHigh, pSize
   reset the templateField
   set the lockText of the templateField to true
   set the traversalOn of the templateField to false
   set the opaque of the templateField to false
   set the showBorder of the templateField to false
   set the threeD of the templateField to false
   set the foregroundColor of the templateField to "215,222,235"
   set the textFont of the templateField to "Arial"
   set the textSize of the templateField to pSize
   set the rect of the templateField to pLeft, pTop, pLeft + pWide, pTop + pHigh
   create field pName
   put pText into field pName
end SA.Label

command SA.Field pName, pLeft, pTop, pRight, pBottom, pLocked
   reset the templateField
   set the lockText of the templateField to pLocked
   set the traversalOn of the templateField to not pLocked
   set the opaque of the templateField to true
   set the threeD of the templateField to false
   set the showBorder of the templateField to true
   set the borderColor of the templateField to "90,100,125"
   set the backgroundColor of the templateField to "30,34,46"
   set the foregroundColor of the templateField to "240,243,250"
   set the hiliteColor of the templateField to "70,105,170"
   set the textFont of the templateField to "Consolas"
   set the textSize of the templateField to 13
   set the dontWrap of the templateField to true
   set the rect of the templateField to pLeft, pTop, pRight, pBottom
   create field pName
end SA.Field

command SA.Button pName, pText, pLeft, pTop, pRight, pBottom
   reset the templateButton
   set the style of the templateButton to "rectangle"
   set the opaque of the templateButton to true
   set the threeD of the templateButton to false
   set the showBorder of the templateButton to true
   set the borderColor of the templateButton to "110,125,155"
   set the backgroundColor of the templateButton to "52,62,88"
   set the foregroundColor of the templateButton to "245,247,252"
   set the textFont of the templateButton to "Arial"
   set the textSize of the templateButton to 13
   set the label of the templateButton to pText
   set the rect of the templateButton to pLeft, pTop, pRight, pBottom
   create button pName
end SA.Button

function SA.AboutText
   local tText
   put "Counts what the LIB_ARRAY is written with: xTalk words, Vibecode3D calls, raylib calls," & return into tText
   put "how each runs in plain Python, and what a physics engine would replace in the games." & return & return after tText
   put "The kinds of line:" & return after tText
   put "  language   count the words used by the scripts of one project (THE REST = all the others)" & return after tText
   put "  engine     the Vibecode3D functions and commands, written and used" & return after tText
   put "  raylib     the raylib functions, used and never used" & return after tText
   put "  python     the same in plain Python, and the library it takes" & return after tText
   put "  physics    what a 2D or 3D physics engine would replace" & return after tText
   put "  ask        a question in your own words, for Claude: nothing is counted for it" & return & return after tText
   put "GET IT DONE writes the directive to LIB_DEV/Syntax_Audit_<date>.txt, leaves a line for Claude," & return after tText
   put "and starts the count (about 10 seconds). The status comes back here and in the same file." & return after tText
   put "The tables go to LIB_DEV/Syntax_Audit_<date>_data: open them in any spreadsheet." & return & return after tText
   put "Claude reads the line at the start of the next session. To ask right away: Copy for Claude, and paste." & return & return after tText
   put "The list: LIB_DEV/Syntax_Audit/audit_list.txt     The counting: syntax_audit.py beside it" after tText
   return tText
end SA.AboutText

---------------------------------------------------------------- the mouse
on mouseUp
   switch the short name of the target
      case "List"
         SA.ClickLine
         break
      case "Kind"
         popup button "KindMenu"
         break
      case "OnOff"
         SA.Switch sPick
         break
      case "Change"
         SA.Change
         break
      case "AddNew"
         SA.AddNew
         break
      case "Remove"
         SA.Remove
         break
      case "Copy"
         SA.Copy
         break
      case "GetItDone"
         SA.GetItDone
         break
      case "Tables"
         SA.OpenTables
         break
      case "About"
         go card "About"
         break
      case "Back"
         go card "Main"
         break
      default
         pass mouseUp
   end switch
end mouseUp

on menuPick pItem
   if the short name of the target is "KindMenu" then
      set the label of button "Kind" to pItem
   else
      pass menuPick
   end if
end menuPick

command SA.ClickLine
   local tLine, tLeft
   put word 2 of the clickLine into tLine
   if tLine is not a number then
      exit SA.ClickLine
   end if
   put the clickH - the left of field "List" into tLeft
   SA.Choose tLine
   if tLeft < 50 then
      SA.Switch tLine
   end if
end SA.ClickLine

---------------------------------------------------------------- the list
command SA.LoadList
   local tLine, tRow
   put empty into sRows
   put empty into sNotes
   put 0 into sPick
   repeat for each line tLine in SA.Read(SA.Here() & "/audit_list.txt")
      if word 1 to -1 of tLine is empty then
         next repeat
      end if
      if char 1 of tLine is "#" then
         put tLine & return after sNotes
         next repeat
      end if
      put SA.RowOf(tLine) into tRow
      put tRow & return after sRows
   end repeat
   delete the last char of sRows
end SA.LoadList

-- "on | language | LIB_GAMES | every game" -> the four parts with tabs between
function SA.RowOf pLine
   local tRow, tAt
   set the itemDelimiter to "|"
   repeat with tAt = 1 to 4
      put word 1 to -1 of item tAt of pLine into item tAt of tRow
   end repeat
   replace "|" with tab in tRow
   return tRow
end SA.RowOf

command SA.SaveList
   local tLine, tText
   put sNotes into tText
   repeat for each line tLine in sRows
      replace tab with " | " in tLine
      put tLine & return after tText
   end repeat
   SA.Write SA.Here() & "/audit_list.txt", tText
end SA.SaveList

command SA.ShowList
   local tLine, tText
   set the itemDelimiter to tab
   repeat for each line tLine in sRows
      if item 1 of tLine is "on" then
         put "ON" into item 1 of tLine
      else
         put "off" into item 1 of tLine
      end if
      put tLine & return after tText
   end repeat
   delete the last char of tText
   put tText into field "List" of card "Main" of this stack
   if sPick > 0 then
      set the hilitedLines of field "List" of card "Main" of this stack to sPick
   end if
end SA.ShowList

command SA.Choose pLine
   local tRow
   if pLine < 1 or pLine > the number of lines of sRows then
      exit SA.Choose
   end if
   put pLine into sPick
   put line pLine of sRows into tRow
   set the itemDelimiter to tab
   set the label of button "Kind" of card "Main" of this stack to item 2 of tRow
   put item 3 of tRow into field "Where" of card "Main" of this stack
   put item 4 of tRow into field "What" of card "Main" of this stack
   set the hilitedLines of field "List" of card "Main" of this stack to pLine
end SA.Choose

command SA.Switch pLine
   set the itemDelimiter to tab
   if pLine is empty or pLine < 1 then
      SA.Say "Choose a line first."
      exit SA.Switch
   end if
   if item 1 of line pLine of sRows is "on" then
      put "off" into item 1 of line pLine of sRows
   else
      put "on" into item 1 of line pLine of sRows
   end if
   SA.SaveList
   SA.ShowList
end SA.Switch

-- the three boxes as one line; empty, with a word to the owner, when something is missing
function SA.FromBoxes pSwitch
   local tWhere, tWhat
   put SA.Clean(field "Where" of card "Main" of this stack) into tWhere
   put SA.Clean(field "What" of card "Main" of this stack) into tWhat
   if tWhere is empty then
      SA.Say "Fill in Where: a project folder like LIB_GAMES, or THE REST."
      return empty
   end if
   if tWhat is empty then
      put "-" into tWhat
   end if
   return pSwitch & tab & the label of button "Kind" of card "Main" of this stack & tab & tWhere & tab & tWhat
end SA.FromBoxes

-- one line, without the signs the list file uses itself
function SA.Clean pText
   replace return with space in pText
   replace tab with space in pText
   replace "|" with "/" in pText
   return word 1 to -1 of pText
end SA.Clean

command SA.Change
   local tRow
   if sPick < 1 then
      SA.Say "Choose a line first."
      exit SA.Change
   end if
   set the itemDelimiter to tab
   put SA.FromBoxes(item 1 of line sPick of sRows) into tRow
   if tRow is empty then
      exit SA.Change
   end if
   put tRow into line sPick of sRows
   SA.SaveList
   SA.ShowList
   SA.Say "Line changed."
end SA.Change

command SA.AddNew
   local tRow
   put SA.FromBoxes("on") into tRow
   if tRow is empty then
      exit SA.AddNew
   end if
   if sRows is not empty then
      put return after sRows
   end if
   put tRow after sRows
   put the number of lines of sRows into sPick
   SA.SaveList
   SA.ShowList
   SA.Say "Line added."
end SA.AddNew

command SA.Remove
   if sPick < 1 then
      SA.Say "Choose a line first."
      exit SA.Remove
   end if
   delete line sPick of sRows
   put 0 into sPick
   SA.SaveList
   SA.ShowList
   SA.Say "Line removed. Add as a new line puts it back: its words are still in the boxes."
end SA.Remove

---------------------------------------------------------------- get it done
command SA.GetItDone
   local tFile, tErr
   if SA.Directive() is empty then
      SA.Say "Nothing is ON: switch a line on first."
      exit SA.GetItDone
   end if
   SA.StopLooking
   SA.SaveList
   put SA.ReportFile() into tFile
   SA.Write tFile, SA.Directive() & return & kEnd & return & return & kCounting & return
   if there is not a file tFile then
      SA.Say "The report could not be written:" && tFile
      exit SA.GetItDone
   end if
   SA.TellClaude
   put tFile into sReport
   put the seconds into sSince
   put SA.Directive() into field "Status" of card "Main" of this stack
   try
      set the hideConsoleWindows to true
      open process SA.Command() for neither
   catch tErr
      SA.Say "The directive is saved for Claude. The count did not start:" && line 1 of tErr
      exit SA.GetItDone
   end try
   SA.Say "Directive saved. Counting..."
   SA.LookLater
end SA.GetItDone

-- the same words syntax_audit.py writes when it is run without this stack
function SA.Directive
   local tLine, tList, tText
   set the itemDelimiter to tab
   repeat for each line tLine in sRows
      if item 1 of tLine is "on" then
         put "  - " & item 2 of tLine & ": " & item 3 of tLine & " (" & item 4 of tLine & ")" & return after tList
      end if
   end repeat
   if tList is empty then
      return empty
   end if
   put "DIRECTIVE: SYNTAX AUDIT, " & SA.Today() & return into tText
   put "For: Claude (or another AI working on the LIB_ARRAY)" & return & return after tText
   put "Audit these:" & return & tList after tText
   put "Do:" & return after tText
   put "  1. Run  python3 -I LIB_DEV/Syntax_Audit/syntax_audit.py  (the button has already run it if there are results below)." & return after tText
   put "  2. Look at every line that says TO LOOK AT and put it right: a new game goes into physics_table.txt after reading its script," & return after tText
   put "     a new xTalk word into py_equivalents.txt. Then run it again." & return after tText
   put "  3. A line of the kind " & quote & "ask" & quote & " is a question in words: answer it under the results, in this file." & return after tText
   put "  4. Tell the owner the status in plain words." & return after tText
   return tText
end SA.Directive

-- Windows runs the count inside Ubuntu, as the Priority Tube does
function SA.Command
   local tPath, tStart
   put SA.Here() & "/syntax_audit.py" into tPath
   put "python3 -I " into tStart
   if tPath begins with "//wsl$/Ubuntu/" or tPath begins with "//wsl.localhost/Ubuntu/" then
      set the itemDelimiter to "/"
      put "/" & item 5 to -1 of tPath into tPath
      put "wsl.exe python3 -I " into tStart
   end if
   return tStart & quote & tPath & quote && "--date" && SA.Today()
end SA.Command

command SA.TellClaude
   local tFile, tText
   set the itemDelimiter to "/"
   put item 1 to -3 of SA.Here() & "/LIB_LLMIN/LIB_DEV" into tFile
   if there is not a folder tFile then
      exit SA.TellClaude
   end if
   put "/TELL_CLAUDE.txt" after tFile
   put SA.Read(tFile) into tText
   if tText is not empty and the last char of tText is not return then
      put return after tText
   end if
   put the short date && the long time & tab & "tell" & tab & "Syntax Audit: LIB_DEV/Syntax_Audit_" & SA.Today() & ".txt" & return after tText
   SA.Write tFile, tText
end SA.TellClaude

---------------------------------------------------------------- waiting for the answer, without holding anything up
command SA.LookLater
   send "SA.Look" to me in 1 second
   put the result into sWaiting
end SA.LookLater

command SA.StopLooking
   if sWaiting is not empty and sWaiting is among the items of SA.PendingIDs() then
      cancel sWaiting
   end if
   put empty into sWaiting
end SA.StopLooking

function SA.PendingIDs
   local tLine, tIDs
   repeat for each line tLine in the pendingMessages
      put item 1 of tLine & comma after tIDs
   end repeat
   return tIDs
end SA.PendingIDs

command SA.Look
   local tText
   put empty into sWaiting
   put SA.Results(SA.Read(sReport)) into tText
   if tText is not empty and char 1 to (the length of kCounting) of tText is not kCounting then
      SA.ShowResults tText
      exit SA.Look
   end if
   if the seconds - sSince > kPatience then
      SA.Say "No answer after" && kPatience && "seconds. The directive is saved: Claude can run the count."
      exit SA.Look
   end if
   SA.Say "Directive saved. Counting..." && (the seconds - sSince) && "s"
   SA.LookLater
end SA.Look

command SA.ShowResults pText
   put pText into field "Status" of card "Main" of this stack
   if pText contains "Status: FAILED" then
      SA.Say "The count FAILED: see below. The directive is saved for Claude."
   else
      SA.Say "Done." && "Report: " & SA.FileName(sReport)
   end if
end SA.ShowResults

-- what comes after the directive
function SA.Results pText
   local tAt
   put offset(kEnd, pText) into tAt
   if tAt is 0 then
      return empty
   end if
   delete char 1 to (tAt + the length of kEnd - 1) of pText
   repeat while char 1 of pText is return
      delete char 1 of pText
   end repeat
   return pText
end SA.Results

-- at the start: today's report, or the newest one there is
command SA.ShowLast
   local tFiles, tFolder, tText
   set the itemDelimiter to "/"
   put item 1 to -2 of SA.Here() into tFolder
   put files(tFolder) into tFiles
   filter lines of tFiles with "Syntax_Audit_*.txt"
   if tFiles is empty then
      SA.Say "No audit yet."
      exit SA.ShowLast
   end if
   sort lines of tFiles
   put tFolder & "/" & line -1 of tFiles into sReport
   put SA.Results(SA.Read(sReport)) into tText
   put tText into field "Status" of card "Main" of this stack
   SA.Say "The last audit: " & SA.FileName(sReport)
end SA.ShowLast

command SA.OpenTables
   local tFolder
   put sReport into tFolder
   if char -4 to -1 of tFolder is ".txt" then
      delete char -4 to -1 of tFolder
   end if
   put "_data" after tFolder
   if there is not a folder tFolder then
      SA.Say "No tables yet: GET IT DONE makes them."
      exit SA.OpenTables
   end if
   if the platform is "Win32" then
      replace "/" with "\" in tFolder
      open process "explorer.exe" && quote & tFolder & quote for neither
   else
      launch document tFolder
   end if
end SA.OpenTables

command SA.Copy
   local tText
   put SA.Directive() into tText
   if tText is empty then
      SA.Say "Nothing is ON: switch a line on first."
      exit SA.Copy
   end if
   set the clipboardData["text"] to tText
   SA.Say "Copied: paste it to Claude."
end SA.Copy

---------------------------------------------------------------- small things
command SA.Say pText
   put "Status:" && pText into field "StatusLabel" of card "Main" of this stack
end SA.Say

function SA.Today
   local tDate
   put the internet date into tDate
   -- "Sat, 26 Dec 2026 10:20:30 -0500"
   return word 4 of tDate & "-" & SA.Two(itemOffset(word 3 of tDate, "Jan,Feb,Mar,Apr,May,Jun,Jul,Aug,Sep,Oct,Nov,Dec")) & "-" & SA.Two(word 2 of tDate)
end SA.Today

function SA.Two pNumber
   return char -2 to -1 of ("0" & pNumber)
end SA.Two

function SA.Here
   local tPath
   put the effective fileName of this stack into tPath
   replace "\" with "/" in tPath
   set the itemDelimiter to "/"
   return item 1 to -2 of tPath
end SA.Here

function SA.ReportFile
   local tPath
   put SA.Here() into tPath
   set the itemDelimiter to "/"
   return item 1 to -2 of tPath & "/Syntax_Audit_" & SA.Today() & ".txt"
end SA.ReportFile

function SA.FileName pPath
   set the itemDelimiter to "/"
   return item -1 of pPath
end SA.FileName

function SA.Read pPath
   local tText
   if there is not a file pPath then
      return empty
   end if
   put textDecode(URL ("binfile:" & pPath), "UTF-8") into tText
   replace crlf with return in tText
   return tText
end SA.Read

command SA.Write pPath, pText
   put textEncode(pText, "UTF-8") into URL ("binfile:" & pPath)
end SA.Write
