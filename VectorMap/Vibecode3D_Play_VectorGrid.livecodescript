######################################################################################
## CARD SCRIPT: "Play.VectorGrid"   VECTORGRID  (LIB_DEV, 11 Dec 2026, tube n-78f67f16)
## Every working session's city on one calendar, joined by roads: LIB_VectorMap step 2.
## The data is maps/grid.vgrid, made by LIB_VectorMap/tools/make_grid.py from the frozen session maps
## (maps/sessions/*.vmap); its header says every kind of line. This card only draws it.
##   the calendar  a cell a day (Monday on the left, the first week at the top), 3 x 2 plots in a cell,
##                 one plot a working session in time order; dark cells: days with no session
##   a session     the one you are on: its city in full, as the VectorMap card draws a day (a block a
##                 repo, a Lean box a branch, the Project Map colours, a spike a Tube id / issue)
##                 every other session: its blocks on the ground and one stick a building, as tall as it
##   a road        a repo from one session to the next one it was worked in, on the streets, one lane
##                 a repo; coloured by system (ENGINES blue, GAMES orange, BLOCKS violet, TOOLS yellow,
##                 SYSTEM grey)
## CONTROLS  N / P: next / previous session   Arrows: turn and tilt   + / - (or PageUp / PageDown): zoom
##           V: view ISO / TOP / LOW   W: the whole calendar from above   L: building names on / off
##           Click a building: its line of the table; click another session's plot: go there
## NEEDS     LIB_BIT/livecode/lib_lean.livecodescript, LIB_VectorMap/maps/grid.vgrid
## TWO ENGINES  written for Engine 1 (pure xTalk Vibecode3D); the Game Player runs it through the
##           generated xt3d host, the same card script either way
######################################################################################

global bStill

local sLean, sGrid, sPlots, sPlotN, sDays, sDayN, sBlocks, sBlockN, sRoads, sRoadN, sBld, sBldN
local sGroundIds, sRoadIds, sFocus, sFocusIds, sStickIds, sHereBlocks, sHereBld, sMid, sA, sPitch, sZoom, sView, sTX, sTZ, sWhole
local sTicks, sFrames, sStamp, sFPS, sKeysWas, sTest, sNames, sPick, sMsgUntil, sMoved, sStartAt

constant kLot = 400
constant kStorey = 55
constant kLotsAcross = 3
constant kColours = "gold|#FFC832;green|#4CFF6A;hotpink|#FF4FD8;red|#FF3838;white|#F0F0FF"
constant kRoadColours = "ENGINES|#38D8FF;GAMES|#FF9A3C;BLOCKS|#B48CFF;TOOLS|#FFE04A;SYSTEM|#9AA8C0"
constant kViews = "ISO|40|32;TOP|0|86;LOW|40|10"
constant kPickPx = 36
constant kPlotPx = 70
constant kMsgUp = 116
constant kDayColour = "#3A5A8A"
constant kEmptyDay = "#1C2A44"
constant kBlockColour = "#2E4A78"
constant kStick = "#7FA8E0"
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
   put empty into sFocusIds
   put empty into sStickIds
   put false into sWhole
   put VGrid.FindFile("LIB_BIT/livecode/lib_lean.livecodescript") into sLean
   if sLean is empty then
      HUD.Set "VGrid.Msg1", "NOT FOUND: LIB_BIT LIB_LEAN", 20, 60, 12
      exit Game.OnStart
   end if
   start using stack sLean
   VGrid.Load
   if sPlotN is 0 then
      HUD.Set "VGrid.Msg1", "NO GRID: RUN LIB_VECTORMAP/TOOLS/MAKE_GRID.PY", 20, 60, 10
      exit Game.OnStart
   end if
   VGrid.BuildGround
   VGrid.BuildRoads
   -- the newest session first (or the one the test hook asked for)
   put sPlotN into sFocus
   if sStartAt is a number then put max(1, min(sPlotN, sStartAt)) into sFocus
   VGrid.UseView 1
   VGrid.FocusOn sFocus
   -- the first look: the whole calendar (the owner asked to see the calendar)
   VGrid.Whole
   VGrid.Stat
   VGrid.Say "CLICK A SESSION TO GO THERE. N / P NEXT / PREVIOUS SESSION. W WHOLE CALENDAR. V BACK TO THE SESSION."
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
function VGrid.FindFile pRelPath
   local tPath
   put Game.FindFile(pRelPath) into tPath
   if tPath is empty then
      put "//wsl$/Ubuntu/home/igame3d/projects/" & pRelPath into tPath
      if there is not a file tPath then return empty
   end if
   return tPath
end VGrid.FindFile

