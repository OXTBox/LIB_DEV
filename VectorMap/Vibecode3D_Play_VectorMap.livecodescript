######################################################################################
## CARD SCRIPT: "Play.VectorMap"   VECTORMAP  (LIB_DEV, 29 Nov 2026, tube n-6fb3a57f)
## One session's work as a small neon city: LIB_VectorMap step 1, "one session as a prefab city".
## The data is a table made by LIB_VectorMap/tools/make_vectormap.py (maps/<day>.vmap, one line a
## building; its header says every column). This card draws the newest table it finds.
##   a block      one repo (its lots outlined on the ground); blocks ordered by system
##                (ENGINES, GAMES, BLOCKS, TOOLS, SYSTEM), then by name
##   a building   one feature (a branch, or the commits made straight on main)
##                height = storeys (commits and lines), width = files changed
##                edges in the Project Map's colours: gold merged, green on main, hot pink waits
##                for your look, red names an open issue, white = the repo's next step (a low lot)
##                brighter = later in the day; a spike on the roof for each Tube id / issue it names
##   labels       the repo's name on the ground, its system above it; L shows or hides the
##                buildings' own names (hidden at the start: 20-odd names crowd the view)
## Every outline is the LEAN STYLE (LIB_BIT lib_lean, Lean.Walls): only the edges, posts at the corners.
## CONTROLS  Arrows: turn and tilt   + / - (or PageUp / PageDown): zoom   V: view ISO / TOP / LOW
##           L: building names on / off   Click a building: its line of the table (click again
##           off the buildings to clear it)
## NEEDS     LIB_BIT/livecode/lib_lean.livecodescript, LIB_VectorMap/maps/*.vmap
## TWO ENGINES  written for Engine 1 (pure xTalk Vibecode3D); the Game Player runs it through the
##           generated xt3d host, the same card script either way
######################################################################################

global bStill

local sLean, sMaps, sDay, sRows, sN, sBlocks, sBlockCount, sA, sPitch, sZoom, sView, sSpan
local sTicks, sFrames, sStamp, sFPS, sKeysWas, sTest, sNames, sPick, sMsgUntil, sMoved

constant kLot = 400
constant kStreet = 320
constant kStorey = 55
constant kLotsAcross = 3
constant kSystems = "ENGINES,GAMES,BLOCKS,TOOLS,SYSTEM"
constant kColours = "gold|#FFC832;green|#4CFF6A;hotpink|#FF4FD8;red|#FF3838;white|#F0F0FF"
constant kViews = "ISO|40|32;TOP|0|86;LOW|40|10"
constant kPickPx = 36
constant kMsgUp = 216
constant kGround = "#3A5A8A"
constant kShort = "xt3D_Raylib_Livecode_Bridge|XT3D BRIDGE"

-------------------------------------------------------------------- start

on Game.OnStart
   focus on nothing
   Camera.Reset
   Scene.ClearAll
   Particles.Clear
   HUD.Clear
   Collision.ClearRules
   put 0 into sTicks
   put 0 into sFrames
   put empty into sStamp
   put 0 into sFPS
   put empty into sKeysWas
   put empty into sPick
   put empty into sMsgUntil
   put false into sNames
   put true into sMoved
   put VMap.FindFile("LIB_BIT/livecode/lib_lean.livecodescript") into sLean
   if sLean is empty then
      HUD.Set "VMap.Msg1", "NOT FOUND: LIB_BIT LIB_LEAN", 20, 60, 12
      exit Game.OnStart
   end if
   start using stack sLean
   VMap.Load
   if sN is 0 then
      HUD.Set "VMap.Msg1", "NO CITY TABLE: RUN LIB_VECTORMAP/TOOLS/MAKE_VECTORMAP.PY", 20, 60, 10
      exit Game.OnStart
   end if
   VMap.Layout
   VMap.Build
   VMap.UseView 1
   VMap.Camera
   VMap.Header
   VMap.Say "CLICK A BUILDING FOR ITS LINE. ARROWS TURN, + - ZOOM, V VIEW, L NAMES."
end Game.OnStart

on Game.OnStop
   if sLean is not empty then
      try
         stop using stack sLean
      catch tErr
      end try
   end if
end Game.OnStop

