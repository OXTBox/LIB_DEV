-- Priority Tube: what to do, as bubbles in a glass tube; the top is done first.
-- Claude's first order: shortest Claude time first, leaning to fun (fun x0.75, utility x0.85).
-- The owner's order wins: drag a bubble anywhere (dragging selects it), or select one and use the
-- up / down arrows (Shift = to the top / the bottom). A moved bubble is "placed by you"; new bubbles
-- slot in by Claude's rule around it.
-- Data: items.txt beside the stack (tools/tube_items.py: board comments + the Project Map's next steps,
-- with Claude's sizes from claude_sizes.txt). The order: LIB_LLMIN/LIB_DEV/PRIORITY_ORDER.txt.
-- Remove: select a bubble, then Delete (or Backspace, or the panel's "Remove from the tube"): it leaves
-- the tube for good, written to LIB_LLMIN/LIB_DEV/TUBE_REMOVED.txt (Claude does not work on it). U brings
-- back the last one removed.
-- Keys: arrows move the selected bubble, wheel scrolls, Delete removes, U undoes a removal, R reload,
-- T tell Claude, Esc deselect.
-- The stamp (29 Nov): every write of PRIORITY_ORDER.txt starts with "# tube rev N | hash | date time | who";
-- the rev goes up only when the order really changed, the hash is the first 8 hex of the SHA-1 of the order's
-- lines (tools/tube_stamp.py makes the same one). Shown under the tube: "later  rev N  hash". items.txt carries
-- tube_items.py's own stamp line, skipped here. Same rev and hash on both sides = the owner and Claude see one tube.
-- The comment box (31 Dec): "Leave comment..." opens a box inside the tube's own window, over the foot of the
-- panel: Return or Save keeps it, Shift+Return is a new line, Esc or Cancel closes it. Never the engine's "ask"
-- again: its window came without a title beside the tube and locked it (ISSUES 0122; also 0099, 0109).
-- Reloads by itself (x1-01, 26 Nov): every 2 seconds it reads items.txt, PRIORITY_ORDER.txt and
-- TUBE_REMOVED.txt; when one changed from outside (Claude), the tube is built again, scroll kept.
-- Right-click a bubble: its menu (Move to top / Move to bottom / Remove from the tube), then LIB_MENU's
-- ending: "Leave comment..." (a line in LIB_LLMIN/LIB_DEV/BOARD_COMMENTS.txt, board PRIORITY TUBE, target
-- = the bubble's id) and "Explore here..." (Explorer at the bubble's folder or file). LIB_MENU is loaded
-- from ~/projects/LIB_MENU/livecode/lib_menu.livecodescript (two folders above this stack); without it
-- the menu is plain (no ending) and the bar says "Menus need LIB_MENU".

local sIds      -- the ids, top first, one a line
local sItem     -- id -> its items.txt line: id source minutes kind score title detail why
local sPlaced   -- id -> owner | claude
local sTopOf    -- id -> its top in the tube (before scrolling)
local sHOf      -- id -> its height
local sSel      -- the selected id
local sDrag, sGrab, sDragFrom
local sScroll   -- how far the tube is scrolled
local sRemoved  -- the ids taken off the tube (TUBE_REMOVED.txt), one a line
local sMenuId   -- the bubble whose menu is open
local sCmtId    -- the bubble being commented on; empty = the comment box is closed
local sAskAnswer -- checks only: the next comment's text instead of asking
local sSeen     -- the three files as the tube last read or wrote them (ptWatch compares)
local sStamp    -- the stamp of the order as last written: rev, hash, when, who

constant kTop = 44
constant kPanelW = 380
constant kGap = 8

---------------------------------------------------------------- opening and closing
on preOpenStack
   set the title of this stack to "FOR OWNER | Priority Tube"
   dispatch "Users.TitleStack" with the short name of this stack, "Priority Tube"   -- LIB_USERS words it, when in use
   set the resizable of this stack to true
   set the backgroundColor of this stack to "10,10,14"
   set the minWidth of this stack to 760
   set the minHeight of this stack to 480
   ptBuild false, "start"
   ptWatch
end preOpenStack

on closeStackRequest
   ptStopWatch
   set the destroyStack of this stack to true
   close stack (the mainStack of this stack)
end closeStackRequest

on resizeStack
   ptLayout
end resizeStack

function ptFolder
   local tPath
   put the effective fileName of this stack into tPath
   set the itemDelimiter to "/"
   return item 1 to -2 of tPath
end ptFolder

function ptInboxFile pName
   local tPath
   put ptFolder() into tPath
   set the itemDelimiter to "/"
   return item 1 to -3 of tPath & "/LIB_LLMIN/LIB_DEV/" & pName
end ptInboxFile

-- ~/projects as the stack sees it (two folders above the tube's stack)
function ptProjects
   local tPath
   put ptFolder() into tPath
   set the itemDelimiter to "/"
   return item 1 to -3 of tPath
end ptProjects

function ptRead pPath
   if there is not a file pPath then return empty
   return textDecode(URL ("binfile:" & pPath), "UTF-8")
end ptRead

---------------------------------------------------------------- the items and the order
-- pWho: who caused this build, for the stamp: start, claude (files changed), owner (remove, undo, R)
command ptBuild pKeepScroll, pWho
   local tLine, tId, tOrder, tNew, tItems
   put empty into sItem
   put empty into sPlaced
   put empty into sIds
   if pKeepScroll is not true then put empty into sScroll
   put empty into sRemoved
   ptUseMenu
   set the itemDelimiter to tab
   repeat for each line tLine in ptRead(ptInboxFile("TUBE_REMOVED.txt"))
      if char 1 of tLine is "#" or tLine is empty then next repeat
      put item 2 of tLine & return after sRemoved
   end repeat
   put ptRead(ptFolder() & "/items.txt") into tItems
   repeat for each line tLine in tItems
      if tLine is empty or char 1 of tLine is "#" then next repeat   -- tube_items.py's stamp line
      if item 1 of tLine is among the lines of sRemoved then next repeat
      put tLine into sItem[item 1 of tLine]
      put item 1 of tLine & return after tNew -- in Claude's order (items.txt is sorted)
   end repeat
   -- the saved order first, as it was (the owner's word wins), then new bubbles slotted in
   repeat for each line tLine in ptRead(ptInboxFile("PRIORITY_ORDER.txt"))
      if char 1 of tLine is "#" then next repeat
      put item 2 of tLine into tId
      if sItem[tId] is empty or tId is among the lines of tOrder then next repeat
      put tId & return after tOrder
      put item 3 of tLine into sPlaced[tId]
   end repeat
   repeat for each line tId in tNew
      if tId is among the lines of tOrder then next repeat
      put ptSlotIn(tId, tOrder) into tOrder
      put "claude" into sPlaced[tId]
   end repeat
   put tOrder into sIds
   if sSel is not empty and sItem[sSel] is empty then put empty into sSel
   ptMakeControls
   ptLayout
   if pWho is empty then put "claude" into pWho
   ptSaveOrder pWho
end ptBuild

-- a new bubble goes just above the first bubble that Claude would put after it
function ptSlotIn pId, pOrder
   local tScore, i
   put ptItem(pId, 5) into tScore
   repeat with i = 1 to the number of lines of pOrder
      if ptItem(line i of pOrder, 5) > tScore then
         put pId & return before line i of pOrder
         return pOrder
      end if
   end repeat
   return pOrder & pId & return
end ptSlotIn

function ptItem pId, pN
   set the itemDelimiter to tab
   return item pN of sItem[pId]
end ptItem

-- LIB_LLMIN/LIB_DEV/PRIORITY_ORDER.txt: the whole order, top first
command ptSaveOrder pWho
   local tOut, tData, tId, i, tOld, tHash, tRev, tItemsStamp
   repeat for each line tId in sIds
      add 1 to i
      put i & tab & tId & tab & sPlaced[tId] & tab & ptItem(tId, 3) & tab & ptItem(tId, 4) & tab & ptItem(tId, 6) & return after tData
   end repeat
   put ptHash(tData) into tHash
   put ptRead(ptInboxFile("PRIORITY_ORDER.txt")) into tOld
   put ptStampOf(tOld) into sStamp
   -- the same order as on disk: nothing to write, the rev stays
   if sStamp["hash"] is tHash then
      ptShowStamp
      put ptSeenNow() into sSeen
      exit ptSaveOrder
   end if
   put ptStampOf(ptRead(ptFolder() & "/items.txt")) into tItemsStamp
   put max(sStamp["rev"], tItemsStamp["rev"]) + 1 into tRev
   if pWho is empty then put "owner" into pWho
   put tRev into sStamp["rev"]
   put tHash into sStamp["hash"]
   put ptNow() into sStamp["when"]
   put pWho into sStamp["who"]
   put "# tube rev" && tRev && "|" && tHash && "|" && sStamp["when"] && "|" && pWho & return into tOut
   put "# The owner's priority order for Claude: top first. Claude works from the top." & return after tOut
   put "# Made by the Priority Tube (LIB_DEV/PriorityTube); placed by: owner = the owner moved it, claude = Claude's first order." & return after tOut
   put "# rank, id, placed by, Claude minutes, kind, title" & return after tOut
   put tData after tOut
   put textEncode(tOut, "UTF-8") into URL ("binfile:" & ptInboxFile("PRIORITY_ORDER.txt"))
   ptShowStamp
   put ptSeenNow() into sSeen
end ptSaveOrder

-- the first 8 hex digits of the SHA-1 of the lines (UTF-8): tools/tube_stamp.py makes the same
function ptHash pData
   local tHex
   get binaryDecode("H*", sha1Digest(textEncode(pData, "UTF-8")), tHex)
   return char 1 to 8 of tHex
end ptHash

-- a file's stamp line "# tube rev N | hash | when | who" as an array (rev 0 when it has none)
function ptStampOf pText
   local tLine, tA
   put 0 into tA["rev"]
   put empty into tA["hash"]
   put line 1 of pText into tLine
   if word 1 to 3 of tLine is not "# tube rev" and word 1 to 4 of tLine is not "# tube items rev" then return tA
   set the itemDelimiter to "|"
   put word -1 of item 1 of tLine into tA["rev"]
   if tA["rev"] is not an integer then put 0 into tA["rev"]
   put word 1 of item 2 of tLine into tA["hash"]
   put word 1 to -1 of item 3 of tLine into tA["when"]
   put word 1 of item 4 of tLine into tA["who"]
   return tA
end ptStampOf

function ptNow
   local tD
   put the seconds into tD
   convert tD to dateItems
   return format("%04d-%02d-%02d %02d:%02d", item 1 of tD, item 2 of tD, item 3 of tD, item 4 of tD, item 5 of tD)
end ptNow

-- under the tube: "later  rev N  hash"
command ptShowStamp
   if there is a field "TubeBottom" then
      put "later    rev" && sStamp["rev"] && "  " & sStamp["hash"] into field "TubeBottom"
   end if
end ptShowStamp

-- for checks: the stamp as text
function ptStampNow
   return "rev" && sStamp["rev"] && sStamp["hash"] && sStamp["who"]
end ptStampNow

---------------------------------------------------------------- reloading by itself (x1-01)
-- the three files the tube is made from, as one text
function ptSeenNow
   return ptRead(ptFolder() & "/items.txt") & numToCodepoint(1) & ptRead(ptInboxFile("PRIORITY_ORDER.txt")) \
         & numToCodepoint(1) & ptRead(ptInboxFile("TUBE_REMOVED.txt"))
end ptSeenNow

-- every 2 seconds: changed from outside -> build again (not while a bubble is dragged or a button is down)
command ptWatch
   ptStopWatch
   if sDrag is empty and sCmtId is empty and the mouse is up and sSeen is not empty then
      if ptSeenNow() is not sSeen then
         ptBuild true, "claude"
         ptSay "Reloaded: Claude changed the tube (now rev" && sStamp["rev"] & ")"
      end if
   end if
   send "ptWatch" to me in 2 seconds
end ptWatch

command ptStopWatch
   local tLine
   repeat for each line tLine in the pendingMessages
      if item 3 of tLine is "ptWatch" then cancel item 1 of tLine
   end repeat
end ptStopWatch

---------------------------------------------------------------- controls
command ptMakeControls
   local i, tName, tId
   lock screen
   lock messages
   repeat with i = the number of controls of this card down to 1
      put the short name of control i of this card into tName
      if char 1 to 2 of tName is among the items of "G:,B:" or tName is among the items of "Tube,TubeTop,TubeBottom,Bar,Panel" then delete control i of this card
   end repeat
   -- the one popup menu: made once and kept (a popup can't be deleted while its menu is in use)
   if there is not a button "TubeMenu" then
      create button "TubeMenu"
      set the style of button "TubeMenu" to "menu"
      set the menuMode of button "TubeMenu" to "popup"
      set the visible of button "TubeMenu" to false
   end if
   create field "Bar"
   ptStyle "Bar", "22,22,28", "235,235,235"
   set the textSize of field "Bar" to 13
   set the htmlText of field "Bar" to "<p><b>PRIORITY TUBE</b>&nbsp;&nbsp;&nbsp;<font color=" & quote & "#A0A0B4" & quote & ">top = done first | drag a bubble to move it (dragging selects) | up / down arrows move the selected one, Shift = to the top / bottom | wheel scrolls  | Delete removes the selected | U brings it back | R reload | T tell Claude</font></p>"
   create graphic "Tube"
   set the style of graphic "Tube" to "roundrect"
   set the roundRadius of graphic "Tube" to 46
   set the opaque of graphic "Tube" to true
   set the backgroundColor of graphic "Tube" to "16,22,30"
   set the foregroundColor of graphic "Tube" to "130,185,215"
   set the lineSize of graphic "Tube" to 3
   set the antialiased of graphic "Tube" to true
   create field "TubeTop"
   ptStyle "TubeTop", "10,10,14", "130,185,215"
   set the textAlign of field "TubeTop" to "center"
   set the htmlText of field "TubeTop" to "<p><b>DO FIRST</b></p>"
   create field "TubeBottom"
   ptStyle "TubeBottom", "10,10,14", "90,110,130"
   set the textAlign of field "TubeBottom" to "center"
   put "later" into field "TubeBottom"
   repeat for each line tId in sIds
      create graphic ("G:" & tId)
      set the style of graphic ("G:" & tId) to "roundrect"
      set the opaque of graphic ("G:" & tId) to true
      set the antialiased of graphic ("G:" & tId) to true
      create field ("B:" & tId)
      ptStyle "B:" & tId, empty, "255,255,255"
      set the opaque of field ("B:" & tId) to false
      set the textSize of field ("B:" & tId) to 13
   end repeat
   create field "Panel"
   ptStyle "Panel", "18,18,24", "235,235,235"
   set the showBorder of field "Panel" to true
   set the borderColor of field "Panel" to "60,60,72"
   set the borderWidth of field "Panel" to 1
   set the margins of field "Panel" to 12
   set the vScrollbar of field "Panel" to true
   set the textSize of field "Panel" to 13
   unlock messages
   ptFillBubbles
   ptFillPanel
   unlock screen
end ptMakeControls

command ptStyle pName, pFill, pInk
   if pFill is not empty then
      set the opaque of field pName to true
      set the backgroundColor of field pName to pFill
   end if
   set the textColor of field pName to pInk
   set the showBorder of field pName to false
   set the threeD of field pName to false
   set the lockText of field pName to true
   set the traversalOn of field pName to false
   set the dontWrap of field pName to false
   set the vScrollbar of field pName to false
   set the showFocusBorder of field pName to false
   set the margins of field pName to 4
end ptStyle

function ptColour pKind
   switch pKind
      case "utility"
         return "28,135,170"
      case "fun"
         return "196,58,166"
      case "fix"
         return "46,150,78"
      case "plan"
         return "116,96,196"
      case "big"
         return "44,62,160"
      case "note"
         return "78,78,90"
   end switch
   return "36,36,44"
end ptColour

-- a bubble's height: a small one is quick work for Claude, a big one long work
function ptHeight pId
   local tMin
   put ptItem(pId, 3) into tMin
   if tMin is not a number then return 50
   return min(140, 46 + round(16 * ln(1 + tMin / 10) / ln(2)))
end ptHeight

command ptFillBubbles
   local tId, tKind, tMin, tInfo, tH
   repeat for each line tId in sIds
      put ptItem(tId, 4) into tKind
      put ptItem(tId, 3) into tMin
      if tMin is a number then
         put "~" & ptMinutes(tMin) && "of Claude, " & tKind into tInfo
      else
         put "not sized by Claude yet" into tInfo
      end if
      if sPlaced[tId] is "owner" then put tInfo & ", placed by you" into tInfo
      set the backgroundColor of graphic ("G:" & tId) to ptColour(tKind)
      set the htmlText of field ("B:" & tId) to "<p><b>" & ptHtml(ptItem(tId, 6)) & "</b></p><p><font size=11 color=" & quote & "#E6E6F0" & quote & ">" & ptHtml(tInfo) & "</font></p>"
      ptMarkSelected tId
   end repeat
end ptFillBubbles

function ptMinutes pMin
   if pMin is not a number then return "not sized by Claude yet"
   if pMin < 60 then return pMin && "min"
   if pMin mod 60 is 0 then return pMin div 60 && "h"
   return pMin div 60 & "h" & format("%02d", pMin mod 60)
end ptMinutes

command ptMarkSelected pId
   if there is not a graphic ("G:" & pId) then exit ptMarkSelected
   if pId is sSel then
      set the foregroundColor of graphic ("G:" & pId) to "255,255,255"
      set the lineSize of graphic ("G:" & pId) to 4
   else
      set the foregroundColor of graphic ("G:" & pId) to "200,220,235"
      set the lineSize of graphic ("G:" & pId) to 1
   end if
end ptMarkSelected

function ptHtml pText
   replace "&" with "&amp;" in pText
   replace "<" with "&lt;" in pText
   replace ">" with "&gt;" in pText
   return pText
end ptHtml

---------------------------------------------------------------- layout
-- the tube's inside, on screen: left, top, right, bottom
function ptTubeRect
   local tW, tH
   put the width of this card into tW
   put the height of this card into tH
   return 30 & "," & (kTop + 34) & "," & min(tW - kPanelW - 30, 30 + 640) & "," & (tH - 34)
end ptTubeRect

command ptLayout
   local tR, tY, tId, tH
   if there is not a field "Bar" then exit ptLayout
   lock screen
   put ptTubeRect() into tR
   set the rect of field "Bar" to 0, 0, the width of this card, kTop
   set the rect of graphic "Tube" to item 1 of tR - 6, item 2 of tR - 6, item 3 of tR + 6, item 4 of tR + 6
   set the rect of field "TubeTop" to item 1 of tR, kTop + 6, item 3 of tR, item 2 of tR - 8
   set the rect of field "TubeBottom" to item 1 of tR, item 4 of tR + 8, item 3 of tR, the height of this card
   set the rect of field "Panel" to the width of this card - kPanelW, kTop, the width of this card, the height of this card
   put item 2 of tR + 14 into tY
   repeat for each line tId in sIds
      put ptHeight(tId) into tH
      put tY into sTopOf[tId]
      put tH into sHOf[tId]
      add tH + kGap to tY
   end repeat
   put max(0, min(sScroll + 0, tY - item 4 of tR)) into sScroll
   repeat for each line tId in sIds
      if tId is not sDrag then ptPlace tId, sTopOf[tId] - sScroll
   end repeat
   ptCommentLayout
   unlock screen
end ptLayout

-- one bubble at a screen top; hidden outside the tube
command ptPlace pId, pTop
   local tR, tL, tRi, tH, tTextH
   put ptTubeRect() into tR
   put sHOf[pId] into tH
   put item 1 of tR + 10 into tL
   put item 3 of tR - 10 into tRi
   set the roundRadius of graphic ("G:" & pId) to tH
   set the rect of graphic ("G:" & pId) to tL, pTop, tRi, pTop + tH
   set the rect of field ("B:" & pId) to tL + tH div 3, pTop + 4, tRi - tH div 3, pTop + tH - 4
   -- the words in the middle of the bubble
   put min(tH - 8, the formattedHeight of field ("B:" & pId)) into tTextH
   set the rect of field ("B:" & pId) to tL + tH div 3, pTop + (tH - tTextH) div 2, tRi - tH div 3, pTop + (tH - tTextH) div 2 + tTextH
   set the visible of graphic ("G:" & pId) to (pTop + tH > item 2 of tR - 4 and pTop < item 4 of tR + 4) or pId is sDrag
   set the visible of field ("B:" & pId) to the visible of graphic ("G:" & pId)
end ptPlace

---------------------------------------------------------------- the right panel
command ptFillPanel
   local tH, tId
   put sSel into tId
   put "<p><font size=16><b>THE ORDER</b></font></p><p></p>" into tH
   if tId is empty then
      put "<p>The top of the tube is done first.</p><p></p>" after tH
      put "<p><b>Claude's first order:</b> the shortest Claude time first, so the fast things and the utility things get done, leaning to fun (fun counts 3/4 of its time, utility 0.85).</p><p></p>" after tH
      put "<p><b>Your order wins:</b> drag a bubble you want more over the others, time be damned. Dragging selects it; then the up and down arrows move it too (Shift: to the top or the bottom).</p><p></p>" after tH
      put "<p>A bubble's size is Claude's time; its colour is its kind:</p>" after tH
      repeat for each item tId in "utility,fun,fix,plan,big,note"
         put "<p><font bgcolor=" & quote & ptHex(ptColour(tId)) & quote & ">&nbsp;&nbsp;" & tId & "&nbsp;&nbsp;</font></p>" after tH
      end repeat
      put "<p></p><p><font color=" & quote & "#8888A0" & quote & ">" & the number of lines of sIds && "bubbles. The order is saved for Claude in LIB_LLMIN/LIB_DEV/PRIORITY_ORDER.txt at every move.</font></p>" after tH
      put "<p></p><p><b>To take a bubble off the tube for good:</b> select it, then Delete (or its Remove line here). U brings back the last one removed.</p>" after tH
      if sRemoved is not empty then
         put "<p><font color=" & quote & "#8888A0" & quote & ">" & the number of lines of sRemoved && "removed so far (LIB_LLMIN/LIB_DEV/TUBE_REMOVED.txt).</font></p>" after tH
      end if
   else
      put "<p><font size=15><b>" & ptHtml(ptItem(tId, 6)) & "</b></font></p><p></p>" after tH
      put "<p><b>Number</b> " & lineOffset(tId, sIds) && "of" && the number of lines of sIds & "</p>" after tH
      put "<p><b>Claude's time</b> " & ptHtml(ptMinutes(ptItem(tId, 3))) & ", " & ptHtml(ptItem(tId, 4)) & "</p>" after tH
      put "<p><b>Why</b> " & ptHtml(ptItem(tId, 8)) & "</p>" after tH
      put "<p><b>Placed by</b> " & ptPlacedWords(tId) & "</p><p></p>" after tH
      put "<p><b>From</b> " & ptHtml(ptItem(tId, 2)) & "</p>" after tH
      put "<p><font color=" & quote & "#C8C8D8" & quote & ">" & ptHtml(ptItem(tId, 7)) & "</font></p><p></p>" after tH
      put "<p><font color=" & quote & "#8888A0" & quote & ">Up / down arrows move it, Shift to the top / bottom. Esc or a click on the black deselects.</font></p><p></p>" after tH
      put "<p><font color=" & quote & "#FF8C8C" & quote & "><a href=" & quote & "remove" & quote & ">Remove from the tube</a></font><font color=" & quote & "#8888A0" & quote & ">&nbsp;&nbsp;(Delete key; U brings it back)</font></p>" after tH
   end if
   set the htmlText of field "Panel" to tH
end ptFillPanel

function ptPlacedWords pId
   if sPlaced[pId] is "owner" then return "you"
   return "Claude's first order"
end ptPlacedWords

function ptHex pRGB
   return "#" & format("%02X%02X%02X", item 1 of pRGB, item 2 of pRGB, item 3 of pRGB)
end ptHex

---------------------------------------------------------------- moving bubbles
command ptSelect pId
   local tWas
   put sSel into tWas
   put pId into sSel
   if tWas is not empty then ptMarkSelected tWas
   if pId is not empty then ptMarkSelected pId
   ptFillPanel
end ptSelect

-- move a bubble to place pIndex (1 = the top); it is now placed by the owner
command ptMoveTo pId, pIndex
   local tN, tOld
   put lineOffset(pId, sIds) into tOld
   if tOld is 0 then exit ptMoveTo
   delete line tOld of sIds
   put the number of lines of sIds into tN
   put max(1, min(tN + 1, pIndex)) into pIndex
   if pIndex > tN then
      put pId & return after sIds
   else
      put pId & return before line pIndex of sIds
   end if
   if the last char of sIds is not return then put return after sIds
   put "owner" into sPlaced[pId]
   ptSaveOrder "owner"
   ptFillBubbles
   ptFillPanel
   ptLayout
   ptShow pId
end ptMoveTo

-- a dropped bubble: its place is where its middle lands among the others' middles
command ptDrop pId, pMiddleY
   local tIndex, tOther
   put 1 into tIndex
   repeat for each line tOther in sIds
      if tOther is pId then next repeat
      if sTopOf[tOther] - sScroll + sHOf[tOther] / 2 < pMiddleY then add 1 to tIndex
   end repeat
   ptMoveTo pId, tIndex
end ptDrop

-- scroll so the bubble shows
command ptShow pId
   local tR, tTop
   put ptTubeRect() into tR
   put sTopOf[pId] - sScroll into tTop
   if tTop < item 2 of tR then
      subtract item 2 of tR - tTop + 10 from sScroll
   else if tTop + sHOf[pId] > item 4 of tR then
      add tTop + sHOf[pId] - item 4 of tR + 10 to sScroll
   else
      exit ptShow
   end if
   ptLayout
end ptShow

function ptIdOf pName
   if char 1 to 2 of pName is among the items of "G:,B:" then return char 3 to -1 of pName
   return empty
end ptIdOf

on mouseDown pButton
   local tId
   if char 1 to 4 of the short name of the target is "Cmt:" then pass mouseDown
   if pButton is 3 then
      put ptIdOf(the short name of the target) into tId
      if tId is empty then pass mouseDown
      ptSelect tId
      ptPopupMenu tId
      exit mouseDown
   end if
   if pButton is not 1 then pass mouseDown
   put ptIdOf(the short name of the target) into tId
   if tId is empty then
      if the short name of the target is not "Panel" then ptSelect empty
      pass mouseDown
   end if
   ptSelect tId
   put tId into sDrag
   put item 2 of the mouseLoc - the top of graphic ("G:" & tId) into sGrab
   put the mouseLoc into sDragFrom
   set the layer of graphic ("G:" & tId) to top
   set the layer of field ("B:" & tId) to top
end mouseDown

on mouseMove pX, pY
   if sDrag is empty then pass mouseMove
   if the mouse is up then
      put empty into sDrag
      exit mouseMove
   end if
   ptPlace sDrag, pY - sGrab
end mouseMove

on mouseUp pButton
   local tId
   if sDrag is empty and pButton is 1 then
      if the short name of the target is "Cmt:Save" then
         ptCommentSave
         exit mouseUp
      end if
      if the short name of the target is "Cmt:Cancel" then
         ptCommentClose
         exit mouseUp
      end if
   end if
   if sDrag is empty then pass mouseUp
   put sDrag into tId
   put empty into sDrag
   if abs(item 2 of the mouseLoc - item 2 of sDragFrom) < 5 then
      ptLayout
      exit mouseUp
   end if
   ptDrop tId, the top of graphic ("G:" & tId) + sHOf[tId] / 2
end mouseUp

on mouseRelease
   if sDrag is not empty then
      put empty into sDrag
      ptLayout
   end if
end mouseRelease

on arrowKey pDir
   local tAt
   if ptCommentTyping() then pass arrowKey
   if sSel is empty or pDir is not among the items of "up,down" then pass arrowKey
   put lineOffset(sSel, sIds) into tAt
   if the shiftKey is down then
      if pDir is "up" then
         ptMoveTo sSel, 1
      else
         ptMoveTo sSel, the number of lines of sIds
      end if
   else
      if pDir is "up" then
         ptMoveTo sSel, tAt - 1
      else
         ptMoveTo sSel, tAt + 1
      end if
   end if
end arrowKey

on rawKeyDown pKey
   -- the wheel: 65308 down, 65309 up
   if pKey is 65309 then
      subtract 60 from sScroll
      ptLayout
   else if pKey is 65308 then
      add 60 to sScroll
      ptLayout
   else
      pass rawKeyDown
   end if
end rawKeyDown

on keyDown pChar
   if ptCommentTyping() then pass keyDown
   switch pChar
      case "r"
         ptReload
         break
      case "t"
         ptTell
         break
      case "u"
         ptUnremove
         break
      default
         pass keyDown
   end switch
end keyDown

on escapeKey
   if sCmtId is not empty then
      ptCommentClose
      exit escapeKey
   end if
   ptSelect empty
end escapeKey

---------------------------------------------------------------- removing bubbles
-- take a bubble off the tube for good: a line in LIB_LLMIN/LIB_DEV/TUBE_REMOVED.txt
command ptRemove pId
   local tFile, tText, tAt, tNext, tScroll
   if pId is empty or pId is not among the lines of sIds then exit ptRemove
   put lineOffset(pId, sIds) into tAt
   put ptInboxFile("TUBE_REMOVED.txt") into tFile
   put ptRead(tFile) into tText
   if tText is empty then
      put "# Bubbles the owner took off the Priority Tube: Claude does not work on them. U in the tube brings back the last." & return into tText
      put "# date time, id, title" & return after tText
   end if
   if the last char of tText is not return then put return after tText
   put the short date && the long time & tab & pId & tab & ptItem(pId, 6) & return after tText
   put textEncode(tText, "UTF-8") into URL ("binfile:" & tFile)
   put sScroll into tScroll
   ptBuild false, "owner"
   put tScroll into sScroll
   -- the bubble that took its place is selected, so Delete can go on down the tube
   put line min(tAt, the number of lines of sIds) of sIds into tNext
   ptSelect tNext
   ptLayout
   set the htmlText of field "Bar" to "<p><b>PRIORITY TUBE</b>&nbsp;&nbsp;&nbsp;<font color=" & quote & "#FFE88C" & quote & ">Removed:" && ptHtml(ptRemovedTitle(pId)) & "&nbsp;&nbsp;&nbsp;U brings it back</font></p>"
end ptRemove

-- bring back the last bubble removed (it slots in again by Claude's rule)
command ptUnremove
   local tFile, tText, tLine, tId, tScroll, i
   put ptInboxFile("TUBE_REMOVED.txt") into tFile
   put ptRead(tFile) into tText
   repeat with i = the number of lines of tText down to 1
      put line i of tText into tLine
      if char 1 of tLine is "#" or tLine is empty then next repeat
      set the itemDelimiter to tab
      put item 2 of tLine into tId
      delete line i of tText
      exit repeat
   end repeat
   if tId is empty then exit ptUnremove
   put textEncode(tText, "UTF-8") into URL ("binfile:" & tFile)
   put sScroll into tScroll
   ptBuild false, "owner"
   put tScroll into sScroll
   if tId is among the lines of sIds then
      ptSelect tId
      ptLayout
      ptShow tId
   end if
   set the htmlText of field "Bar" to "<p><b>PRIORITY TUBE</b>&nbsp;&nbsp;&nbsp;<font color=" & quote & "#FFE88C" & quote & ">Brought back:" && ptHtml(ptItem(tId, 6)) & "</font></p>"
end ptUnremove

function ptRemovedTitle pId
   local tLine
   set the itemDelimiter to tab
   repeat for each line tLine in ptRead(ptInboxFile("TUBE_REMOVED.txt"))
      if item 2 of tLine is pId then return item 3 of tLine
   end repeat
   return pId
end ptRemovedTitle

on deleteKey
   if ptCommentTyping() then pass deleteKey
   if sSel is empty then pass deleteKey
   ptRemove sSel
end deleteKey

on backspaceKey
   if ptCommentTyping() then pass backspaceKey
   if sSel is empty then pass backspaceKey
   ptRemove sSel
end backspaceKey

on linkClicked pLink
   if pLink is "remove" and sSel is not empty then ptRemove sSel
end linkClicked

---------------------------------------------------------------- reload and tell
command ptReload
   local tCmd, tPath
   put ptFolder() & "/tools/tube_items.py" into tPath
   if tPath begins with "//wsl$/Ubuntu" or tPath begins with "//wsl.localhost/Ubuntu" then
      set the itemDelimiter to "/"
      put "/" & item 5 to -1 of tPath into tPath
      put "wsl.exe python3 -I " & quote & tPath & quote into tCmd
   else
      put "python3 -I " & quote & tPath & quote into tCmd
   end if
   get shell(tCmd)
   ptBuild false, "owner"
end ptReload

command ptTell
   local tFile, tText
   put ptInboxFile("TELL_CLAUDE.txt") into tFile
   put ptRead(tFile) into tText
   if tText is not empty and the last char of tText is not return then put return after tText
   put the short date && the long time & tab & "tell" & tab & "from the Priority Tube" & return after tText
   put textEncode(tText, "UTF-8") into URL ("binfile:" & tFile)
   set the htmlText of field "Bar" to "<p><b>PRIORITY TUBE</b>&nbsp;&nbsp;&nbsp;<font color=" & quote & "#FFE88C" & quote & ">Told Claude" && the short time & "</font></p>"
end ptTell

---------------------------------------------------------------- the right-click menu (LIB_MENU)
-- LIB_MENU (the menu rules every stack shares), found from the tube's own place; loaded once.
-- Every call into Menu.* is guarded by ptMenuOn: without the library the menu is plain, no ending.
command ptUseMenu
   local tLib
   if ptMenuOn() then exit ptUseMenu
   put ptMenuLib() into tLib
   if there is a file tLib then
      start using stack tLib
   end if
end ptUseMenu

function ptMenuLib
   return ptProjects() & "/LIB_MENU/livecode/lib_menu.livecodescript"
end ptMenuLib

function ptMenuOn
   return "LIB_MENU" is among the lines of the stacksInUse
end ptMenuOn

-- a line in the bar at the top
command ptSay pText
   if there is a field "Bar" then
      set the htmlText of field "Bar" to "<p><b>PRIORITY TUBE</b>&nbsp;&nbsp;&nbsp;<font color=" & quote & "#FFE88C" & quote & ">" & ptHtml(pText) & "</font></p>"
   end if
end ptSay

-- menu text treats ( ! - / & and | as commands: keep them out of labels (LIB_MENU's Menu.Safe)
function ptMenuSafe pText
   if ptMenuOn() then return Menu.Safe(pText)
   replace "&" with "+" in pText
   replace "/" with numToCodepoint(8725) in pText
   replace "|" with "-" in pText
   replace tab with " " in pText
   replace return with " " in pText
   if char 1 of pText is among the items of "(,!,-" then put " " before pText
   return pText
end ptMenuSafe

-- a bubble's menu: its title (greyed), its own lines; the ending comes from LIB_MENU
function ptBubbleMenu pId
   local tTitle
   put ptItem(pId, 6) into tTitle
   if the number of chars of tTitle > 60 then put char 1 to 57 of tTitle & "..." into tTitle
   return "(" & ptMenuSafe(tTitle) & return & "Move to top" & return & "Move to bottom" & return & "-" & return & "Remove from the tube"
end ptBubbleMenu

-- fill the popup with the bubble's menu and the ending (headless checks stop here)
command ptMenuSet pId
   put pId into sMenuId
   if ptMenuOn() then
      set the text of button "TubeMenu" to Menu.WithEnd(ptBubbleMenu(pId))
   else
      set the text of button "TubeMenu" to ptBubbleMenu(pId)
   end if
end ptMenuSet

-- a popup menu's text: white in OXT-Beyond, black in LiveCode (owner, 12 Dec 2026; its background is not ours).
-- Asked just before every popup command, so a built app gets the colour of the engine it runs in.
function ptMenuInk
   local tErr
   try
      if the version contains "Beyond" then return "255,255,255"
   catch tErr
      -- the Python window has no "the version"
   end try
   return "0,0,0"
end ptMenuInk

command ptPopupMenu pId
   if not ptMenuOn() then ptSay "Menus need LIB_MENU: not found at" && ptMenuLib()
   ptMenuSet pId
   set the foregroundColor of button "TubeMenu" to ptMenuInk()
   popup button "TubeMenu" at the mouseLoc
end ptPopupMenu

on menuPick pItem
   local tId
   if the short name of the target is not "TubeMenu" then pass menuPick
   put sMenuId into tId
   if tId is empty or sItem[tId] is empty then exit menuPick
   -- a guard in its own if: OpenXTalk evaluates both sides of "and"
   if ptMenuOn() then
      if Menu.IsEnd(pItem) then
         -- LIB_MENU sends it back as menuLeaveComment / menuExploreHere
         Menu.EndPick pItem, tId, the long id of this stack
         exit menuPick
      end if
   end if
   switch pItem
      case "Move to top"
         ptMoveTo tId, 1
         break
      case "Move to bottom"
         ptMoveTo tId, the number of lines of sIds
         break
      case "Remove from the tube"
         ptRemove tId
         break
   end switch
end menuPick

-- the ending's two lines, sent back by LIB_MENU's Menu.EndPick
on menuLeaveComment pTarget
   ptCommentAsk pTarget
end menuLeaveComment

on menuExploreHere pTarget
   ptExploreHere pTarget
end menuExploreHere

-- checks only: the next comment's text, so no dialog opens
command ptTestAnswer pText
   put pText into sAskAnswer
end ptTestAnswer

command ptCommentAsk pId
   if sAskAnswer is empty then
      ptCommentOpen pId
      exit ptCommentAsk
   end if
   ptCommentKeep pId, sAskAnswer
   put empty into sAskAnswer
end ptCommentAsk

command ptCommentKeep pId, pText
   if word 1 to -1 of pText is empty then exit ptCommentKeep
   ptCommentWrite pId, pText
   ptSay "Comment saved on" && ptItem(pId, 6) & "   (T tells Claude)"
end ptCommentKeep

---------------------------------------------------------------- the comment box, inside the tube's window
-- made once and then hidden or shown: a control can't be deleted while its own click is being handled
command ptCommentMake
   local tName
   if there is a field "Cmt:Text" then exit ptCommentMake
   create graphic "Cmt:Back"
   set the style of graphic "Cmt:Back" to "rectangle"
   set the opaque of graphic "Cmt:Back" to true
   set the backgroundColor of graphic "Cmt:Back" to "34,34,46"
   set the foregroundColor of graphic "Cmt:Back" to "255,232,140"
   set the lineSize of graphic "Cmt:Back" to 2
   create field "Cmt:Title"
   ptStyle "Cmt:Title", "34,34,46", "255,232,140"
   set the textSize of field "Cmt:Title" to 13
   create field "Cmt:Text"
   ptStyle "Cmt:Text", "12,12,16", "245,245,245"
   set the lockText of field "Cmt:Text" to false
   set the traversalOn of field "Cmt:Text" to true
   set the vScrollbar of field "Cmt:Text" to true
   set the textSize of field "Cmt:Text" to 14
   set the margins of field "Cmt:Text" to 8
   repeat for each item tName in "Save,Cancel"
      create field ("Cmt:" & tName)
      ptStyle "Cmt:" & tName, "70,70,86", "255,255,255"
      set the textSize of field ("Cmt:" & tName) to 14
      set the textAlign of field ("Cmt:" & tName) to "center"
      put tName into field ("Cmt:" & tName)
   end repeat
   set the backgroundColor of field "Cmt:Save" to "46,150,78"
end ptCommentMake

command ptCommentOpen pId
   if sCmtId is not empty and word 1 to -1 of field "Cmt:Text" is not empty then
      ptSay "Save or cancel the comment on" && ptItem(sCmtId, 6) && "first"
      select after text of field "Cmt:Text"
      exit ptCommentOpen
   end if
   lock screen
   ptCommentMake
   put pId into sCmtId
   put empty into field "Cmt:Text"
   put "Comment on:" && ptItem(pId, 6) & return & "Return saves, Shift+Return = new line, Esc cancels" into field "Cmt:Title"
   ptCommentLayout
   unlock screen
   select after text of field "Cmt:Text"
end ptCommentOpen

-- in its place over the foot of the panel, in front of everything; hidden when closed
command ptCommentLayout
   local tL, tT, tR, tB, tName
   if there is not a field "Cmt:Text" then exit ptCommentLayout
   put the width of this card - kPanelW + 8 into tL
   put the width of this card - 8 into tR
   put the height of this card - 8 into tB
   put tB - 250 into tT
   set the rect of graphic "Cmt:Back" to tL, tT, tR, tB
   set the rect of field "Cmt:Title" to tL + 8, tT + 8, tR - 8, tT + 72
   set the rect of field "Cmt:Text" to tL + 10, tT + 76, tR - 10, tB - 46
   set the rect of field "Cmt:Cancel" to tR - 200, tB - 38, tR - 110, tB - 10
   set the rect of field "Cmt:Save" to tR - 100, tB - 38, tR - 10, tB - 10
   if sCmtId is not empty and the number of field "Cmt:Save" is not the number of fields of this card then
      repeat for each item tName in "Title,Text,Cancel,Save"
         if tName is "Title" then set the layer of graphic "Cmt:Back" to top
         set the layer of field ("Cmt:" & tName) to top
      end repeat
   end if
   set the visible of graphic "Cmt:Back" to (sCmtId is not empty)
   repeat for each item tName in "Title,Text,Cancel,Save"
      set the visible of field ("Cmt:" & tName) to (sCmtId is not empty)
   end repeat
end ptCommentLayout

command ptCommentClose
   put empty into sCmtId
   if there is a field "Cmt:Text" then put empty into field "Cmt:Text"
   ptCommentLayout
   select empty
end ptCommentClose

command ptCommentSave
   local tId, tText
   if sCmtId is empty then exit ptCommentSave
   put sCmtId into tId
   put the text of field "Cmt:Text" into tText
   ptCommentKeep tId, tText
   -- read back: a write that failed keeps the words on screen
   replace return with "\n" in tText
   replace tab with " " in tText
   if word 1 to -1 of tText is not empty and not (ptRead(ptInboxFile("BOARD_COMMENTS.txt")) contains (tab & tText & return)) then
      ptSay "NOT saved: BOARD_COMMENTS.txt could not be written. Your words are still here."
      exit ptCommentSave
   end if
   ptCommentClose
end ptCommentSave

-- are the keys for the comment's text? (then R, T, U, Delete and the arrows are not commands)
function ptCommentTyping
   if sCmtId is empty then return false
   if the focusedObject is empty then return false
   return the short name of the focusedObject is "Cmt:Text"
end ptCommentTyping

on returnInField
   if sCmtId is empty then pass returnInField
   if the shiftKey is down then
      put return into the selection
   else
      ptCommentSave
   end if
end returnInField

on enterInField
   if sCmtId is empty then pass enterInField
   ptCommentSave
end enterInField

-- one line in BOARD_COMMENTS.txt, the boards' format:
--   id TAB date time TAB board TAB target TAB the target's words TAB open TAB where TAB text (\n = new line)
command ptCommentWrite pId, pText
   local tLine, tWords, tHeader, tFile
   replace return with "\n" in pText
   replace tab with " " in pText
   put ptItem(pId, 6) into tWords
   replace tab with " " in tWords
   replace return with " " in tWords
   put "c" & the milliseconds & tab & the short date && the long time & tab & "PRIORITY TUBE" & tab & pId & tab & tWords & tab & "open" & tab & "0,0,0,0" & tab & pText into tLine
   put "# Comments from the boards (Project Map, On Git or Not), one a line; the last line of an id wins." & return & \
         "# The order of comments is NOT their priority (a priority board comes later)." & return & \
         "# id, date time, board, target, the target's words, open|deleted, where, text (\n = new line)" into tHeader
   put ptInboxFile("BOARD_COMMENTS.txt") into tFile
   if ptMenuOn() then
      Menu.AppendLine tFile, tLine, tHeader
   else
      ptAppendLine tFile, tLine, tHeader
   end if
end ptCommentWrite

-- without LIB_MENU: the same record line, written here
command ptAppendLine pFile, pLine, pHeader
   local tText
   put ptRead(pFile) into tText
   if tText is empty then put pHeader into tText
   if tText is not empty and the last char of tText is not return then put return after tText
   put pLine & return after tText
   put textEncode(tText, "UTF-8") into URL ("binfile:" & pFile)
end ptAppendLine

-- where a bubble comes from, for Explorer: path TAB 1 (a folder) or 0 (a file); empty = nowhere.
--   next step of <part>: the part's folder in ~/projects, else the Project Map's board.txt
--   comment on <board>: the folder of the part it is about, else BOARD_COMMENTS.txt
function ptExplorePath pId
   local tSource, tPart, tLine, tTarget, tPath
   put ptItem(pId, 2) into tSource
   if tSource begins with "next step of " then
      put word 4 to -1 of tSource into tPart
      put ptProjects() & "/" & tPart into tPath
      if tPart is not empty and there is a folder tPath then return tPath & tab & 1
      put ptProjects() & "/LIB_DEV/ProjectMap/board.txt" into tPath
      if there is a file tPath then return tPath & tab & 0
      return empty
   end if
   if tSource begins with "comment on " then
      set the itemDelimiter to tab
      repeat for each line tLine in ptRead(ptInboxFile("BOARD_COMMENTS.txt"))
         if item 1 of tLine is pId then put item 4 of tLine into tTarget
      end repeat
      -- the itemDelimiter is tab here: no "among the items of"
      if char 1 to 2 of tTarget is "P:" or char 1 to 2 of tTarget is "C:" then
         put char 3 to -1 of tTarget into tPart
         set the itemDelimiter to "#"
         put item 1 of tPart into tPart
         put ptProjects() & "/" & tPart into tPath
         if tPart is not empty and there is a folder tPath then return tPath & tab & 1
      end if
      put ptInboxFile("BOARD_COMMENTS.txt") into tPath
      if there is a file tPath then return tPath & tab & 0
   end if
   return empty
end ptExplorePath

command ptExploreHere pId
   local tWhere, tPath
   put ptExplorePath(pId) into tWhere
   if tWhere is empty then
      ptSay "No file or folder for this bubble"
      exit ptExploreHere
   end if
   set the itemDelimiter to tab
   put item 1 of tWhere into tPath
   if ptMenuOn() then
      Menu.Explore tPath, item 2 of tWhere
      ptSay the result
   else
      replace "/" with "\" in tPath
      ptSay "Path:" && tPath & "   (Explorer needs LIB_MENU)"
   end if
end ptExploreHere

-- for checks: the popup's text now
function ptMenuNow
   return the text of button "TubeMenu"
end ptMenuNow

-- for checks: the order now
function sIdsNow
   return sIds
end sIdsNow