-------------------------------------------------------------------- the table

-- maps/grid.vgrid into sGrid, sDays, sPlots, sBlocks, sBld (buildings), sRoads
on VGrid.Load
   local tFile, tText, tLine, tCols, i, tP, tPlotOf
   put 0 into sPlotN
   put 0 into sDayN
   put 0 into sBlockN
   put 0 into sBldN
   put 0 into sRoadN
   put empty into sPlots
   put empty into sDays
   put empty into sBlocks
   put empty into sBld
   put empty into sRoads
   put VGrid.FindFile("LIB_VectorMap/maps/grid.vgrid") into tFile
   if tFile is empty then exit VGrid.Load
   put textDecode(URL ("binfile:" & tFile), "UTF-8") into tText
   replace numToChar(13) with empty in tText
   put "system,concept,feature,kind,footprint,height,glow,colour,beacons,label,commits,lines,last,note" into tCols
   set the itemDel to tab
   repeat for each line tLine in tText
      if tLine begins with "#" or tLine is empty then next repeat
      switch item 1 of tLine
         case "grid"
            put item 2 of tLine into sGrid["plotW"]
            put item 3 of tLine into sGrid["plotD"]
            put item 4 of tLine into sGrid["cellW"]
            put item 5 of tLine into sGrid["cellD"]
            put item 6 of tLine into sGrid["weeks"]
            put item 8 of tLine into sGrid["sessions"]
            put item 9 of tLine into sGrid["buildings"]
            put item 10 of tLine into sGrid["roads"]
            break
         case "day"
            add 1 to sDayN
            put item 2 of tLine into sDays[sDayN]["date"]
            put item 5 of tLine into sDays[sDayN]["x0"]
            put item 6 of tLine into sDays[sDayN]["z0"]
            put item 7 of tLine into sDays[sDayN]["x1"]
            put item 8 of tLine into sDays[sDayN]["z1"]
            put item 9 of tLine into sDays[sDayN]["n"]
            put item 10 of tLine into sDays[sDayN]["label"]
            -- the calendar's bounds (the middle of the whole view)
            if sDayN is 1 then
               put item 5 of tLine into sMid["x0"]
               put item 6 of tLine into sMid["z0"]
               put item 7 of tLine into sMid["x1"]
               put item 8 of tLine into sMid["z1"]
            end if
            put min(sMid["x0"], item 5 of tLine) into sMid["x0"]
            put min(sMid["z0"], item 6 of tLine) into sMid["z0"]
            put max(sMid["x1"], item 7 of tLine) into sMid["x1"]
            put max(sMid["z1"], item 8 of tLine) into sMid["z1"]
            break
         case "plot"
            add 1 to sPlotN
            put item 2 of tLine into sPlots[sPlotN]["id"]
            put item 5 of tLine into sPlots[sPlotN]["x0"]
            put item 6 of tLine into sPlots[sPlotN]["z0"]
            put item 7 of tLine into sPlots[sPlotN]["x1"]
            put item 8 of tLine into sPlots[sPlotN]["z1"]
            put item 9 of tLine into sPlots[sPlotN]["cx"]
            put item 10 of tLine into sPlots[sPlotN]["cz"]
            put item 11 of tLine into sPlots[sPlotN]["commits"]
            put item 12 of tLine into sPlots[sPlotN]["buildings"]
            put item 13 of tLine into sPlots[sPlotN]["repos"]
            put item 15 of tLine into sPlots[sPlotN]["start"]
            put item 16 of tLine into sPlots[sPlotN]["end"]
            put sPlotN into tPlotOf[item 2 of tLine]
            break
         case "block"
            add 1 to sBlockN
            put tPlotOf[item 2 of tLine] into sBlocks[sBlockN]["plot"]
            put item 3 of tLine into sBlocks[sBlockN]["repo"]
            put item 4 of tLine into sBlocks[sBlockN]["system"]
            put item 5 of tLine into sBlocks[sBlockN]["x0"]
            put item 6 of tLine into sBlocks[sBlockN]["z0"]
            put item 7 of tLine into sBlocks[sBlockN]["lots"]
            break
         case "building"
            add 1 to sBldN
            put tPlotOf[item 2 of tLine] into sBld[sBldN]["plot"]
            put item 3 of tLine into sBld[sBldN]["x"]
            put item 4 of tLine into sBld[sBldN]["z"]
            set the itemDel to comma
            repeat with i = 1 to the number of items of tCols
               put item i of tCols into tP
               set the itemDel to tab
               put item (i + 4) of tLine into sBld[sBldN][tP]
               set the itemDel to comma
            end repeat
            set the itemDel to tab
            put item 5 to -1 of tLine into sBld[sBldN]["line"]
            put sBld[sBldN]["height"] * kStorey into sBld[sBldN]["h"]
            break
         case "road"
            add 1 to sRoadN
            put item 2 of tLine into sRoads[sRoadN]["repo"]
            put item 3 of tLine into sRoads[sRoadN]["system"]
            put item 7 of tLine into sRoads[sRoadN]["points"]
            break
      end switch
   end repeat
   set the itemDel to comma