-- a file found upward from the game's own folder, then in the projects folder
function VMap.FindFile pRelPath
   local tPath
   put Game.FindFile(pRelPath) into tPath
   if tPath is empty then
      put "//wsl$/Ubuntu/home/igame3d/projects/" & pRelPath into tPath
      if there is not a file tPath then return empty
   end if
   return tPath
end VMap.FindFile

-------------------------------------------------------------------- the table

-- the newest maps/*.vmap (or the day the test hook asked for) into sRows[n][column]
on VMap.Load
   local tTool, tFiles, tFile, tText, tLine, tCols, i, tName
   put 0 into sN
   put empty into sRows
   put VMap.FindFile("LIB_VectorMap/tools/make_vectormap.py") into tTool
   if tTool is empty then exit VMap.Load
   set the itemDel to "/"
   put item 1 to -3 of tTool & "/maps" into sMaps
   set the itemDel to comma
   if sDay is empty then
      put files(sMaps) into tFiles
      filter lines of tFiles with "*.vmap"
      sort lines of tFiles ascending
      put line -1 of tFiles into tFile
      put char 1 to -6 of tFile into sDay
   end if
   put sDay & ".vmap" into tFile
   if there is not a file (sMaps & "/" & tFile) then exit VMap.Load
   put textDecode(URL ("binfile:" & sMaps & "/" & tFile), "UTF-8") into tText
   replace numToChar(13) with empty in tText
   set the itemDel to tab
   repeat for each line tLine in tText
      if tLine begins with "# system" then
         put char 3 to -1 of tLine into tCols
         next repeat
      end if
      if tLine begins with "#" or tLine is empty or tCols is empty then next repeat
      add 1 to sN
      repeat with i = 1 to the number of items of tCols
         put item i of tCols into tName
         put item i of tLine into sRows[sN][tName]
      end repeat
      put tLine into sRows[sN]["line"]
   end repeat
end VMap.Load

-------------------------------------------------------------------- the ground plan

-- blocks (one a repo) on a square grid, buildings on lots kLotsAcross wide inside each block
on VMap.Layout
   local tOrder, n, tRepo, tKeys, tSys, tPer, tCols, tRows, i, tBlockW, tBlockD, tLot, tBN, tCol, tRow
   local tX0, tZ0, tMaxRows, tLine
   put empty into sBlocks
   put empty into tOrder
   -- repos in system order, then by name; buildings keep the table's order
   repeat with n = 1 to sN
      put sRows[n]["concept"] into tRepo
      if tPer[tRepo] is empty then
         put itemOffset(sRows[n]["system"], kSystems) into tSys
         if tSys is 0 then put 9 into tSys
         put tSys & tab & tRepo & return after tOrder
      end if
      add 1 to tPer[tRepo]
      put tPer[tRepo] into sRows[n]["lot"]
   end repeat
   set the itemDel to tab
   sort lines of tOrder ascending by item 2 of each
   sort lines of tOrder ascending numeric by item 1 of each
   put the number of lines of tOrder into sBlockCount
   put max(1, round(sqrt(sBlockCount) + 0.49)) into tCols
   put (sBlockCount + tCols - 1) div tCols into tRows
   -- every block is as deep as the deepest one, so the streets run straight
   put 1 into tMaxRows
   repeat for each line tLine in tOrder
      put max(tMaxRows, (tPer[item 2 of tLine] + kLotsAcross - 1) div kLotsAcross) into tMaxRows
   end repeat
   put kLotsAcross * kLot into tBlockW
   put tMaxRows * kLot into tBlockD
   put tCols * tBlockW + (tCols - 1) * kStreet into sSpan["w"]
   put tRows * tBlockD + (tRows - 1) * kStreet into sSpan["d"]
   repeat with i = 1 to sBlockCount
      put item 2 of line i of tOrder into tRepo
      put (i - 1) mod tCols into tCol
      put (i - 1) div tCols into tRow
      put tCol * (tBlockW + kStreet) - sSpan["w"] / 2 into tX0
      -- the first row on the far side: from above it reads top to bottom, like the Project Map
      put (tRows - 1 - tRow) * (tBlockD + kStreet) - sSpan["d"] / 2 into tZ0
      put tRepo into sBlocks[i]["repo"]
      put tX0 into sBlocks[i]["x0"]
      put tZ0 into sBlocks[i]["z0"]
      put tPer[tRepo] into sBlocks[i]["count"]
      put i into tBN[tRepo]
   end repeat
   set the itemDel to comma
   repeat with n = 1 to sN
      put tBN[sRows[n]["concept"]] into i
      put sRows[n]["lot"] - 1 into tLot
      put i into sRows[n]["block"]
      put sRows[n]["system"] into sBlocks[i]["system"]
      -- the lot's middle on the ground
      put sBlocks[i]["x0"] + (tLot mod kLotsAcross) * kLot + kLot / 2 into sRows[n]["x"]
      put sBlocks[i]["z0"] + (tLot div kLotsAcross) * kLot + kLot / 2 into sRows[n]["z"]
   end repeat
end VMap.Layout

-------------------------------------------------------------------- the city

on VMap.Build
   local n, i, tGrid, tLots, r, c, tMesh, tKey, tStyle, tSide, tH, tFoot
   -- the blocks: the lots in use, outlined on the ground (one Lean outline a block)
   put Lean.Style("layers=0|posts=none") into tStyle
   repeat with i = 1 to sBlockCount
      put empty into tGrid
      put sBlocks[i]["count"] into tLots
      repeat with r = 1 to (tLots + kLotsAcross - 1) div kLotsAcross
         repeat with c = 1 to kLotsAcross
            if (r - 1) * kLotsAcross + c <= tLots then
               put "#" after tGrid
            else
               put "." after tGrid
            end if
         end repeat
         put return after tGrid
      end repeat
      delete char -1 of tGrid
      put "VMap.Block" & i into tKey
      Mesh.Define tKey, Lean.Walls(tGrid, kLot, tStyle)
      -- Lean.Walls centres the grid: spawn it at the middle of the lots it covers
      get Entity.Spawn(tKey, sBlocks[i]["x0"] + kLotsAcross * kLot / 2, 0, \
            sBlocks[i]["z0"] + the number of lines of tGrid * kLot / 2, kGround)
   end repeat
   -- the buildings: a Lean box each (foot, roof, four corner posts) + a spike a beacon
   repeat with n = 1 to sN
      put VMap.Side(sRows[n]) into tSide
      put sRows[n]["height"] * kStorey into tH
      if sRows[n]["colour"] is "white" then put kStorey / 2 into tH
      put tH into sRows[n]["h"]
      put "#" into tGrid
      put Lean.Style("posts=corners|layers=0," & round(tH * 100 / tSide)) into tStyle
      put Lean.Walls(tGrid, tSide, tStyle) into tMesh
      VMap.Beacons tMesh, sRows[n], tH, tSide
      put "VMap.B" & n into tKey
      Mesh.Define tKey, tMesh
      put Entity.Spawn(tKey, sRows[n]["x"], 0, sRows[n]["z"], VMap.Colour(sRows[n])) into sRows[n]["id"]
   end repeat
end VMap.Build

-- the building's width: wider for more files changed (a lot is kLot)
function VMap.Side pRow
   local tF
   put pRow["footprint"] into tF
   if tF is not a number then put 1 into tF
   return round(kLot * (0.42 + 0.08 * min(tF, 6)))
end VMap.Side

-- one thin spike above the roof for each beacon, side by side
on VMap.Beacons @xMesh, pRow, pH, pSide
   local tN, i, tX, tI
   if pRow["beacons"] is empty then exit VMap.Beacons
   put the number of items of pRow["beacons"] into tN
   repeat with i = 1 to tN
      put (i - (tN + 1) / 2) * pSide / (tN + 1) into tX
      Mesh.AddVertex xMesh, tX, 0 - pH, 0
      put the result into tI
      Mesh.AddVertex xMesh, tX, 0 - pH - kStorey * 3, 0
      Mesh.AddLine xMesh, tI, tI + 1
   end repeat
end VMap.Beacons

-- the Project Map colour, dimmer for work done earlier in the day
function VMap.Colour pRow
   local tHex, tRow, tGlow
   set the itemDel to "|"
   put "#FFFFFF" into tHex
   repeat for each line tRow in VMap.Rows(kColours, ";")
      if item 1 of tRow is pRow["colour"] then put item 2 of tRow into tHex
   end repeat
   set the itemDel to comma
   put pRow["glow"] into tGlow
   if tGlow is not a number then put 1 into tGlow
   return VMap.Dim(tHex, 0.45 + 0.55 * tGlow)
end VMap.Colour

function VMap.Dim pHex, pF
   local tOut, i, tV
   put "#" into tOut
   repeat with i = 0 to 2
      put baseConvert(char (2 + i * 2) to (3 + i * 2) of pHex, 16, 10) into tV
      put format("%02X", min(255, round(tV * pF))) after tOut
   end repeat
   return tOut
end VMap.Dim

function VMap.Rows pText, pSep
   replace pSep with return in pText
   return pText
end VMap.Rows

-------------------------------------------------------------------- the view

on VMap.UseView pN
   local tRow
   put pN into sView
   set the itemDel to "|"
   put line pN of VMap.Rows(kViews, ";") into tRow
   put item 2 of tRow * pi / 180 into sA
   put item 3 of tRow into sPitch
   set the itemDel to comma
   put 0.62 into sZoom
   put true into sMoved
end VMap.UseView

-- the camera rides a sphere round the middle of the city and looks at it (up is -Y)
on VMap.Camera
   local tD, tP, tX, tY, tZ
   put max(sSpan["w"], sSpan["d"]) * sZoom into tD
   put sPitch * pi / 180 into tP
   put tD * cos(tP) * sin(sA) into tX
   put 0 - tD * cos(tP) * cos(sA) into tZ
   put 0 - tD * sin(tP) into tY
   Camera.SetPosition tX, tY, tZ
   Camera.SetLook atan2(0 - tX, 0 - tZ), 0 - atan2(0 - tY, sqrt(tX * tX + tZ * tZ))
   put true into sMoved
end VMap.Camera

-- a label centred on a world point (gone when the point is behind the camera)
on VMap.Label pId, pText, pX, pY, pZ, pSize, pDY
   local tS
   put Camera.WorldToScreen(pX, pY, pZ) into tS
   if tS is empty then
      HUD.Remove pId
      exit VMap.Label
   end if
   HUD.Set pId, pText, round(item 1 of tS - the length of pText * pSize / 2), round(item 2 of tS + pDY), pSize
end VMap.Label

-- a long repo name's short form for its label (kShort)
function VMap.Short pRepo
   local tRow
   set the itemDel to "|"
   repeat for each line tRow in VMap.Rows(kShort, ";")
      if item 1 of tRow is pRepo then return item 2 of tRow
   end repeat
   return VMap.Plain(pRepo)
end VMap.Short

-- the vector font has letters, digits and : - + . ! / ^ only
function VMap.Plain pText
   replace "_" with " " in pText
   replace "," with " " in pText
   replace "(" with empty in pText
   replace ")" with empty in pText
   replace "'" with empty in pText
   replace quote with empty in pText
   return toUpper(pText)
end VMap.Plain

on VMap.Labels
   local i, n, tX, tZ
   repeat with i = 1 to sBlockCount
      put sBlocks[i]["x0"] + kLotsAcross * kLot / 2 into tX
      -- in front of the block (its south edge), on the ground
      put sBlocks[i]["z0"] + ((sBlocks[i]["count"] + kLotsAcross - 1) div kLotsAcross) * kLot + kStreet / 3 into tZ
      VMap.Label "VMap.Sys" & i, sBlocks[i]["system"], tX, 0, tZ, 7, -2
      VMap.Label "VMap.Repo" & i, VMap.Short(sBlocks[i]["repo"]), tX, 0, tZ, 10, 8
   end repeat
   repeat with n = 1 to sN
      if sNames then
         VMap.Label "VMap.Name" & n, VMap.Plain(sRows[n]["label"]), sRows[n]["x"], 0 - sRows[n]["h"], sRows[n]["z"], 6, -10
      else
         HUD.Remove "VMap.Name" & n
      end if
   end repeat
   put false into sMoved
end VMap.Labels

-------------------------------------------------------------------- picking

-- the building nearest the click on screen (its foot, middle or roof), or 0
function VMap.PickAt pX, pY
   local n, tBest, tD, tS, tY, tDist
   put 0 into tBest
   put kPickPx * kPickPx into tD
   repeat with n = 1 to sN
      repeat for each item tY in "0,0.5,1"
         put Camera.WorldToScreen(sRows[n]["x"], 0 - sRows[n]["h"] * tY, sRows[n]["z"]) into tS
         if tS is empty then next repeat
         put (item 1 of tS - pX) ^ 2 + (item 2 of tS - pY) ^ 2 into tDist
         if tDist < tD then
            put tDist into tD
            put n into tBest
         end if
      end repeat
   end repeat
   return tBest
end VMap.PickAt

on VMap.Select pN
   if sPick is a number then Entity.SetColor sRows[sPick]["id"], VMap.Colour(sRows[sPick])
   if pN is 0 or pN is empty then
      put empty into sPick
      VMap.Say "CLICK A BUILDING FOR ITS LINE."
      exit VMap.Select
   end if
   put pN into sPick
   Entity.SetColor sRows[pN]["id"], "#FFFFFF"
   VMap.Info pN
end VMap.Select

-- the building's line of the table, in words
on VMap.Info pN
   local tR, tText
   put sRows[pN] into tR
   put tR["concept"] & " / " & tR["feature"] & " :: " & tR["system"] && tR["kind"] into tText
   if tR["colour"] is "white" then
      put " :: NEXT STEP:" && tR["note"] after tText
   else
      put " :: " & VMap.Meaning(tR["colour"]) && tR["commits"] && "COMMITS" && tR["lines"] && "LINES" && \
            tR["footprint"] && "FILES" && tR["height"] && "STOREYS LAST" && tR["last"] after tText
      put " :: " & tR["note"] after tText
   end if
   if tR["beacons"] is not empty then put " :: BEACONS" && tR["beacons"] after tText
   VMap.Say tText, true
end VMap.Info

function VMap.Meaning pColour
   switch pColour
      case "gold"
         return "GOLD: MERGED."
      case "green"
         return "GREEN: ON MAIN."
      case "hotpink"
         return "HOT PINK: WAITS FOR YOUR LOOK."
      case "red"
         return "RED: NAMES AN OPEN ISSUE."
   end switch
   return toUpper(pColour) & "."
end VMap.Meaning

-------------------------------------------------------------------- words on the screen

on VMap.Header
   HUD.Set "VMap.Title", "VECTORMAP" && sDay && " " && sN && "BUILDINGS" && sBlockCount && "REPOS", 12, 12, 10
   HUD.Set "VMap.Help", "GOLD MERGED  GREEN MAIN  PINK WAITS  RED ISSUE  WHITE NEXT", 12, 28, 7
   VMap.Stat
end VMap.Header

on VMap.Stat
   local tView, tNames
   set the itemDel to "|"
   put item 1 of line sView of VMap.Rows(kViews, ";") into tView
   set the itemDel to comma
   if sNames is true then
      put "ON" into tNames
   else
      put "OFF" into tNames
   end if
   HUD.Set "VMap.Stat", "FPS" && sFPS && " VIEW" && tView && " L NAMES" && tNames, 12, 40, 7
end VMap.Stat

-- a few short lines at the bottom (pStay: until the next pick, not a few seconds); "::" breaks a line
on VMap.Say pText, pStay
   local tWord, tCur, tN, tLines, i
   put false into bStill
   VMap.ClearMsg
   put VMap.Plain(pText) into pText
   put 0 into tN
   put empty into tCur
   repeat for each word tWord in pText
      if tWord is "::" then
         if tCur is not empty then
            add 1 to tN
            put tCur into tLines[tN]
         end if
         put empty into tCur
         next repeat
      end if
      if tCur is not empty and (the length of tCur + the length of tWord + 1) > 64 then
         add 1 to tN
         put tCur into tLines[tN]
         put empty into tCur
      end if
      if tCur is empty then
         put tWord into tCur
      else
         put tCur && tWord into tCur
      end if
   end repeat
   if tCur is not empty then
      add 1 to tN
      put tCur into tLines[tN]
   end if
   put min(tN, 8) into tN
   -- 200 px above the bottom: the Game Player's own frame-rate lines sit in the bottom left (owner's note, 29 Nov)
   repeat with i = 1 to tN
      HUD.Set "VMap.Msg" & i, tLines[i], 12, the height of this card - kMsgUp - (tN - i) * 14, 8
   end repeat
   if pStay is true then
      put empty into sMsgUntil
   else
      put sTicks + 150 into sMsgUntil
   end if
end VMap.Say

on VMap.ClearMsg
   local i
   repeat with i = 1 to 8
      HUD.Remove "VMap.Msg" & i
   end repeat
end VMap.ClearMsg

-------------------------------------------------------------------- the loop

on Game.OnUpdate
   local tKeys, tNow, tStep, tTurned
   add 1 to sTicks
   if sTest is not empty then
      if sTest is 0 then
         put empty into tKeys
      else
         put sTest into tKeys
      end if
   else
      put the keysDown into tKeys
   end if
   put 0.035 into tStep
   put false into tTurned
   -- 65361 left, 65363 right, 65362 up, 65364 down; 61 / 43 = and + zoom in; 45 minus; 65365 / 65366 page up / down
   if 65361 is among the items of tKeys then subtract tStep from sA
   if 65363 is among the items of tKeys then add tStep to sA
   if 65362 is among the items of tKeys then put min(89, sPitch + 1) into sPitch
   if 65364 is among the items of tKeys then put max(4, sPitch - 1) into sPitch
   if 61 is among the items of tKeys or 43 is among the items of tKeys or 65365 is among the items of tKeys then put max(0.15, sZoom * 0.97) into sZoom
   if 45 is among the items of tKeys or 65366 is among the items of tKeys then put min(4, sZoom / 0.97) into sZoom
   -- V: the next view, L: names (once a press)
   if 118 is among the items of tKeys and 118 is not among the items of sKeysWas then
      VMap.UseView (sView mod 3) + 1
      VMap.Stat
   end if
   if 108 is among the items of tKeys and 108 is not among the items of sKeysWas then
      put not sNames into sNames
      put true into sMoved
      VMap.Stat
   end if
   put tKeys into sKeysWas
   if tKeys is not empty then VMap.Camera
   if sMoved then VMap.Labels
   -- the frame rate over each second of moving frames
   add 1 to sFrames
   put the milliseconds into tNow
   if sStamp is empty then put tNow into sStamp
   if tNow - sStamp >= 1000 then
      if tNow - sStamp < 2500 then
         put round(sFrames * 1000 / (tNow - sStamp)) into sFPS
         VMap.Stat
      end if
      put 0 into sFrames
      put tNow into sStamp
   end if
   if sMsgUntil is a number and sTicks > sMsgUntil then
      VMap.ClearMsg
      put empty into sMsgUntil
   end if
   -- nothing moving: the player stops stepping and drawing until a key or the mouse
   if tKeys is empty and sMsgUntil is empty and sTicks > 6 then
      put true into bStill
   else
      put false into bStill
   end if
end Game.OnUpdate

on Game.OnClick pX, pY, pButton
   put false into bStill
   put 0 into sTicks
   VMap.Select VMap.PickAt(pX, pY)
end Game.OnClick

on Game.OnPause
end Game.OnPause

on Game.OnResume
   put false into bStill
   put true into sMoved
end Game.OnResume

-------------------------------------------------------------------- test hooks

on VMap.TestKeys pList
   put pList into sTest
end VMap.TestKeys

-- the day to draw (set before Game.OnStart; empty: the newest table)
on VMap.TestDay pDay
   put pDay into sDay
end VMap.TestDay

-- where building n stands on the screen ("x,y" of its middle), for a click test
function VMap.Where pN
   return Camera.WorldToScreen(sRows[pN]["x"], 0 - sRows[pN]["h"] / 2, sRows[pN]["z"])
end VMap.Where

function VMap.Find pRepo, pFeature
   local n
   repeat with n = 1 to sN
      if sRows[n]["concept"] is pRepo and sRows[n]["feature"] is pFeature then return n
   end repeat
   return 0
end VMap.Find

function VMap.State
   return "day" && sDay && "buildings" && sN && "blocks" && sBlockCount && "span" && sSpan["w"] & "x" & sSpan["d"] && \
         "pick" && sPick && "names" && sNames && "view" && sView && "yaw" && round(sA, 2) && "pitch" && sPitch && \
         "zoom" && round(sZoom, 2) && "fps" && sFPS
end VMap.State

function VMap.Picked
   if sPick is not a number then return empty
   return sRows[sPick]["line"]
end VMap.Picked