end VGrid.Load

-------------------------------------------------------------------- the ground and the roads (built once)

-- a flat rectangle on the ground into a mesh (four lines)
on VGrid.AddRect @xMesh, pX0, pZ0, pX1, pZ1
   local tI
   Mesh.AddVertex xMesh, pX0, 0, pZ0
   put the result into tI
   Mesh.AddVertex xMesh, pX1, 0, pZ0
   Mesh.AddVertex xMesh, pX1, 0, pZ1
   Mesh.AddVertex xMesh, pX0, 0, pZ1
   Mesh.AddLine xMesh, tI, tI + 1
   Mesh.AddLine xMesh, tI + 1, tI + 2
   Mesh.AddLine xMesh, tI + 2, tI + 3
   Mesh.AddLine xMesh, tI + 3, tI
end VGrid.AddRect

-- the day cells (lit ones and empty ones): two meshes in world coordinates
on VGrid.BuildGround
   local tDays, tEmpty, i
   put Mesh.New() into tDays
   put Mesh.New() into tEmpty
   repeat with i = 1 to sDayN
      if sDays[i]["n"] > 0 then
         VGrid.AddRect tDays, sDays[i]["x0"], sDays[i]["z0"], sDays[i]["x1"], sDays[i]["z1"]
      else
         VGrid.AddRect tEmpty, sDays[i]["x0"], sDays[i]["z0"], sDays[i]["x1"], sDays[i]["z1"]
      end if
   end repeat
   Mesh.Define "VGrid.Days", tDays
   put Entity.Spawn("VGrid.Days", 0, 0, 0, kDayColour) & return into sGroundIds
   if tEmpty["count"] > 0 then
      Mesh.Define "VGrid.Empty", tEmpty
      put Entity.Spawn("VGrid.Empty", 0, 0, 0, kEmptyDay) & return after sGroundIds
   end if
end VGrid.BuildGround

-- every road, one mesh a system (five colours), a little above the ground. A point or a line two roads share
-- (a road's way into a block is the next road's way out) goes in once: fewer to turn and draw every frame
on VGrid.BuildRoads
   local tMesh, i, tSys, tPts, j, tI, tPrev, tRow, tKey, tAt, tSeen
   repeat with i = 1 to sRoadN
      put sRoads[i]["system"] into tSys
      if tMesh[tSys] is empty then put Mesh.New() into tMesh[tSys]
      put sRoads[i]["points"] into tPts
      put empty into tPrev
      repeat with j = 1 to the number of words of tPts
         put word j of tPts into tRow
         if tAt[tSys][tRow] is empty then
            Mesh.AddVertex tMesh[tSys], item 1 of tRow, -8, item 2 of tRow
            put the result into tAt[tSys][tRow]
         end if
         put tAt[tSys][tRow] into tI
         if tPrev is a number and tPrev is not tI then
            if tSeen[tSys][min(tPrev, tI) & "-" & max(tPrev, tI)] is empty then
               Mesh.AddLine tMesh[tSys], tPrev, tI
               put true into tSeen[tSys][min(tPrev, tI) & "-" & max(tPrev, tI)]
            end if
         end if
         put tI into tPrev
      end repeat
   end repeat
   set the itemDel to "|"
   repeat for each line tRow in VGrid.Rows(kRoadColours, ";")
      put item 1 of tRow into tSys
      if tMesh[tSys] is empty then next repeat
      put "VGrid.Road." & tSys into tKey
      Mesh.Define tKey, tMesh[tSys]
      put Entity.Spawn(tKey, 0, 0, 0, item 2 of tRow) & return after sRoadIds
   end repeat
   set the itemDel to comma
end VGrid.BuildRoads

-------------------------------------------------------------------- the session you are on

-- go to session pN: its city in full, every other one as sticks; the camera over its plot
on VGrid.FocusOn pN
   local tId, tI
   put max(1, min(sPlotN, pN)) into sFocus
   put empty into sPick
   VGrid.ClearMsg
   put empty into sMsgUntil
   repeat for each line tId in sFocusIds
      Entity.Kill tId
   end repeat
   put empty into sFocusIds
   repeat for each line tId in sStickIds
      Entity.Kill tId
   end repeat
   put empty into sStickIds
   -- the old session's labels go; the new one's blocks and buildings listed once (the labels walk only these)
   repeat for each item tId in sHereBlocks
      HUD.Remove "VGrid.Repo" & tId
   end repeat
   repeat for each item tId in sHereBld
      HUD.Remove "VGrid.Name" & tId
   end repeat
   put empty into sHereBlocks
   put empty into sHereBld
   repeat with tI = 1 to sBlockN
      if sBlocks[tI]["plot"] is sFocus then put tI & comma after sHereBlocks
   end repeat
   repeat with tI = 1 to sBldN
      if sBld[tI]["plot"] is sFocus then put tI & comma after sHereBld
   end repeat
   delete char -1 of sHereBlocks
   delete char -1 of sHereBld
   VGrid.BuildSticks
   VGrid.BuildFocus
   put sPlots[sFocus]["cx"] into sTX
   put sPlots[sFocus]["cz"] into sTZ
   if sWhole then
      put false into sWhole
      VGrid.UseView 1
   end if
   VGrid.Camera
   VGrid.Header
end VGrid.FocusOn

-- every building not in the session you are on: one line from its foot to its roof, a mesh a colour
on VGrid.BuildSticks
   local tMesh, n, tC, tI, tRow, tKey
   repeat with n = 1 to sBldN
      if sBld[n]["plot"] is sFocus then next repeat
      put sBld[n]["colour"] into tC
      if tMesh[tC] is empty then put Mesh.New() into tMesh[tC]
      Mesh.AddVertex tMesh[tC], sBld[n]["x"], 0, sBld[n]["z"]
      put the result into tI
      Mesh.AddVertex tMesh[tC], sBld[n]["x"], 0 - sBld[n]["h"], sBld[n]["z"]
      Mesh.AddLine tMesh[tC], tI, tI + 1
   end repeat
   set the itemDel to "|"
   repeat for each line tRow in VGrid.Rows(kColours, ";")
      if tMesh[item 1 of tRow] is empty then next repeat
      put "VGrid.Sticks." & item 1 of tRow into tKey
      Mesh.Define tKey, tMesh[item 1 of tRow]
      put Entity.Spawn(tKey, 0, 0, 0, VGrid.Dim(item 2 of tRow, 0.55)) & return after sStickIds
   end repeat
   set the itemDel to comma
end VGrid.BuildSticks

-- the session's buildings as the VectorMap card draws them: a Lean box each + a spike a beacon
on VGrid.BuildFocus
   local n, tSide, tH, tStyle, tMesh, tKey, i, tDeep, tGrid, tLit, tDim, tDay
   -- its blocks, brighter than the others
   -- block outlines only on the day you are on (every block everywhere costs too much a frame): yours lit
   put Mesh.New() into tLit
   put Mesh.New() into tDim
   put char 1 to 10 of sPlots[sFocus]["id"] into tDay
   repeat with i = 1 to sBlockN
      if char 1 to 10 of sPlots[sBlocks[i]["plot"]]["id"] is not tDay then next repeat
      put (sBlocks[i]["lots"] + kLotsAcross - 1) div kLotsAcross into tDeep
      if sBlocks[i]["plot"] is sFocus then
         VGrid.AddRect tLit, sBlocks[i]["x0"] - 20, sBlocks[i]["z0"] - 20, \
               sBlocks[i]["x0"] + kLotsAcross * kLot + 20, sBlocks[i]["z0"] + tDeep * kLot + 20
      else
         VGrid.AddRect tDim, sBlocks[i]["x0"], sBlocks[i]["z0"], \
               sBlocks[i]["x0"] + kLotsAcross * kLot, sBlocks[i]["z0"] + tDeep * kLot
      end if
   end repeat
   Mesh.Define "VGrid.LitBlocks", tLit
   put Entity.Spawn("VGrid.LitBlocks", 0, 0, 0, "#5C8CD0") & return after sFocusIds
   if tDim["count"] > 0 then
      Mesh.Define "VGrid.DayBlocks", tDim
      put Entity.Spawn("VGrid.DayBlocks", 0, 0, 0, kBlockColour) & return after sFocusIds
   end if
   repeat with n = 1 to sBldN
      if sBld[n]["plot"] is not sFocus then next repeat
      put VGrid.Side(sBld[n]) into tSide
      put sBld[n]["h"] into tH
      put "#" into tGrid
      put Lean.Style("posts=corners|layers=0," & round(tH * 100 / tSide)) into tStyle
      put Lean.Walls(tGrid, tSide, tStyle) into tMesh
      VGrid.Beacons tMesh, sBld[n], tH, tSide
      put "VGrid.B" & n into tKey
      Mesh.Define tKey, tMesh
      put Entity.Spawn(tKey, sBld[n]["x"], 0, sBld[n]["z"], VGrid.Colour(sBld[n])) into sBld[n]["id"]
      put sBld[n]["id"] & return after sFocusIds
   end repeat
end VGrid.BuildFocus

-- the building's width: wider for more files changed (a lot is kLot)
function VGrid.Side pRow
   local tF
   put pRow["footprint"] into tF
   if tF is not a number then put 1 into tF
   return round(kLot * (0.42 + 0.08 * min(tF, 6)))
end VGrid.Side

-- one thin spike above the roof for each beacon, side by side
on VGrid.Beacons @xMesh, pRow, pH, pSide
   local tN, i, tX, tI
   if pRow["beacons"] is empty then exit VGrid.Beacons
   put the number of items of pRow["beacons"] into tN
   repeat with i = 1 to tN
      put (i - (tN + 1) / 2) * pSide / (tN + 1) into tX
      Mesh.AddVertex xMesh, tX, 0 - pH, 0
      put the result into tI
      Mesh.AddVertex xMesh, tX, 0 - pH - kStorey * 3, 0
      Mesh.AddLine xMesh, tI, tI + 1
   end repeat
end VGrid.Beacons

-- the Project Map colour, dimmer for work done earlier in the session
function VGrid.Colour pRow
   local tHex, tRow, tGlow
   set the itemDel to "|"
   put "#FFFFFF" into tHex
   repeat for each line tRow in VGrid.Rows(kColours, ";")
      if item 1 of tRow is pRow["colour"] then put item 2 of tRow into tHex
   end repeat
   set the itemDel to comma
   put pRow["glow"] into tGlow
   if tGlow is not a number then put 1 into tGlow
   return VGrid.Dim(tHex, 0.45 + 0.55 * tGlow)
end VGrid.Colour

function VGrid.Dim pHex, pF
   local tOut, i, tV
   put "#" into tOut
   repeat with i = 0 to 2
      put baseConvert(char (2 + i * 2) to (3 + i * 2) of pHex, 16, 10) into tV
      put format("%02X", min(255, round(tV * pF))) after tOut
   end repeat
   return tOut
end VGrid.Dim

function VGrid.Rows pText, pSep
   replace pSep with return in pText
   return pText
end VGrid.Rows

-------------------------------------------------------------------- the view

on VGrid.UseView pN
   local tRow
   put pN into sView
   set the itemDel to "|"
   put line pN of VGrid.Rows(kViews, ";") into tRow
   put item 2 of tRow * pi / 180 into sA
   put item 3 of tRow into sPitch
   set the itemDel to comma
   put 0.9 into sZoom
   put true into sMoved
end VGrid.UseView

-- W: the whole calendar from straight above
on VGrid.Whole
   put true into sWhole
   put (sMid["x0"] + sMid["x1"]) / 2 into sTX
   put (sMid["z0"] + sMid["z1"]) / 2 into sTZ
   put 0 into sA
   put 86 into sPitch
   put 2 into sView
   put 7 * sGrid["cellW"] / sGrid["plotW"] * 0.62 into sZoom
   VGrid.Camera
end VGrid.Whole

-- the camera rides a sphere round the point it looks at (up is -Y)
on VGrid.Camera
   local tD, tP, tX, tY, tZ
   put sGrid["plotW"] * sZoom into tD
   put sPitch * pi / 180 into tP
   put tD * cos(tP) * sin(sA) into tX
   put 0 - tD * cos(tP) * cos(sA) into tZ
   put 0 - tD * sin(tP) into tY
   Camera.SetPosition sTX + tX, tY, sTZ + tZ
   Camera.SetLook atan2(0 - tX, 0 - tZ), 0 - atan2(0 - tY, sqrt(tX * tX + tZ * tZ))
   put true into sMoved
end VGrid.Camera

-- a label centred on a world point (gone when the point is behind the camera or off the screen)
on VGrid.Label pId, pText, pX, pY, pZ, pSize, pDY
   local tS
   put Camera.WorldToScreen(pX, pY, pZ) into tS
   if tS is empty or item 1 of tS < -200 or item 1 of tS > the width of this card + 200 or \
         item 2 of tS < -50 or item 2 of tS > the height of this card + 50 then
      HUD.Remove pId
      exit VGrid.Label
   end if
   HUD.Set pId, pText, round(item 1 of tS - the length of pText * pSize / 2), round(item 2 of tS + pDY), pSize
end VGrid.Label

function VGrid.Short pRepo
   local tRow
   set the itemDel to "|"
   repeat for each line tRow in VGrid.Rows(kShort, ";")
      if item 1 of tRow is pRepo then return item 2 of tRow
   end repeat
   return VGrid.Plain(pRepo)
end VGrid.Short

-- the vector font has letters, digits and : - + . ! / ^ only
function VGrid.Plain pText
   replace "_" with " " in pText
   replace "," with " " in pText
   replace "(" with empty in pText
   replace ")" with empty in pText
   replace "'" with empty in pText
   replace quote with empty in pText
   return toUpper(pText)
end VGrid.Plain

-- the day names over the calendar; the repo names of the session you are on (not from far away)
on VGrid.Labels
   local i, n, tNear, tFar, tX, tDZ
   -- near: "WED 11 NOV" in the cell's top left corner; far (the whole calendar): "11 NOV" over the middle of the
   -- cell and the weekday once, over the first week
   put (sZoom > 4) into tFar
   repeat with i = 1 to sDayN
      if tFar then
         put (sDays[i]["x0"] + sDays[i]["x1"]) / 2 into tX
         VGrid.Label "VGrid.Day" & i, word 2 to 3 of sDays[i]["label"], tX, 0, sDays[i]["z1"] - 900, 7, 0
         if i <= 7 then
            VGrid.Label "VGrid.Wday" & i, word 1 of sDays[i]["label"], tX, 0, sDays[i]["z1"] + 3000, 8, 0
         end if
      else
         -- only the days near the point you look at: far ones pile up on the horizon
         put (sDays[i]["x0"] + sDays[i]["x1"]) / 2 - sTX into tX
         put (sDays[i]["z0"] + sDays[i]["z1"]) / 2 - sTZ into tDZ
         if sqrt(tX * tX + tDZ * tDZ) < sGrid["cellW"] * max(1.3, sZoom * 0.8) then
            VGrid.Label "VGrid.Day" & i, sDays[i]["label"], sDays[i]["x0"] + 1800, 0, sDays[i]["z1"] - 900, 8, 0
         else
            HUD.Remove "VGrid.Day" & i
         end if
         if i <= 7 then HUD.Remove "VGrid.Wday" & i
      end if
   end repeat
   put (sZoom < 2.5) into tNear
   repeat for each item i in sHereBlocks
      if tNear then
         VGrid.Label "VGrid.Repo" & i, VGrid.Short(sBlocks[i]["repo"]), sBlocks[i]["x0"] + kLotsAcross * kLot / 2, \
               0, sBlocks[i]["z0"] - 160, 8, 0
      else
         HUD.Remove "VGrid.Repo" & i
      end if
   end repeat
   repeat for each item n in sHereBld
      if sNames and tNear then
         VGrid.Label "VGrid.Name" & n, VGrid.Plain(sBld[n]["label"]), sBld[n]["x"], 0 - sBld[n]["h"], sBld[n]["z"], 6, -10
      else
         HUD.Remove "VGrid.Name" & n
      end if
   end repeat
   put false into sMoved
end VGrid.Labels

-------------------------------------------------------------------- picking

-- the building of the session you are on nearest the click (its foot, middle or roof), or 0
function VGrid.PickAt pX, pY
   local n, tBest, tD, tS, tY, tDist
   put 0 into tBest
   put kPickPx * kPickPx into tD
   repeat for each item n in sHereBld
      repeat for each item tY in "0,0.5,1"
         put Camera.WorldToScreen(sBld[n]["x"], 0 - sBld[n]["h"] * tY, sBld[n]["z"]) into tS
         if tS is empty then next repeat
         put (item 1 of tS - pX) ^ 2 + (item 2 of tS - pY) ^ 2 into tDist
         if tDist < tD then
            put tDist into tD
            put n into tBest
         end if
      end repeat
   end repeat
   return tBest
end VGrid.PickAt

-- the other session whose plot middle is nearest the click on screen, or 0
function VGrid.PlotAt pX, pY
   local i, tBest, tD, tS, tDist
   put 0 into tBest
   put kPlotPx * kPlotPx into tD
   repeat with i = 1 to sPlotN
      if i is sFocus then next repeat
      put Camera.WorldToScreen(sPlots[i]["cx"], 0, sPlots[i]["cz"]) into tS
      if tS is empty then next repeat
      put (item 1 of tS - pX) ^ 2 + (item 2 of tS - pY) ^ 2 into tDist
      if tDist < tD then
         put tDist into tD
         put i into tBest
      end if
   end repeat
   return tBest
end VGrid.PlotAt

on VGrid.Select pN
   if sPick is a number then Entity.SetColor sBld[sPick]["id"], VGrid.Colour(sBld[sPick])
   if pN is 0 or pN is empty then
      put empty into sPick
      VGrid.Say "CLICK A BUILDING FOR ITS LINE, OR ANOTHER PLOT TO GO THERE."
      exit VGrid.Select
   end if
   put pN into sPick
   Entity.SetColor sBld[pN]["id"], "#FFFFFF"
   VGrid.Info pN
end VGrid.Select

-- the building's line of the table, in words
on VGrid.Info pN
   local tR, tText
   put sBld[pN] into tR
   put tR["concept"] & " / " & tR["feature"] & " :: " & tR["system"] && tR["kind"] into tText
   put " :: " & VGrid.Meaning(tR["colour"]) && tR["commits"] && "COMMITS" && tR["lines"] && "LINES" && \
         tR["footprint"] && "FILES" && tR["height"] && "STOREYS LAST" && tR["last"] after tText
   put " :: " & tR["note"] after tText
   if tR["beacons"] is not empty then put " :: BEACONS" && tR["beacons"] after tText
   VGrid.Say tText, true
end VGrid.Info

function VGrid.Meaning pColour
   switch pColour
      case "gold"
         return "GOLD: MERGED."
      case "green"
         return "GREEN: ON MAIN."
      case "hotpink"
         return "HOT PINK: WAITED FOR YOUR LOOK."
      case "red"
         return "RED: NAMES AN OPEN ISSUE."
   end switch
   return toUpper(pColour) & "."
end VGrid.Meaning

-------------------------------------------------------------------- words on the screen

on VGrid.Header
   local tP
   put sPlots[sFocus] into tP
   HUD.Set "VGrid.Title", "VECTORGRID" && sGrid["sessions"] && "SESSIONS" && sGrid["buildings"] && "BUILDINGS" && \
         sGrid["roads"] && "ROADS", 12, 12, 10
   HUD.Set "VGrid.Session", "SESSION" && sFocus && "OF" && sPlotN & ":" && tP["start"] && "TO" && tP["end"] && \
         " " && tP["commits"] && "COMMITS" && tP["buildings"] && "BUILDINGS" && tP["repos"] && "REPOS", 12, 28, 7
   HUD.Set "VGrid.Help", "ROADS: ENGINES BLUE  GAMES ORANGE  BLOCKS VIOLET  TOOLS YELLOW  SYSTEM GREY", 12, 40, 7
   VGrid.Stat
end VGrid.Header

on VGrid.Stat
   local tView, tNames
   set the itemDel to "|"
   put item 1 of line sView of VGrid.Rows(kViews, ";") into tView
   set the itemDel to comma
   if sWhole then put "WHOLE" into tView
   if sNames is true then
      put "ON" into tNames
   else
      put "OFF" into tNames
   end if
   HUD.Set "VGrid.Stat", "FPS" && sFPS && " VIEW" && tView && " L NAMES" && tNames, 12, 52, 7
end VGrid.Stat

-- a few short lines at the bottom (pStay: until the next pick, not a few seconds); "::" breaks a line
on VGrid.Say pText, pStay
   local tWord, tCur, tN, tLines, i
   put false into bStill
   VGrid.ClearMsg
   put VGrid.Plain(pText) into pText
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
   -- above the bottom: the Game Player's own frame-rate lines sit in the bottom left
   repeat with i = 1 to tN
      HUD.Set "VGrid.Msg" & i, tLines[i], 12, the height of this card - kMsgUp - (tN - i) * 14, 8
   end repeat
   if pStay is true then
      put empty into sMsgUntil
   else
      put sTicks + 150 into sMsgUntil
   end if
end VGrid.Say

on VGrid.ClearMsg
   local i
   repeat with i = 1 to 8
      HUD.Remove "VGrid.Msg" & i
   end repeat
end VGrid.ClearMsg

-------------------------------------------------------------------- the loop

-- true once a press (held keys count once)
function VGrid.Pressed pCode, pKeys
   return pCode is among the items of pKeys and pCode is not among the items of sKeysWas
end VGrid.Pressed

on Game.OnUpdate
   local tKeys, tNow, tStep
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
   -- 65361 left, 65363 right, 65362 up, 65364 down; 61 / 43 = and + zoom in; 45 minus; 65365 / 65366 page up / down
   if 65361 is among the items of tKeys then subtract tStep from sA
   if 65363 is among the items of tKeys then add tStep to sA
   if 65362 is among the items of tKeys then put min(89, sPitch + 1) into sPitch
   if 65364 is among the items of tKeys then put max(4, sPitch - 1) into sPitch
   if 61 is among the items of tKeys or 43 is among the items of tKeys or 65365 is among the items of tKeys then put max(0.15, sZoom * 0.97) into sZoom
   if 45 is among the items of tKeys or 65366 is among the items of tKeys then put min(40, sZoom / 0.97) into sZoom
   -- N / P: next / previous session, V: view, W: whole calendar, L: names (once a press)
   if VGrid.Pressed(110, tKeys) then VGrid.FocusOn (sFocus mod sPlotN) + 1
   if VGrid.Pressed(112, tKeys) then VGrid.FocusOn ((sFocus + sPlotN - 2) mod sPlotN) + 1
   if VGrid.Pressed(118, tKeys) then
      if sWhole then
         put false into sWhole
         put sPlots[sFocus]["cx"] into sTX
         put sPlots[sFocus]["cz"] into sTZ
         -- back from the whole calendar: the first view over the session
         VGrid.UseView 1
      else
         VGrid.UseView (sView mod 3) + 1
      end if
      VGrid.Stat
   end if
   if VGrid.Pressed(119, tKeys) then
      VGrid.Whole
      VGrid.Stat
   end if
   if VGrid.Pressed(108, tKeys) then
      put not sNames into sNames
      put true into sMoved
      VGrid.Stat
   end if
   put tKeys into sKeysWas
   if tKeys is not empty then VGrid.Camera
   if sMoved then VGrid.Labels
   -- the frame rate over each second of moving frames
   add 1 to sFrames
   put the milliseconds into tNow
   if sStamp is empty then put tNow into sStamp
   if tNow - sStamp >= 1000 then
      if tNow - sStamp < 2500 then
         put round(sFrames * 1000 / (tNow - sStamp)) into sFPS
         VGrid.Stat
      end if
      put 0 into sFrames
      put tNow into sStamp
   end if
   if sMsgUntil is a number and sTicks > sMsgUntil then
      VGrid.ClearMsg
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
   local tN
   put false into bStill
   put 0 into sTicks
   put VGrid.PickAt(pX, pY) into tN
   if tN > 0 then
      VGrid.Select tN
      exit Game.OnClick
   end if
   put VGrid.PlotAt(pX, pY) into tN
   if tN > 0 then
      VGrid.FocusOn tN
      VGrid.Say "SESSION" && sPlots[tN]["start"]
      exit Game.OnClick
   end if
   VGrid.Select 0
end Game.OnClick

on Game.OnPause
end Game.OnPause

on Game.OnResume
   put false into bStill
   put true into sMoved
end Game.OnResume

-------------------------------------------------------------------- test hooks

on VGrid.TestKeys pList
   put pList into sTest
end VGrid.TestKeys

-- the session to start on (set before Game.OnStart; empty: the newest)
on VGrid.TestStart pN
   put pN into sStartAt
end VGrid.TestStart

-- where building n stands on the screen ("x,y" of its middle), for a click test
function VGrid.Where pN
   return Camera.WorldToScreen(sBld[pN]["x"], 0 - sBld[pN]["h"] / 2, sBld[pN]["z"])
end VGrid.Where

-- where plot n's middle is on the screen
function VGrid.PlotWhere pN
   return Camera.WorldToScreen(sPlots[pN]["cx"], 0, sPlots[pN]["cz"])
end VGrid.PlotWhere

-- the first building of the session you are on (0: none)
function VGrid.FirstHere
   local n
   repeat with n = 1 to sBldN
      if sBld[n]["plot"] is sFocus then return n
   end repeat
   return 0
end VGrid.FirstHere

-- for a speed test: take away "roads", "ground" or "sticks"
on VGrid.TestHide pWhat
   local tId, tList
   switch pWhat
      case "roads"
         put sRoadIds into tList
         put empty into sRoadIds
         break
      case "ground"
         put sGroundIds into tList
         put empty into sGroundIds
         break
      case "sticks"
         put sStickIds into tList
         put empty into sStickIds
         break
   end switch
   repeat for each line tId in tList
      Entity.Kill tId
   end repeat
end VGrid.TestHide

function VGrid.State
   return "sessions" && sPlotN && "days" && sDayN && "buildings" && sBldN && "blocks" && sBlockN && "roads" && sRoadN && \
         "focus" && sFocus && "id" && sPlots[sFocus]["id"] && "drawn" && the number of lines of sFocusIds && \
         "pick" && sPick && "names" && sNames && "view" && sView && "whole" && sWhole && "yaw" && round(sA, 2) && \
         "pitch" && sPitch && "zoom" && round(sZoom, 2) && "fps" && sFPS
end VGrid.State

function VGrid.Picked
   if sPick is not a number then return empty
   return sBld[sPick]["line"]
end VGrid.Picked
