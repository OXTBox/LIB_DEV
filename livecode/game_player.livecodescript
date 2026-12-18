######################################################################################
## STACK SCRIPT: "GamePlayer"  (LIB_DEV, 11 14 2026)
## One game in its own window, made by the Game_Player app (GameLaunch GL.Open), which the
## GAME_Browser starts as its own program for each game. Each window is a new
## stack "Play <Game>" whose card is "Play.<Game>" holding the game's card script, exactly as
## on a Vibecode3D Play card. The engine is the Vibecode3D engine as a library
## (xt3D_Raylib_Livecode_Bridge/testbench/vibe_engine_xt3d.livecodescript: the owner's whole
## engine with its drawing handed to the host); this script owns the timer and draws the
## frame with LiveCode line graphics, one graphic per colour.
##
## In the window
##   ... (top right)   Pause / Resume, Reset, Levels > 1..n, Controls... (a game with an
##                     actions file: LIB_INPUT), Quit
##   Escape            pause / resume (the engine never closes the window)
##   ` or F2           game notes (LIB_GAMES/tools/GameNotes), as in Vibecode3D
##   F4 or ... > Console   the console (22 Nov 2026, LIB_ig3d lib_console, as in iGame3D XT and the
##                     xt3d bench): lower left, typing fills in engine names, Tab = a menu of what fits,
##                     Return runs the line in this window, Up/Down the lines before. While the line has
##                     the keyboard the game waits; Escape or a click on the game gives the keys back.
##   Tab               the console's only while its line has the keyboard (or no game plays): a game
##                     that plays keeps Tab (ISSUES 0015)
## The loading screen (LIB_LOADING_SCREEN lib_loading, 22 Nov 2026): the first level, Reset and the
## Levels menu go through it (burn, green text, reveal); a game that calls Loading.Go does too.
## While it is up the game is not stepped (no Game.OnUpdate); it is still drawn. No library: as before.
## The pause screen (LIB_SCREENS lib_screens, 29 Nov 2026, tube s1-01): Escape and ... > Pause show RESUME /
## EXIT over the dimmed game (Up / Down, Return, or a click). No OPTIONS there (the owner, 29 Nov): the
## options are a line in the ... menu (full screen, window size), from LIB_SCREENS too.
## The ... menu (29 Nov 2026, the owner's rule): the "..." on the card is a graphic (PlayerMenuDots) in a
## colour that stands out from the game's background (white on dark, black on light); a click on it pops up
## the real menu, a hidden button (PlayerMenu) left in the theme's own look with black words, so the menu
## always reads as a menu whatever the game looks like.
## Pauses the player makes itself (in the background, Sounds..., Controls...) keep the plain message. No
## library: the plain PAUSED message, as before.
## Status and message lines are made when first needed (Player.Status, Player.Message),
## never left on the card as fixed objects.
## One game per Game_Player app (the engine keeps its state in globals); closing the window
## quits that app.
## Custom properties set by GL.Open: uGame (name), uScriptFile, uPrefix (for
## <Prefix>.StartLevel), uLevels (count, 0 = no level menu), uQuitOnClose.
######################################################################################

global gSceneObjects, bPaused, bPlaying, bStill, gV3DTickMS   -- gV3DTickMS: a game's own frame time (ms), else kTickMS

constant kTickMS = 33          -- draw once per engine step (the game only changes every 33 ms)
constant kPausedMS = 100       -- paused: no drawing, just look for the resume ten times a second
constant kStillMS = 50         -- still (bStill, set by the game): no step, no drawing until a key or the mouse
constant kMenuH = 22

local sAway        -- true while the program is in the background and this player paused it
local sMovingFPS   -- the frame rate the last time it moved (shown while at rest)
local sTickMsg, sRunning, sGfx, sGfxCount, sBG, sFrames, sFPSTick, sFPS, sMsgEnd, sEnded
local sLevel
local sInput      -- true when the game has an actions file and LIB_INPUT read it (Player.LoadInput)
local sConLoaded  -- true once lib_console was looked for (Player.ConsoleLoad); sConWhy: why there is none
local sConWhy
local sLoad       -- true when lib_loading is in use (Player.LoadLoading)
local sScreens    -- true when lib_screens is in use (Player.LoadScreens)
local sPauseFile  -- true while the pause screen shows from a menu file (s1-16, Player.ScreensUp)
local sApplied    -- true once this window took the saved options (LIB_CONFIG; once, not on Reset or Levels)
local sFx, sFxAny, sFxSigs, sFxSigGlow      -- ef-01: effects per object / kind (Player.FxLoad), and their worked out signatures
local sFxSlot, sFxSlotKey, sFxCount          -- which "VB_FX_n" graphic a batch with effects has
local sFxKind, sFxObject, sGlowUser          -- who the Effects page is for now; true: the user's own Glow is on
local sSmooth, sEffects   -- s1-17: the Screen page's Antialias (the view's lines smoothed) and Effects (particles); empty = on

-------------------------------------------------------------------- start / stop

-- the engine library is in every message path and its preOpenStack starts the whole
-- Vibecode3D app (APP.init, a first game.update before Game.OnStart): stop it here
on preOpenStack
end preOpenStack

-- pNoScreen true: the caller puts up the loading screen itself (Player.GoLevel)
on Player.Start pNoScreen
   local tErr
   Player.StopTimer
   Player.UseMe
   put false into bStill
   put empty into sEnded
   Player.LoadInput
   Player.LoadLoading
   Player.LoadScreens
   Player.ScreensDown
   Player.ApplyOptions
   if sLoad then
      -- a game still open (Reset): its last level goes into the play record as left
      Loading.Host the long id of card 1 of me, the uPrefix of me, Player.ViewRect(), the uGame of me
      if pNoScreen is not true then Loading.Begin 1, "start", false
   end if
   -- the engine contract: Engine.Info("edition") and Engine.Has() answer from these
   global gV3DEdition, gV3DHas
   put "XT" into gV3DEdition
   put empty into gV3DHas
   Player.SoundStart
   Player.ApplyHiding
   Player.ApplyLook
   Player.FxLoad
   try
      Vibe.Begin Player.ViewRect()
      dispatch "Game.OnStart" to card 1 of me
      Vibe.Go
   catch tErr
      Player.Failed tErr, "starting"
      exit Player.Start
   end try
   Player.ApplyGlow
   put 1 into sLevel
   put true into sRunning
   put 0 into sFrames
   put the milliseconds into sFPSTick
   Player.BuildMenu
   Player.Message the uGame of me, 1500
   try
      Audio.StartMusic
   catch tErr
   end try
   Player.Tick
end Player.Start

-- sound and music (ISSUES 0013): the engine's players, made on this window's card from the
-- game's own Audio folder or the shared kit (LIB_SFX/kit). No sound files: plays on silent.
command Player.SoundStart
   global gV3DHas
   local tErr
   try
      Audio.StopMusic
      if Audio.Hosted() then
         -- LIB_AUDIO (GL.Audio): the sounds are filling already, one per tick
         put "sound,music" into gV3DHas
      else
         Audio.Init
         if Audio.Types() is not empty then put "sound" into item (the number of items of gV3DHas + 1) of gV3DHas
         if Audio.Songs() is not empty then put "music" into item (the number of items of gV3DHas + 1) of gV3DHas
      end if
   catch tErr
      Player.LogError tErr, "loading sounds"
   end try
end Player.SoundStart

on Player.Reset
   Player.Start
end Player.Reset

-- a level from the ... menu: restart the game, then the game's own <Prefix>.StartLevel n
-- (with the loading screen: the picture is taken first, the level is built behind the screen)
on Player.GoLevel pLevel
   local tErr
   Player.ScreensDown        -- before the loading screen takes its picture
   if sLoad and the uPrefix of me is not empty then
      Loading.Begin pLevel, "level", true
      Player.Start true
      exit Player.GoLevel
   end if
   Player.Start
   if the uPrefix of me is empty then exit Player.GoLevel
   try
      dispatch (the uPrefix of me & ".StartLevel") to card 1 of me with pLevel
   catch tErr
      Player.Failed tErr, "going to level" && pLevel
      exit Player.GoLevel
   end try
   put pLevel into sLevel
   Player.Message "LEVEL" && pLevel, 1500
end Player.GoLevel

-- pScreen true (Escape, ... > Pause): the pause screen when LIB_SCREENS is in use
on Player.TogglePause pScreen
   if sRunning is not true then exit Player.TogglePause
   Player.UseMe
   if bPaused is true then
      put false into bPaused
      Player.ScreensDown
      try
         Audio.ResumeMusic
      catch tErr
      end try
      dispatch "Game.OnResume" to card 1 of me
      Player.Message empty
   else
      put true into bPaused
      try
         Audio.PauseMusic
      catch tErr
      end try
      dispatch "Game.OnPause" to card 1 of me
      if pScreen is true and sScreens then
         Player.Message empty
         Player.ScreensUp
      else
         Player.Message "PAUSED   (Escape to go on,  ... for Reset / Levels / Quit)", 0
      end if
   end if
   Player.BuildMenu
end Player.TogglePause

on Player.Quit
   close me
end Player.Quit

-- end the game but keep the window (LIB_HOWTO: picking another step must not make the
-- window vanish); pText is shown in it. Player.Start plays the card script again.
command Player.Halt pText
   local tErr
   Player.StopTimer
   Player.LoadingEnd "quit"
   Player.ScreensDown
   if sRunning is true then
      put false into sRunning
      Player.UseMe
      try
         if Vibe.Playing() then Game.Exit
         Audio.StopMusic
      catch tErr
      end try
   end if
   put true into sEnded
   Player.Message pText, 0
end Player.Halt

on closeStack
   local tErr
   Player.StopTimer
   Player.LoadingEnd "quit"
   Player.ScreensDown
   if sRunning is true then
      put false into sRunning
      Player.UseMe
      try
         if Vibe.Playing() then Game.Exit
         Audio.StopMusic
      catch tErr
      end try
   end if
   -- the Game_Player app: this window was its only job, so end the program now (a message
   -- sent to this window would never arrive: destroyStack removes it as it closes)
   if the uQuitOnClose of me is true and the environment is "standalone application" then quit
   pass closeStack
end closeStack

-- LIB_ALPHA 12b: closing frees the window (and, in the Game_Player app, ends it)
on closeStackRequest
   set the destroyStack of me to true
   pass closeStackRequest
end closeStackRequest

command Player.StopTimer
   if sTickMsg is not empty then cancel sTickMsg
   put empty into sTickMsg
end Player.StopTimer

-- the engine sends to "this card": make this window the default stack while it works
command Player.UseMe
   set the defaultStack to the short name of me
end Player.UseMe

function Player.ViewRect
   return 0, 0, the width of me, the height of me
end Player.ViewRect

-------------------------------------------------------------------- the loop

on Player.Tick
   local tErr, tWas, tWait, tTickStart, tWasLoading
   put the milliseconds into tTickStart
   put empty into sTickMsg
   if sRunning is not true then exit Player.Tick
   -- the pause screen goes with the pause, however the pause ended (bPaused is a global)
   if sScreens and bPaused is not true and (sPauseFile is true or Screens.PauseShown()) then Player.ScreensDown
   put kTickMS into tWait
   if gV3DTickMS is a number and gV3DTickMS >= 8 and gV3DTickMS <= 200 then put gV3DTickMS into tWait
   if bPaused is true then
      -- paused (Escape, the ... menu, or the notes box): the picture does not change, so
      -- nothing is stepped or drawn; the window costs next to no CPU
      put kPausedMS into tWait
   else if bStill is true and the keysDown is empty and the mouse is up then
      -- still: the game said nothing moves (an editor at rest), so the picture stays as it is
      -- until a key or the mouse is pressed, or the game puts false into bStill
      put kStillMS into tWait
   else
      put false into bStill
      put the defaultStack into tWas
      Player.UseMe
      try
         -- while the console line has the keyboard the game waits (games read the keysDown
         -- themselves, they would see the typing); it is still drawn, so a line's change shows
         -- the loading screen: stepped every frame; while it is up the game waits (still drawn)
         if sLoad then
            put Loading.Busy() into tWasLoading
            Loading.Tick
            -- the screen just went: a fresh clock, or the engine would catch up the seconds it
            -- waited (up to 8 game steps in one frame)
            if tWasLoading and not Loading.Busy() then Vibe.Go
         end if
         if not Player.ConsoleTyping() and not Player.Loading() then
            if sInput is true then Input.Poll
            Vibe.Step
         end if
         if Vibe.Playing() then
            Player.Draw
         else
            Player.Ended
         end if
      catch tErr
         Player.Failed tErr, "playing"
      end try
      if tWas is not empty and there is a stack tWas then set the defaultStack to tWas
      add 1 to sFrames
      -- the next frame is due one step after this one STARTED: the time spent stepping and drawing
      -- comes off the wait (it used to come on top, so a frame of 15 ms gave 21 fps, not 30)
      put max(1, tWait - (the milliseconds - tTickStart)) into tWait
   end if
   if sRunning is true then
      send "Player.Tick" to me in tWait milliseconds
      put the result into sTickMsg
   end if
   if the milliseconds - sFPSTick >= 1000 then
      put round(sFrames * 1000 / (the milliseconds - sFPSTick)) into sFPS
      put 0 into sFrames
      put the milliseconds into sFPSTick
      if bPaused is not true and bStill is true then
         Player.Status the uGame of me && "| at rest: 0 fps (nothing moves, nothing drawn; moving it was" && sMovingFPS && "fps)" & Player.LevelText()
      else if bPaused is not true then
         if sFPS > 0 then put sFPS into sMovingFPS
         Player.Status the uGame of me && "|" && sFPS && "fps" & Player.LevelText()
      end if
   end if
   if sMsgEnd > 0 and the milliseconds > sMsgEnd then Player.Message empty
end Player.Tick

function Player.LevelText
   if sLoad and Loading.Level() is a number then put Loading.Level() into sLevel
   if the uLevels of me > 0 then return " | level" && sLevel
   return empty
end Player.LevelText

-- true while the loading screen is up
function Player.Loading
   if sLoad then return Loading.Busy()
   return false
end Player.Loading

-- the game ended or the window goes: one line in the play record, the screen down
command Player.LoadingEnd pEvent
   local tErr
   if not sLoad then exit Player.LoadingEnd
   try
      Loading.Record pEvent
      Loading.Stop
   catch tErr
   end try
end Player.LoadingEnd

-- LIB_LOADING_SCREEN beside the game (looked for upward from its script, like LIB_INPUT)
command Player.LoadLoading
   local tLib, tErr
   if sLoad is true and "LIB_LOADING" is among the lines of the stacksInUse then exit Player.LoadLoading
   put false into sLoad
   put Player.FindLib("LIB_LOADING_SCREEN/livecode/lib_loading.livecodescript") into tLib
   if tLib is empty then exit Player.LoadLoading
   try
      start using stack tLib
      put true into sLoad
   catch tErr
      put false into sLoad
   end try
end Player.LoadLoading

-- the game stopped itself (Game.Exit, game over that exits): keep the window, offer a restart
command Player.Ended
   if sEnded is true then exit Player.Ended
   put true into sEnded
   put false into sRunning
   Player.LoadingEnd "end"
   Player.ScreensDown
   Player.Message "GAME OVER   (... > Reset to play again)", 0
end Player.Ended

command Player.Failed pErr, pWhen
   local tText
   put false into sRunning
   Player.StopTimer
   if sLoad then Loading.Stop
   set the uLastError of me to pErr
   put "STOPPED: an error while" && pWhen && "(line" && item 2 of line 1 of pErr & ")." && \
         "... > Reset to try again" into tText
   Player.Message tText, 0
   Player.LogError pErr, pWhen
end Player.Failed

-- the full error for the AI: LIB_LLMIN/LIB_DEV/GAME_PLAYER_ERRORS.txt
command Player.LogError pErr, pWhen
   local tFile, tText, tLine, tErr
   try
      put GL.Projects() & "/LIB_LLMIN/LIB_DEV/GAME_PLAYER_ERRORS.txt" into tFile
      put the short date && the long time & tab & the uGame of me & tab & pWhen & tab into tLine
      replace return with " / " in pErr
      put pErr after tLine
      if there is a file tFile then put textDecode(URL ("binfile:" & tFile), "UTF-8") into tText
      put tLine & return after tText
      put textEncode(tText, "UTF-8") into URL ("binfile:" & tFile)
   catch tErr
   end try
end Player.LogError

-------------------------------------------------------------------- drawing

-- every scene object's edges, then the particles, weapon lines and HUD, batched by colour
command Player.Draw
   local tBuf, tLine, tKey, tG, tCol, tOut, tName, tUsed, i, tFx, tGlow, tSig, tFxBuf
   Render.BeginFrame
   -- ef-01: objects with effects go into batches of their own, "r,g,b|signature"
   put Player.FxGlowNow() into tGlow
   if tGlow is not sFxSigGlow then
      put tGlow into sFxSigGlow
      put empty into sFxSigs
   end if
   put (sFxAny is true or tGlow is not empty) into tFx
   set the itemDel to comma
   repeat for each line tLine in gSceneObjects
      put word 2 of tLine into tKey
      put word 3 of tLine into tG
      if tG is empty then put tKey into tG
      put item 1 to 3 of Vibe.Color(tG) into tCol
      if tFx then
         put Player.FxSig(word 1 of tLine, tKey, tGlow) into tSig
         if tSig is not empty then put "|" & tSig after tCol
      end if
      RenderMeshInto word 1 of tLine, tKey, tCol, tBuf, true
   end repeat
   put empty into tOut
   if sEffects is not false then Particles.Render tOut
   Weapon.Render tOut
   HUD.Render tOut
   repeat for each key tName in tOut
      if tOut[tName] is empty then next repeat
      put item 1 to 3 of Vibe.Color(tName) into tCol
      if tGlow is not empty then put "|" & tGlow & "/////" after tCol      -- the user's Glow: shots, sparks and words too
      put tOut[tName] after tBuf[tCol]
   end repeat
   if sFrames mod 30 is 0 then Player.Background
   lock screen
   put 0 into tUsed
   repeat for each key tCol in tBuf
      if tCol contains "|" then
         put tBuf[tCol] into tFxBuf[tCol]
         next repeat
      end if
      add 1 to tUsed
      put Player.Graphic(tUsed) into tG
      if the foregroundColor of graphic tG is not tCol then set the foregroundColor of graphic tG to tCol
      set the points of graphic tG to tBuf[tCol]
   end repeat
   repeat with i = tUsed + 1 to sGfxCount
      if the points of graphic ("VB_" & i) is not empty then set the points of graphic ("VB_" & i) to empty
   end repeat
   if tFx or sFxCount > 0 then Player.FxDraw tFxBuf
   unlock screen
end Player.Draw

-- graphic n of the pool (made once, reused every frame)
function Player.Graphic pN, pPool
   local tName
   if pPool is empty then put "VB_" into pPool
   put pPool & pN into tName
   if there is not a graphic tName then
      lock messages
      reset the templateGraphic
      create graphic tName
      set the style of graphic tName to "line"
      set the lineSize of graphic tName to 1
      set the opaque of graphic tName to false
      set the traversalOn of graphic tName to false
      set the antialiased of graphic tName to (sSmooth is not false)
      set the rect of graphic tName to Player.ViewRect()
      set the layer of graphic tName to 1
      unlock messages
      if pPool is "VB_" then
         put max(sGfxCount, pN) into sGfxCount
      else
         put max(sFxCount, pN) into sFxCount
      end if
   end if
   return tName
end Player.Graphic

command Player.Background
   local tF
   put Vibe.Frame() into tF
   if tF["background"] is not sBG then
      put tF["background"] into sBG
      set the backgroundColor of me to sBG
      if there is a graphic "PlayerMenuDots" of me then set the foregroundColor of graphic "PlayerMenuDots" of me to Player.Contrast()
   end if
end Player.Background

-------------------------------------------------------------------- effects per object and per kind (tube ef-01, 18 Dec 2026)
-- LiveCode's graphic effects belong to a graphic, and the view has one graphic a colour. So objects with effects are batched
-- by colour AND effects, into graphics of their own ("VB_FX_n"); objects without any stay in the plain "VB_n" ones, as before.
-- The Effects page (LIB_SCREENS "set: effect ...") sets them; kept per game: LIB_CONFIG section "effects_<game>", key
-- "<who>|<effect>". Who: "all", "kind:<mesh>", "object:<id>": the object wins over its kind, the kind over all. A glow nobody
-- set is the Screen page's Glow (only when the user turned that on: a game's own style never slows the game here).
-- sFx[who][effect]; a signature: glow opacity/glow size/glow colour/inner/shadow/overlay/blend, empty = no effects

command Player.FxLoad
   local tErr, tKey, tSection
   put empty into sFx
   put empty into sFxKind
   put empty into sFxObject
   put false into sGlowUser
   if "LIB_CONFIG" is among the lines of the stacksInUse then
      try
         put "effects_" & the uGame of me into tSection
         set the itemDelimiter to "|"
         repeat for each line tKey in Config.Keys(tSection)
            put Config.Get(tSection, tKey) into sFx[item 1 of tKey][item 2 of tKey]
         end repeat
      catch tErr
         Player.LogError tErr, "reading the saved effects"
      end try
   end if
   Player.FxChanged
end Player.FxLoad

command Player.FxChanged
   put empty into sFxSigs
   put (the keys of sFx is not empty) into sFxAny
end Player.FxChanged

-- the Screen page's Glow now, "opacity/size"; empty: off
function Player.FxGlowNow
   if sGlowUser is not true or View.Get("glow") is not true then return empty
   return View.Get("glowOpacity") & "/" & View.Get("glowSize")
end Player.FxGlowNow

-- one effect of an object: its own, its kind's, everyone's
function Player.FxValue pKind, pKey, pEffect
   local tV
   if pKey is not empty then put sFx["object:" & pKey][pEffect] into tV
   if tV is empty then put sFx["kind:" & pKind][pEffect] into tV
   if tV is empty then put sFx["all"][pEffect] into tV
   return tV
end Player.FxValue

-- the signature of an object (pGlow: Player.FxGlowNow()), worked out once a kind, and once an object with effects of its own
function Player.FxSig pKind, pKey, pGlow
   local tWho, tGlow, tSize, tCol, tV, tOut, tE
   if sFx["object:" & pKey] is an array then
      put "object:" & pKey into tWho
   else
      put "kind:" & pKind into tWho
      put empty into pKey
   end if
   if sFxSigs[tWho] is not empty then
      if sFxSigs[tWho] is "none" then return empty
      return sFxSigs[tWho]
   end if
   set the itemDelimiter to "/"
   put Player.FxValue(pKind, pKey, "glow") into tV
   put Player.FxValue(pKind, pKey, "size") into tSize
   if tV is empty and pGlow is not empty then
      put item 1 of pGlow into tGlow
      if tSize is empty then
         put item 2 of pGlow into tSize
      end if
   else if tV is a number then
      put round(tV * 2.55) into tGlow
   end if
   if tSize is not a number then put 6 into tSize
   put Player.FxValue(pKind, pKey, "color") into tCol
   if tCol is "own" then put empty into tCol
   if tGlow is empty then
      put "//" into tOut
   else
      put tGlow & "/" & tSize & "/" & tCol into tOut
   end if
   repeat for each item tE in "inner/shadow/overlay/blend"
      put Player.FxValue(pKind, pKey, tE) into tV
      if tV is "off" then put empty into tV
      put "/" & tV after tOut
   end repeat
   if tOut is "//////" then
      put "none" into sFxSigs[tWho]
      return empty
   end if
   put tOut into sFxSigs[tWho]
   return tOut
end Player.FxSig

-- the batches with effects (pBuf: their keys are "r,g,b|signature"). A batch keeps its graphic from frame to frame: effects
-- are set only when a graphic gets another batch (setting them is slow); one nobody used this frame is given away
command Player.FxDraw @pBuf
   local tKey, tNew, tUsed, n, tFree, tG
   repeat for each key tKey in pBuf
      put sFxSlot[tKey] into n
      if n is an integer and there is a graphic ("VB_FX_" & n) then
         put true into tUsed[n]
         set the points of graphic ("VB_FX_" & n) to pBuf[tKey]
      else
         put tKey & return after tNew
      end if
   end repeat
   put 1 into tFree
   repeat for each line tKey in tNew
      repeat while tUsed[tFree] is true
         add 1 to tFree
      end repeat
      put Player.Graphic(tFree, "VB_FX_") into tG
      if sFxSlotKey[tFree] is not empty then delete variable sFxSlot[sFxSlotKey[tFree]]
      put tFree into sFxSlot[tKey]
      put tKey into sFxSlotKey[tFree]
      put true into tUsed[tFree]
      Player.FxStyle tG, tKey
      set the points of graphic tG to pBuf[tKey]
   end repeat
   repeat with n = 1 to sFxCount
      if tUsed[n] is true then next repeat
      if there is a graphic ("VB_FX_" & n) and the points of graphic ("VB_FX_" & n) is not empty then set the points of graphic ("VB_FX_" & n) to empty
   end repeat
end Player.FxDraw

-- a batch's colour and effects on its graphic. Set one key at a time, as the engine's View.StyleGraphic does
command Player.FxStyle pG, pKey
   local tCol, tSig, tDim, tGlowCol
   set the itemDelimiter to "|"
   put item 1 of pKey into tCol
   put item 2 of pKey into tSig
   set the itemDelimiter to comma
   put (item 1 of tCol) div 2 & comma & (item 2 of tCol) div 2 & comma & (item 3 of tCol) div 2 into tDim
   set the itemDelimiter to "/"
   set the foregroundColor of graphic pG to tCol
   set the blendLevel of graphic pG to item 7 of tSig + 0
   set the outerGlow of graphic pG to empty
   set the innerGlow of graphic pG to empty
   set the dropShadow of graphic pG to empty
   set the colorOverlay of graphic pG to empty
   put Player.FxRGB(item 3 of tSig) into tGlowCol
   if tGlowCol is empty then put tCol into tGlowCol
   if item 1 of tSig is not empty then
      set the outerGlow["color"] of graphic pG to tGlowCol
      set the outerGlow["blendMode"] of graphic pG to "normal"
      set the outerGlow["opacity"] of graphic pG to item 1 of tSig
      set the outerGlow["filter"] of graphic pG to "gaussian"
      set the outerGlow["size"] of graphic pG to item 2 of tSig
      set the outerGlow["spread"] of graphic pG to max(0, View.Get("glowSpread") + 0)
   end if
   if item 4 of tSig is not empty then
      set the innerGlow["color"] of graphic pG to "255,255,255"
      set the innerGlow["blendMode"] of graphic pG to "normal"
      set the innerGlow["opacity"] of graphic pG to round(item 4 of tSig * 2.55)
      set the innerGlow["filter"] of graphic pG to "gaussian"
      set the innerGlow["size"] of graphic pG to 3
   end if
   if item 5 of tSig is not empty then
      -- the line's own colour at half light: a black shadow would not show on a black background
      set the dropShadow["color"] of graphic pG to tDim
      set the dropShadow["blendMode"] of graphic pG to "normal"
      set the dropShadow["opacity"] of graphic pG to round(item 5 of tSig * 2.55)
      set the dropShadow["filter"] of graphic pG to "gaussian"
      set the dropShadow["size"] of graphic pG to 3
      set the dropShadow["distance"] of graphic pG to 8
      set the dropShadow["angle"] of graphic pG to 45
   end if
   if item 6 of tSig is not empty then
      set the colorOverlay["color"] of graphic pG to Player.FxRGB(item 6 of tSig)
      set the colorOverlay["blendMode"] of graphic pG to "normal"
      set the colorOverlay["opacity"] of graphic pG to 255
   end if
end Player.FxStyle

function Player.FxRGB pName
   switch pName
      case "red"
         return "255,60,60"
      case "orange"
         return "255,150,40"
      case "yellow"
         return "255,240,80"
      case "green"
         return "80,255,110"
      case "cyan"
         return "70,235,255"
      case "blue"
         return "80,120,255"
      case "purple"
         return "190,90,255"
      case "white"
         return "255,255,255"
   end switch
   return empty
end Player.FxRGB

-- the kinds of object in the game now (their meshes), a line each / the objects of one kind
function Player.FxKinds
   local tLine, tSeen, tOut
   repeat for each line tLine in gSceneObjects
      put true into tSeen[word 1 of tLine]
   end repeat
   put the keys of tSeen into tOut
   sort lines of tOut
   return tOut
end Player.FxKinds

function Player.FxObjects pKind
   local tLine, tOut
   repeat for each line tLine in gSceneObjects
      if word 1 of tLine is pKind then put word 2 of tLine & return after tOut
   end repeat
   return char 1 to -2 of tOut
end Player.FxObjects

-- who the page's lines are for now
function Player.FxWho
   if sFxKind is empty then return "all"
   if sFxObject is empty then return "kind:" & sFxKind
   return "object:" & sFxObject
end Player.FxWho

-- the values of an effect, low to high; "-": not set here
function Player.FxValues pEffect, pWho
   local tOff
   if pWho is not "all" then put "off," into tOff
   switch pEffect
      case "glow"
         return "-,off,25,50,75,100"
      case "size"
         return "-,2,4,8,12,20"
      case "color"
         if pWho is not "all" then put "own," into tOff
         return "-," & tOff & "red,orange,yellow,green,cyan,blue,purple,white"
      case "overlay"
         return "-," & tOff & "red,orange,yellow,green,cyan,blue,purple,white"
      case "inner"
      case "shadow"
         return "-," & tOff & "25,50,75,100"
      case "blend"
         return "-," & tOff & "10,20,30,40,50,60,70,80,90"
   end switch
   return empty
end Player.FxValues

function Player.FxWords pEffect, pWho, pValue
   if pValue is empty or pValue is "-" then
      if pWho begins with "object:" then return "as its kind"
      if pWho begins with "kind:" then return "as all"
      if pEffect is "glow" then return "as Screen page"
      if pEffect is "size" then return "Normal"
      if pEffect is "color" then return "Its own"
      return "OFF"
   end if
   if pValue is "off" then return "OFF"
   if pValue is "own" then return "Its own"
   if pEffect is "size" then return pValue
   if pValue is a number then return pValue & "%"
   return toUpper(char 1 of pValue) & char 2 to -1 of pValue
end Player.FxWords

-- the item pStep away from pNow in a comma list, round at the ends
function Player.FxStep pList, pNow, pStep
   local tN, i
   set the itemDelimiter to comma
   put 1 into tN
   repeat with i = 1 to the number of items of pList
      if item i of pList is pNow then put i into tN
   end repeat
   add pStep to tN
   if tN < 1 then put the number of items of pList into tN
   if tN > the number of items of pList then put 1 into tN
   return item tN of pList
end Player.FxStep

-- a line of the Effects page: its words, stepped by pStep first (0: only asked)
function Player.FxSetting pKey, pStep
   local tWho, tE, tV, tList, tLine, tBest, tErr
   put word 2 of pKey into tE
   if word 3 of pKey is "longest" then
      -- the widest the line can get (LIB_SCREENS makes it that wide)
      put "as Screen page" into tBest
      if tE is "for" then put Player.FxKinds() into tList
      if tE is "object" then
         repeat for each line tLine in gSceneObjects
            put word 2 of tLine & return after tList
         end repeat
      end if
      repeat for each line tLine in tList
         if the number of chars of tLine > the number of chars of tBest then put tLine into tBest
      end repeat
      return tBest
   end if
   if tE is "for" or tE is "object" then
      if tE is "for" then
         put Player.FxKinds() into tList
         put sFxKind into tV
      else
         if sFxKind is not empty then put Player.FxObjects(sFxKind) into tList
         put sFxObject into tV
      end if
      if tV is empty then put "-" into tV
      if pStep is not 0 then
         replace return with comma in tList
         if tList is empty then
            put "-" into tV
         else
            put Player.FxStep("-," & tList, tV, pStep) into tV
         end if
         if tE is "for" then
            put empty into sFxObject
            put tV into sFxKind
            if tV is "-" then
               put empty into sFxKind
            end if
         else
            put tV into sFxObject
            if tV is "-" then put empty into sFxObject
         end if
      end if
      if tV is not "-" then return tV
      if tE is "for" then return "All objects"
      return "Every one"
   end if
   put Player.FxWho() into tWho
   put sFx[tWho][tE] into tV
   if tV is empty then put "-" into tV
   if pStep is not 0 then
      put Player.FxStep(Player.FxValues(tE, tWho), tV, pStep) into tV
      if tV is "-" then
         delete variable sFx[tWho][tE]
         if the keys of sFx[tWho] is empty then
            delete variable sFx[tWho]
         end if
      else
         put tV into sFx[tWho][tE]
      end if
      Player.FxChanged
      if "LIB_CONFIG" is among the lines of the stacksInUse then
         if tV is "-" then
            Config.Set "effects_" & the uGame of me, tWho & "|" & tE, empty
         else
            Config.Set "effects_" & the uGame of me, tWho & "|" & tE, tV
         end if
      end if
      Player.Redraw
   end if
   return Player.FxWords(tE, tWho, tV)
end Player.FxSetting

-- the page's Reset line: none of this game's effects are left, saved ones too
command Player.FxReset
   put empty into sFx
   if "LIB_CONFIG" is among the lines of the stacksInUse then Config.Clear "effects_" & the uGame of me
   Player.FxChanged
   Player.Redraw
   Screens.SettingsShow
end Player.FxReset

-- paused, the picture stands still: draw it once more, so a step in the menu shows in the game behind it
command Player.Redraw
   local tErr, tWas
   if bPaused is not true or not Vibe.Playing() or Player.Loading() then exit Player.Redraw
   put the defaultStack into tWas
   Player.UseMe
   try
      Player.Draw
   catch tErr
      Player.LogError tErr, "drawing the paused game"
   end try
   if tWas is not empty and there is a stack tWas then set the defaultStack to tWas
end Player.Redraw

-------------------------------------------------------------------- status and message lines
-- made when first needed, removed when not

-- bottom-left status line (game, fps, level); empty removes it
command Player.Status pText
   if pText is empty then
      if there is a field "PlayerStatus" of me then delete field "PlayerStatus" of me
      exit Player.Status
   end if
   if there is not a field "PlayerStatus" of me then
      Player.MakeLabel "PlayerStatus", 10, Player.StatusTop(), 420, 18, "65,200,120"
   end if
   put pText into field "PlayerStatus" of me
   -- above anything the game made on the card (the editor's panels)
   if the layer of field "PlayerStatus" of me < the number of controls of me then set the layer of field "PlayerStatus" of me to top
end Player.Status

-- a centred message; pMS 0 = until replaced, empty pText removes it
command Player.Message pText, pMS
   if pText is empty then
      put 0 into sMsgEnd
      if there is a field "PlayerMessage" of me then delete field "PlayerMessage" of me
      exit Player.Message
   end if
   if there is not a field "PlayerMessage" of me then
      Player.MakeLabel "PlayerMessage", 20, the height of me div 2 - 16, the width of me - 40, 30, "255,255,140"
      set the textAlign of field "PlayerMessage" of me to "center"
      set the textSize of field "PlayerMessage" of me to 16
   end if
   put pText into field "PlayerMessage" of me
   if pMS > 0 then
      put the milliseconds + pMS into sMsgEnd
   else
      put 0 into sMsgEnd
   end if
end Player.Message

command Player.MakeLabel pName, pL, pT, pW, pH, pColor
   lock messages
   reset the templateField
   create field pName in card 1 of me
   set the rect of field pName of me to pL, pT, pL + pW, pT + pH
   set the opaque of field pName of me to false
   set the showBorder of field pName of me to false
   set the lockText of field pName of me to true
   set the traversalOn of field pName of me to false
   set the dontWrap of field pName of me to true
   set the textFont of field pName of me to "Courier New"
   set the textSize of field pName of me to 12
   set the foregroundColor of field pName of me to pColor
   unlock messages
end Player.MakeLabel

-------------------------------------------------------------------- the ... menu

-- a popup menu's text: white in OXT-Beyond, black in LiveCode (owner, 12 Dec 2026; its background is not ours).
-- Asked just before every popup command, so a built app gets the colour of the engine it runs in.
function Player.MenuInk
   local tErr
   try
      if the version contains "Beyond" then return "255,255,255"
   catch tErr
      -- the Python window has no "the version"
   end try
   return "0,0,0"
end Player.MenuInk

command Player.BuildMenu
   local tText, i
   if there is not a button "PlayerMenu" of me then
      -- the real menu: hidden, the theme's look; its words are coloured for the engine when it pops (Player.MenuOpen)
      lock messages
      reset the templateButton
      set the foregroundColor of the templateButton to Player.MenuInk()
      create button "PlayerMenu" in card 1 of me
      set the style of button "PlayerMenu" of me to "menu"
      set the menuMode of button "PlayerMenu" of me to "popup"
      set the visible of button "PlayerMenu" of me to false
      set the traversalOn of button "PlayerMenu" of me to false
      set the rect of button "PlayerMenu" of me to the width of me - 44, 2, the width of me - 4, 2 + kMenuH
      set the script of button "PlayerMenu" of me to "on menuPick pItem" & return & "  Player.MenuPick pItem" & return & "end menuPick"
      reset the templateButton
      unlock messages
   end if
   if there is not a graphic "PlayerMenuDots" of me then
      -- what is seen and clicked: "..." in a colour that stands out from the game
      lock messages
      reset the templateGraphic
      set the foregroundColor of the templateGraphic to Player.Contrast()
      create graphic "PlayerMenuDots" in card 1 of me
      set the style of graphic "PlayerMenuDots" of me to "rectangle"
      -- see-through: words only. It takes no clicks itself (an unfilled graphic hits only on its outline); the
      -- window's mouseUp finds it by its rect (Player.MenuLabelAt) and pops up the menu named in uPopupMenu
      set the opaque of graphic "PlayerMenuDots" of me to false
      set the filled of graphic "PlayerMenuDots" of me to false
      set the uPopupMenu of graphic "PlayerMenuDots" of me to "PlayerMenu"
      set the lineSize of graphic "PlayerMenuDots" of me to 0
      set the showName of graphic "PlayerMenuDots" of me to true
      set the label of graphic "PlayerMenuDots" of me to "..."
      set the textSize of graphic "PlayerMenuDots" of me to 16
      set the textStyle of graphic "PlayerMenuDots" of me to "bold"
      set the traversalOn of graphic "PlayerMenuDots" of me to false
      set the rect of graphic "PlayerMenuDots" of me to the width of me - 44, 2, the width of me - 4, 2 + kMenuH
      reset the templateGraphic
      unlock messages
   end if
   if bPaused is true and sRunning is true then
      put "Resume" into tText
   else
      put "Pause" into tText
   end if
   put return & "Reset" after tText
   if the uLevels of me > 0 then
      put return & "Levels" after tText
      repeat with i = 1 to the uLevels of me
         put return & tab & "Level" && i after tText
      end repeat
   end if
   if sScreens then put return & Screens.OptionsMenu(the long id of me) after tText
   if sInput is true then put return & "Controls..." after tText
   if Player.HasAudio() then put return & "Sounds..." after tText
   put return & "Console" after tText
   put return & "-" & return & "Quit" after tText
   set the text of button "PlayerMenu" of me to tText
end Player.BuildMenu

-- a menu label under the point: a visible control of the card carrying uPopupMenu (the name of its real
-- menu button), topmost first. Empty when none.
function Player.MenuLabelAt pPoint
   local i, tC
   repeat with i = the number of controls of card 1 of me down to 1
      put the long id of control i of card 1 of me into tC
      if the uPopupMenu of tC is empty or not the visible of tC then next repeat
      if pPoint is within the rect of tC then return tC
   end repeat
   return empty
end Player.MenuLabelAt

-- a click on a menu label: its real menu (made when missing) pops up under it, on mouseUp
command Player.MenuOpen pLabel
   local tMenu
   if pLabel is empty then put the long id of graphic "PlayerMenuDots" of me into pLabel
   put the uPopupMenu of pLabel into tMenu
   if tMenu is "PlayerMenu" then Player.BuildMenu
   if there is not a button tMenu of me then dispatch "Player.MakeMenu" to me with tMenu   -- a host's own menus
   if there is not a button tMenu of me then exit Player.MenuOpen
   set the foregroundColor of button tMenu of me to Player.MenuInk()
   popup button tMenu of me at the left of pLabel, the bottom of pLabel
end Player.MenuOpen

-- white on a dark background, black on a light one
function Player.Contrast
   local tC, tR, tG, tB
   put the backgroundColor of me into tC
   if tC is "white" then return "0,0,0"
   if the number of items of tC is not 3 then return "255,255,255"
   put item 1 of tC into tR
   put item 2 of tC into tG
   put item 3 of tC into tB
   if tR is not a number or tG is not a number or tB is not a number then return "255,255,255"
   if 0.299 * tR + 0.587 * tG + 0.114 * tB > 140 then return "0,0,0"
   return "255,255,255"
end Player.Contrast

on Player.MenuPick pItem
   set the itemDel to "|"
   switch item 1 of pItem
      case "Pause"
      case "Resume"
         Player.TogglePause true
         break
      case "Reset"
         Player.Reset
         break
      case "Levels"
         Player.GoLevel word 2 of item 2 of pItem
         break
      case "Controls..."
         Player.Controls
         break
      case "Console"
         Player.Console
         break
      case "Options"
         if sScreens then Screens.OptionPick the long id of me, pItem
         Player.BuildMenu
         break
      case "Sounds..."
         Player.Sounds
         break
      case "Quit"
         Player.Quit
         break
   end switch
end Player.MenuPick

-------------------------------------------------------------------- LIB_SCREENS (the pause screen)

-- LIB_SCREENS beside the game (looked for upward from its script, like the loading screen)
command Player.LoadScreens
   local tLib, tErr
   if sScreens is true and "LIB_SCREENS" is among the lines of the stacksInUse then exit Player.LoadScreens
   put false into sScreens
   put Player.FindLib("LIB_SCREENS/default/lib_screens.livecodescript") into tLib
   if tLib is empty then exit Player.LoadScreens
   try
      start using stack tLib
      put true into sScreens
   catch tErr
      put false into sScreens
   end try
end Player.LoadScreens

-- the options the user picked before (full screen, window size), once a window. LIB_CONFIG beside the game
-- keeps them; without it nothing is kept.
command Player.ApplyOptions
   local tLib, tErr
   if sApplied is true or not sScreens then exit Player.ApplyOptions
   put true into sApplied
   try
      if not ("LIB_CONFIG" is among the lines of the stacksInUse) then
         put Player.FindLib("LIB_CONFIG/livecode/lib_config.livecodescript") into tLib
         if tLib is empty then exit Player.ApplyOptions
         start using stack tLib
      end if
      Screens.ApplySaved the long id of me
   catch tErr
      Player.LogError tErr, "applying the saved options"
   end try
end Player.ApplyOptions

-- ... > Options > Music / Effects volume (LIB_SCREENS), and the saved ones when the window opens: LIB_AUDIO
-- when it holds this game's sounds, else the engine's own players. pMusic, pEffects 0..100.
on Screens.Volumes pMusic, pEffects
   local tErr
   try
      if Audio.Hosted() then
         Audio.SetMaster pMusic, pEffects
      else
         Audio.SetVolumes pMusic, pEffects
      end if
   catch tErr
      Player.LogError tErr, "setting the volume"
   end try
end Screens.Volumes

-- the user's glow (... > Options > Glow..., LIB_SCREENS; kept by LIB_CONFIG: section "neon", or the game's own), after the game's
-- own start (its style) and only when the user has set it: the engine (Neon.User) answers on the game's card
command Player.ApplyGlow
   local tErr
   if not sScreens then exit Player.ApplyGlow
   try
      Screens.GlowGame the uGame of me
      Screens.ApplyGlow the long id of me, true
   catch tErr
      Player.LogError tErr, "applying the saved glow"
   end try
end Player.ApplyGlow

-- s1-17: the Screen page's Hiding line (LIB_SCREENS "set: hiding"): the engine's default cull mode (Cull.Default / Cull.SetDefault,
-- the old Settings HIDING tab's; the engine keeps it only for this run), kept by LIB_CONFIG (section "screens", key "hiding").
-- Cull.SetDefault also sets the mode now: the change is seen at once. pStep -1 / 1 (0: only asked); the words shown
on Screens.Setting pKey, pStep
   local tErr, tMode, i
   -- s1-26: a line of the Controls page shows its keys
   if pKey begins with "controls:" then return Player.ControlWords(char 10 to -1 of pKey)
   -- s1-17 (owner, 16 Dec: things can be turned off for speed): Antialias = the view's lines smoothed, Effects = particles
   if pKey begins with "effect " then return Player.FxSetting(pKey, pStep)      -- ef-01: the Effects page
   if pKey is "antialias" or pKey is "visual effects" then
      if pStep is not 0 then
         if pKey is "antialias" then
            put (sSmooth is false) into sSmooth
            repeat with i = 1 to sGfxCount
               if there is a graphic ("VB_" & i) of me then set the antialiased of graphic ("VB_" & i) of me to sSmooth
            end repeat
            repeat with i = 1 to sFxCount
               if there is a graphic ("VB_FX_" & i) of me then set the antialiased of graphic ("VB_FX_" & i) of me to sSmooth
            end repeat
         else
            put (sEffects is false) into sEffects
         end if
         if "LIB_CONFIG" is among the lines of the stacksInUse then Config.Set "screens", word 1 of pKey, (Player.LookOn(pKey))
      end if
      if Player.LookOn(pKey) then return "ON"
      return "OFF"
   end if
   if pKey is not "hiding" then pass Screens.Setting
   try
      put Cull.Default() into tMode
      if pStep is not 0 then
         put max(0, min(3, tMode + pStep)) into tMode
         Cull.SetDefault tMode
         if "LIB_CONFIG" is among the lines of the stacksInUse then Config.Set "screens", "hiding", tMode
      end if
      return Cull.ModeName(tMode)
   catch tErr
      pass Screens.Setting
   end try
end Screens.Setting

-- "antialias" / "visual effects" on (the standard) or off (kept as screens/antialias, screens/visual)
function Player.LookOn pKey
   if pKey is "antialias" then return sSmooth is not false
   return sEffects is not false
end Player.LookOn

-- the saved Antialias and Effects (LIB_CONFIG section "screens"), before the game starts
command Player.ApplyLook
   local tErr
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then exit Player.ApplyLook
   try
      put (Config.Get("screens", "antialias") is not false) into sSmooth
      put (Config.Get("screens", "visual") is not false) into sEffects
   catch tErr
      Player.LogError tErr, "applying the saved look"
   end try
end Player.ApplyLook

-- true when the game's engine can hide what can't be seen (the Hiding line is grey otherwise)
function Player.HasHiding
   local tErr
   try
      get Cull.ModeNames()
      return true
   catch tErr
      return false
   end try
end Player.HasHiding

-- the hiding the player chose on the Screen page, as the engine's default BEFORE the game starts: the engine's Cull.Reset at the
-- start copies it in, and the game's own Game.OnStart may still choose its own (Cull.SetMode)
command Player.ApplyHiding
   local tErr, tMode
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then exit Player.ApplyHiding
   try
      put Config.Get("screens", "hiding") into tMode
      if tMode is an integer and Player.HasHiding() then Cull.SetDefault tMode
   catch tErr
      Player.LogError tErr, "applying the saved hiding"
   end try
end Player.ApplyHiding

-- LIB_SCREENS' glow panel, and the saved glow: LiveCode's own glow here (no shaders), so on, amount and size
on Screens.Glow pOn, pAmount, pSize, pLines, pWipe
   local tErr
   try
      dispatch "Neon.User" to card 1 of me with pOn, pAmount, pSize
      put (pOn is not false) into sGlowUser      -- ef-01: until 18 Dec this never reached the drawn lines
      Player.Redraw
   catch tErr
      Player.LogError tErr, "setting the glow"
   end try
end Screens.Glow

-- ... > Options > Glow...: over the game's view, the rows LiveCode's glow can do
on Screens.GlowOpen
   if not sScreens then pass Screens.GlowOpen
   Screens.GlowGame the uGame of me
   Screens.ShowGlow the long id of card 1 of me, the long id of me, Player.ViewRect(), "xt"
end Screens.GlowOpen

command Player.ScreensUp
   local tErr, tMenu
   try
      Screens.Host the long id of card 1 of me, the long id of me, "Player.ScreenPick"
      -- s1-16: the pause screen from a menu file (the player's own first: Documents/Data/GUI/Menus/<Game>_pause.txt, then
      -- default_pause.txt, then ours in LIB_SCREENS/Data); none, or a menu already on the card (the GAMES list): as before
      put Player.PauseMenu() into tMenu
      if tMenu is an array then
         Screens.MenuPainted false
         Screens.MenuOwnMouse true
         Screens.MenuHost the long id of me, "Player.MenuDo", "Player.MenuHas", "Player.MenuList"
         Screens.ClearMenu the long id of card 1 of me
         -- s1-17: Screen / Sound pages: the game's own first (<Game>_screen_options_page.txt), the glow is this game's
         Screens.GlowGame the uGame of me
         try
            Screens.PageGame the uGame of me
         end try
         Screens.BuildMenu tMenu, the long id of card 1 of me, Player.ViewRect()
         put true into sPauseFile
      else
         Screens.ShowPause "RESUME,EXIT"
      end if
   catch tErr
      Player.LogError tErr, "showing the pause screen"
      Player.Message "PAUSED   (Escape to go on,  ... for Reset / Levels / Quit)", 0
      exit Player.ScreensUp
   end try
   -- the ... stays above it (Reset, Levels, Options, Quit while paused)
   if there is a graphic "PlayerMenuDots" of me then set the layer of graphic "PlayerMenuDots" of me to top
end Player.ScreensUp

command Player.ScreensDown
   local tErr
   if not sScreens then exit Player.ScreensDown
   try
      if sPauseFile is true then
         put false into sPauseFile
         Screens.ClearMenu the long id of card 1 of me
         Screens.MenuOwnMouse false
      end if
      if Screens.PauseShown() then Screens.HidePause
      if Screens.GlowShown() then Screens.HideGlow
   catch tErr
   end try
end Player.ScreensDown

-- s1-16: the pause screen's menu file, read; empty: none there (or it is not a menu), or a menu is on the card already
function Player.PauseMenu
   local tFile, tMenu
   if Screens.MenuShown() then return empty
   put Screens.MenuFile("pause", the uGame of me) into tFile
   if tFile is empty then return empty
   put Screens.LoadMenu(tFile) into tMenu
   if tMenu["error"] is not empty then
      Player.LogError tMenu["error"], "reading the pause screen" && tFile
      return empty
   end if
   return tMenu
end Player.PauseMenu

-- a pick on the pause screen
on Player.ScreenPick pItem
   switch pItem
      case "RESUME"
         if bPaused is true then Player.TogglePause
         break
      case "EXIT"
         Player.Quit
         break
   end switch
end Player.ScreenPick

-------------------------------------------------------------------- menu screens from a file (LIB_SCREENS, s1-06)

-- a pick in such a menu: Screens.MenuHost <me>, "Player.MenuDo", "Player.MenuHas", "Player.MenuList". The ready-made actions (LIB_SCREENS/menu_maker/
-- menu_actions.txt, those marked "player") are the ... menu's own lines. Everything else is the game's: <Prefix>.MenuPick pId, pDo on
-- its card. One that nobody answers says so. No game shows a menu from a file yet (tube s1-16)
on Player.MenuDo pLine, pId, pDo, pName
   local tErr, tAnswer
   switch pDo
      case "play level"
         -- a line of a list of levels (s1-08): its name is the one Player.MenuList gave
         if the uLevels of me > 0 and word -1 of pName is an integer then
            Player.GoLevel word -1 of pName
            exit Player.MenuDo
         end if
         break
      case "continue"
         if bPaused is true then Player.TogglePause
         exit Player.MenuDo
      case "restart"
         Player.MenuPick "Reset"
         exit Player.MenuDo
      case "exit"
         Player.MenuPick "Quit"
         exit Player.MenuDo
      case "full screen"
         Player.MenuPick "Options|Full screen"
         exit Player.MenuDo
      case "glow"
         Player.MenuPick "Options|Glow..."
         exit Player.MenuDo
      case "console"
         Player.MenuPick "Console"
         exit Player.MenuDo
      case "effects reset"
         Player.FxReset
         exit Player.MenuDo
      case "screen options"
      case "sound options"
      case "effect options"
         -- s1-17: LIB_SCREENS opens the page file itself; here only when none was found
         Player.Message "No" && word 1 of pDo && "page file here (the ... menu has its settings)", 3000
         exit Player.MenuDo
      case "controls reset"
         -- s1-26: the Controls page's last line but one: back to the game's own keys, kept
         Player.ControlsReset
         exit Player.MenuDo
      case "controls"
         if sInput is true then
            Player.MenuPick "Controls..."
         else
            Player.Message "The keys of this game can't be changed", 3000
         end if
         exit Player.MenuDo
      case "sounds"
         if Player.HasAudio() then
            Player.MenuPick "Sounds..."
         else
            Player.Message "The sounds of this game can't be chosen here", 3000
         end if
         exit Player.MenuDo
   end switch
   if the uPrefix of me is not empty then
      try
         dispatch (the uPrefix of me & ".MenuPick") to card 1 of me with pId, pDo, pName
         put it into tAnswer
      catch tErr
         Player.Failed tErr, "a pick in the menu (" & pId & ")"
         exit Player.MenuDo
      end try
      if tAnswer is "handled" then exit Player.MenuDo
   end if
   if pDo is empty then put pId into pDo
   Player.Message "This game has no answer to" && quote & pDo & quote, 3000
end Player.MenuDo

-- a list a menu item is a line for each of ("each: level", s1-08): the names, a line each. Levels the player knows (uLevels);
-- the rest the game answers: <Prefix>.MenuList(pKind). No answer: none (the menu shows one grey line)
function Player.MenuList pKind
   local tErr, tOut, i
   if pKind is "control" then return Player.ControlNames()
   if pKind is "level" and the uLevels of me > 0 then
      repeat with i = 1 to the uLevels of me
         put "Level" && i & return after tOut
      end repeat
      return char 1 to -2 of tOut
   end if
   if the uPrefix of me is empty then return empty
   try
      dispatch function (the uPrefix of me & ".MenuList") to card 1 of me with pKind
      if it is "handled" then return the result
   catch tErr
      Player.LogError tErr, "asking the game for the list of" && pKind
   end try
   return empty
end Player.MenuList

-- what a menu item needs: is it there? What the player doesn't know the game answers: <Prefix>.MenuHas(pNeed). No answer: no
function Player.MenuHas pNeed
   local tErr, tHas
   if pNeed is "levels" then return the uLevels of me > 0
   if pNeed is "controls" then return sInput is true
   if pNeed is "hiding" then return Player.HasHiding()
   if pNeed is among the items of "window,antialias,visual effects,object effects" then return true      -- s1-17: the Screen page's lines
   if the uPrefix of me is empty then return false
   try
      dispatch function (the uPrefix of me & ".MenuHas") to card 1 of me with pNeed
      if it is "handled" then put the result is true into tHas
   catch tErr
      Player.LogError tErr, "asking the game for" && pNeed
   end try
   return tHas is true
end Player.MenuHas

-------------------------------------------------------------------- LIB_AUDIO (choosing sounds)

-- "Sounds..." shows when the hidden AUDIO stack runs (GL.Audio): the game pauses and the AUDIO
-- window opens on this game's words (LIB_AUDIO step 5): click to hear, double-click to appoint, Save.
function Player.HasAudio
   if not ("lib_audio" is among the lines of the stacksInUse) then return false
   local tOpen
   try
      put Audio.IsOpen() into tOpen
   catch tOpen
      return false
   end try
   return tOpen is true
end Player.HasAudio

command Player.Sounds
   global bPaused
   if sRunning is true and bPaused is not true then Player.TogglePause
   if Player.HasAudio() then Audio.Show the uGame of me
end Player.Sounds

-------------------------------------------------------------------- LIB_INPUT (rebindable controls)

-- A game with an actions file beside its script (<script name>.input.txt) gets LIB_INPUT: the
-- player reads the file, polls once a step, and the ... menu offers "Controls...". The game asks
-- Input.Down("jump") instead of key codes. No file, or no LIB_INPUT: everything is as before.
command Player.LoadInput
   local tFile, tLib, tData, tErr
   put false into sInput
   put the uScriptFile of me into tFile
   if tFile is empty then exit Player.LoadInput
   set the itemDelimiter to "."
   put item 1 to -2 of tFile & ".input.txt" into tFile
   if there is no file tFile then exit Player.LoadInput
   put Player.FindLib("LIB_INPUT/livecode/lib_input.livecodescript") into tLib
   if tLib is empty then exit Player.LoadInput
   try
      if "LIB_DATA" is not among the lines of the stacksInUse then
         put Player.FindLib("LIB_DATA/livecode/lib_data.livecodescript") into tData
         if tData is not empty then start using stack tData      -- where the bindings are saved
      end if
      start using stack tLib
      Input.Load the uGame of me, tFile
      put (the result is empty) into sInput
   catch tErr
      put false into sInput
   end try
end Player.LoadInput

-- a library beside the game: looked for in each folder from the game's script upward, and in a
-- "Vibecode3D Common" folder there (an installed copy: vibeapps/common/Vibecode3D Common/<LIB>/...)
function Player.FindLib pRelative
   local tFolder
   put the uScriptFile of me into tFolder
   set the itemDelimiter to "/"
   repeat while the number of items of tFolder > 1
      delete the last item of tFolder
      if there is a file (tFolder & "/" & pRelative) then return tFolder & "/" & pRelative
      if there is a file (tFolder & "/Vibecode3D Common/" & pRelative) then return tFolder & "/Vibecode3D Common/" & pRelative
   end repeat
   return empty
end Player.FindLib

-- s1-26 (16 Dec 2026), the Controls page (LIB_SCREENS GUI/Keybind_Editor): a line for each key of the game. Its names are
-- the lines of LIB_INPUT's own window (an axis has two); a line shows its keys, and the other lines on the same key
function Player.ControlNames
   local tOut, tLine, tErr
   if sInput is not true then return empty
   set the itemDelimiter to tab
   try
      repeat for each line tLine in Input.Lines()
         put item 1 of tLine & return after tOut
      end repeat
   catch tErr
      return empty
   end try
   return char 1 to -2 of tOut
end Player.ControlNames

-- the action and side of a line's name ("jump,pos"); empty: none
function Player.ControlRow pName
   local tLine, tErr
   if sInput is not true then return empty
   set the itemDelimiter to tab
   try
      repeat for each line tLine in Input.Lines()
         if item 1 of tLine is pName then return item 2 of tLine
      end repeat
   catch tErr
   end try
   return empty
end Player.ControlRow

function Player.ControlWords pName
   local tRow, tWords, tRaws, tRaw, tLine, tOther, tAlso, tName, tErr
   put Player.ControlRow(pName) into tRow
   if tRow is empty then return "-"
   try
      put Input.Words(item 1 of tRow, item 2 of tRow) into tWords
      if tWords is empty then put "nothing" into tWords
      put Input.Bindings(item 1 of tRow, item 2 of tRow) into tRaws
      set the itemDelimiter to tab
      repeat for each line tLine in Input.Conflicts()
         if item 1 of tLine is not among the items of tRaws then next repeat
         put item 2 of tLine into tOther
         set the itemDelimiter to comma
         repeat for each item tName in tOther
            if tName is not item 1 of tRow and Input.Title(tName) is not among the items of tAlso then put Input.Title(tName) & comma after tAlso
         end repeat
         set the itemDelimiter to tab
      end repeat
   catch tErr
      return "-"
   end try
   set the itemDelimiter to comma
   if tAlso is not empty then
      delete the last char of tAlso
      replace comma with ", " in tAlso
      put "  (also" && tAlso & ")" after tWords
   end if
   return tWords
end Player.ControlWords

-- a key pressed for a line: it takes the place of that line's keyboard and mouse inputs; saved at once
on Screens.Bind pKey, pCode
   local tRow, tErr, tWhy
   if pKey begins with "controls:" then
      put Player.ControlRow(char 10 to -1 of pKey) into tRow
      if tRow is empty then return "no such line"
      try
         Input.Rebind item 1 of tRow, item 2 of tRow, Input.KeyRaw(pCode)
         put the result into tWhy
         if tWhy is empty then
            Input.Save
            put the result into tWhy
         end if
      catch tErr
         put "the key could not be changed" into tWhy
      end try
      if tWhy is not empty then Player.Message "Controls:" && tWhy, 3000
      return tWhy
   end if
   pass Screens.Bind
end Screens.Bind

command Player.ControlsReset
   local tErr
   if sInput is not true then exit Player.ControlsReset
   try
      Input.ResetApp
      Input.Save
      if the result is not empty then Player.Message "Controls:" && the result, 3000
   catch tErr
      Player.Message "Controls: could not go back to the game's keys", 3000
   end try
   Screens.MenuRedraw
end Player.ControlsReset

-- the ... menu's "Controls...": the game waits (paused) while its controls are changed
command Player.Controls
   local tErr
   if sInput is not true then exit Player.Controls
   if bPaused is not true and sRunning is true then Player.TogglePause
   try
      Input.ShowSettings
      if the result is not empty then Player.Message the result, 3000
   catch tErr
      Player.Message "Controls: could not open the window", 3000
   end try
end Player.Controls

-------------------------------------------------------------------- input

-- in the background: paused, so keys typed in other programs never reach the game (the engine
-- reads the keyboard itself, the keysDown, which sees every key on the PC) and it costs no CPU;
-- back in front: it goes on, unless it was paused before (Escape)
on suspend
   if sRunning is true and bPaused is not true then
      Player.TogglePause
      put true into sAway
      Player.Message "PAUSED: IN THE BACKGROUND (click here to go on)", 0
   end if
   pass suspend
end suspend

on resume
   if sAway is true then
      put false into sAway
      if bPaused is true then Player.TogglePause
   end if
   pass resume
end resume

-- Escape pauses and resumes here; it never reaches the engine (which would stop the game).
-- GameNotes (a front script) sees keys first, so ` and F2 still open the note box.
on rawKeyDown pKey
   -- the note box for the AI (GameNotes, ` or F2) is open: every key is its own, Return saves it (owner, 16 Dec 2026:
   -- the pause menu took Return and the keys away from it); GameNotes closes it on Escape before this
   if Player.NoteTyping() then pass rawKeyDown
   if pKey is 65307 and Player.ConsoleTyping() then
      focus on nothing                    -- Escape in the console line: the keys go back to the game
      exit rawKeyDown
   end if
   if pKey is 65473 then
      Player.Console                      -- F4: the console, shown / hidden
      exit rawKeyDown
   end if
   if pKey is 65307 then
      -- s1-16: on the pause screen from a file Escape first goes back a page, out of "Are you sure?" or out of a name
      if sPauseFile is true and Screens.MenuShown() and Screens.MenuKey(pKey) then exit rawKeyDown
      Player.TogglePause true
      exit rawKeyDown
   end if
   -- the pause screen's keys (Up / Down / Return; a file's: every key it takes) while it is up
   if sScreens and bPaused is true then
      if sPauseFile is true and Screens.MenuShown() then
         if Screens.MenuKey(pKey) then
            exit rawKeyDown
         end if
      else if Screens.Key(pKey) then
         exit rawKeyDown
      end if
   end if
   pass rawKeyDown
end rawKeyDown

on escapeKey
end escapeKey

-- an arrow no game took never reaches the engine: its card navigation (the navigationArrows) would
-- turn the play card away on Left (ISSUES 0020, Bat Duel, 23 Nov 2026). Games read arrows from the
-- keysDown; the console line still gets them while it is typed in.
on arrowKey pKey
   if Player.ConsoleTyping() then pass arrowKey
end arrowKey

-- a menu label (the "...") is found by where the click was, whatever control or card got it. Its menu pops up
-- on the release (mouseUp: the owner, 29 Nov, "the normal expected user interaction with a menu"; popped on
-- mouseDown here, the release that followed closed it). The press itself is kept from the game.
on mouseDown pButton
   if Player.MenuLabelAt(the mouseLoc) is not empty then exit mouseDown
   pass mouseDown
end mouseDown

on mouseUp pButton
   local tLabel
   if the short name of the target is "PlayerMenu" then exit mouseUp
   put Player.MenuLabelAt(the mouseLoc) into tLabel
   if tLabel is not empty then
      Player.MenuOpen tLabel
      exit mouseUp
   end if
   if the short name of the target begins with "PlayerCon" then exit mouseUp   -- the console's own
   if Player.ConsoleTyping() then focus on nothing      -- a click on the game: the keys back to it
   if sRunning is not true or bPaused is true or Player.Loading() then exit mouseUp
   Player.UseMe
   dispatch "Game.OnClick" to card 1 of me with the mouseH, the mouseV, pButton
end mouseUp

-------------------------------------------------------------------- the console (22 Nov 2026)
-- LIB_ig3d's lib_console (the same thinking as iGame3D XT's Window > Console and the xt3d Games
-- bench): F4 or ... > Console shows it in the lower left, the answers above, one line below. Hidden
-- until asked for: the game needs the whole window and its keys. Lines run here (Con.DoHere): the
-- engine's calls and the player's own Player... handlers.

on Player.Console pShow
   local tErr
   if pShow is empty then put not Player.ConsoleShown() into pShow
   if pShow then Player.ConsoleBuild
   if there is not a field "PlayerConIn" of me then exit Player.Console
   lock screen
   set the visible of field "PlayerConOut" of me to pShow
   set the visible of field "PlayerConIn" of me to pShow
   set the visible of button "PlayerConClose" of me to pShow
   Player.PlaceConsole
   unlock screen
   try
      if pShow then
         focus on field "PlayerConIn" of me
         select after char (the number of chars of the text of field "PlayerConIn" of me) of field "PlayerConIn" of me
      else
         focus on nothing
      end if
   catch tErr
   end try
end Player.Console

function Player.ConsoleShown
   if there is not a field "PlayerConIn" of me then return false
   return the visible of field "PlayerConIn" of me
end Player.ConsoleShown

-- true while the console line has the keyboard (the game then waits)
-- the AI note box (GameNotes' field "GameNote") shows in this window, or has the keys
function Player.NoteTyping
   local tErr
   try
      if there is a field "GameNote" of card 1 of me and the visible of field "GameNote" of card 1 of me then return true
      if the focusedObject is not empty and word 1 of the focusedObject is "field" and the short name of the focusedObject is "GameNote" then return true
   catch tErr
   end try
   return false
end Player.NoteTyping

function Player.ConsoleTyping
   local tErr
   if sConLoaded is not true or sConWhy is not empty then return false
   try
      return Con.Typing()
   catch tErr
      return false
   end try
end Player.ConsoleTyping

-- true while a game plays (not paused, not ended): Tab is then the game's
function Player.GamePlays
   return sRunning is true and bPaused is not true
end Player.GamePlays

-- lib_console (lib_suggest and the words beside it), looked for from the game's folder upward
command Player.ConsoleLoad
   local tLib, tErr
   if sConLoaded is true then exit Player.ConsoleLoad
   put true into sConLoaded
   put empty into sConWhy
   if not ("LibConsole" is among the lines of the stacksInUse) then
      put Player.FindLib("LIB_ig3d/livecode/lib_console.livecodescript") into tLib
      if tLib is empty then
         put "No console here: LIB_ig3d/livecode/lib_console.livecodescript is not above this game." into sConWhy
         exit Player.ConsoleLoad
      end if
      try
         start using stack tLib
      catch tErr
         put "No console:" && line 1 of tErr into sConWhy
         exit Player.ConsoleLoad
      end try
   end if
   try
      Con.Load
      if the result is not empty then put "Console:" && the result into sConWhy
   catch tErr
      put "No console:" && line 1 of tErr into sConWhy
   end try
end Player.ConsoleLoad

-- the three controls, coloured on the templates before they are made (house rule)
command Player.ConsoleBuild
   if there is a field "PlayerConIn" of me then exit Player.ConsoleBuild
   Player.ConsoleLoad
   lock messages
   reset the templateField
   set the opaque of the templateField to true
   set the backgroundColor of the templateField to "8,20,12"
   set the foregroundColor of the templateField to "124,255,124"
   set the borderColor of the templateField to "40,90,55"
   set the showBorder of the templateField to true
   set the textFont of the templateField to "Courier New"
   set the textSize of the templateField to 11
   set the visible of the templateField to false
   create field "PlayerConOut" in card 1 of me
   set the lockText of field "PlayerConOut" of me to true
   set the traversalOn of field "PlayerConOut" of me to false
   set the vScrollbar of field "PlayerConOut" of me to true
   set the backgroundColor of the templateField to "10,26,14"
   set the textSize of the templateField to 12
   create field "PlayerConIn" in card 1 of me
   reset the templateField
   reset the templateButton
   set the backgroundColor of the templateButton to "40,90,55"
   set the foregroundColor of the templateButton to "200,255,200"
   set the visible of the templateButton to false
   create button "PlayerConClose" in card 1 of me
   reset the templateButton
   set the label of button "PlayerConClose" of me to "X"
   set the showBorder of button "PlayerConClose" of me to false
   set the opaque of button "PlayerConClose" of me to true
   set the traversalOn of button "PlayerConClose" of me to false
   set the textStyle of button "PlayerConClose" of me to "bold"
   set the textSize of button "PlayerConClose" of me to 11
   set the tooltip of button "PlayerConClose" of me to "Close the console (F4)"
   set the script of button "PlayerConClose" of me to "on mouseUp" & cr & "   Player.Console false" & cr & "end mouseUp"
   unlock messages
   put "Console (F4 hides it). Type Entity. and press Tab; Return runs the line; help lists the groups." & cr & \
         "While you type here the game waits; Escape or a click on the game gives it the keys back." into field "PlayerConOut" of me
   if sConWhy is not empty then
      put cr & sConWhy after field "PlayerConOut" of me
      set the lockText of field "PlayerConIn" of me to true
   else
      Con.Attach the long id of field "PlayerConIn" of me, the long id of field "PlayerConOut" of me, the long id of me
      set the cConHint of field "PlayerConIn" of me to "the engine library is not loaded (open the game from the Game Player)"
   end if
end Player.ConsoleBuild

-- lower left, up to 520 wide; above the game's graphics; the status line goes above it
on Player.PlaceConsole
   local tL, tR, tB, tT
   if not Player.ConsoleShown() then
      if there is a field "PlayerStatus" of me then set the top of field "PlayerStatus" of me to Player.StatusTop()
      exit Player.PlaceConsole
   end if
   put 10 into tL
   put min(tL + 520, the width of me - 60) into tR
   put the height of me - 6 into tB
   put max(kMenuH + 10, tB - 24 - 132) into tT
   set the rect of field "PlayerConOut" of me to tL, tT, tR, tB - 24
   set the rect of field "PlayerConIn" of me to tL, tB - 22, tR, tB
   set the rect of button "PlayerConClose" of me to tR - 20, tT - 19, tR, tT - 1
   set the layer of field "PlayerConOut" of me to top
   set the layer of field "PlayerConIn" of me to top
   set the layer of button "PlayerConClose" of me to top
   if there is a field "PlayerStatus" of me then set the top of field "PlayerStatus" of me to Player.StatusTop()
end Player.PlaceConsole

-- the status line's top: the bottom left, or above the console while it shows
function Player.StatusTop
   if Player.ConsoleShown() then return the top of field "PlayerConOut" of me - 42
   return the height of me - 22
end Player.StatusTop

-- Tab with the keyboard elsewhere in the window (the line's own Tab never comes here). ISSUES 0015:
-- while a game plays it is the game's (it reads the keysDown; a card's tabKey came first), and
-- nothing is done with it here: passed on, the engine would move the keyboard into the line.
-- Paused, ended or no game: the console's Tab (its menu). No console shown: as before.
on tabKey
   if not Player.ConsoleShown() or sConWhy is not empty then pass tabKey
   if Con.TabIsMine(Player.GamePlays()) then Con.TabFromHost the long id of field "PlayerConIn" of me
end tabKey

-- a console line runs here: "this card" is the game's, the engine's calls and Player... handlers work
on Con.DoHere pGlobals, pCode, pIsValue
   local tAnswer, tWas, tErr
   put the defaultStack into tWas
   Player.UseMe
   -- no try here: an error goes up to lib_console, which says it (a catch and throw again is
   -- lost on the 9.6.3 engine); the default stack then stays this window, which does no harm
   if pIsValue then
      do pGlobals & cr & "put (" & pCode & ") into tAnswer"
   else
      do pGlobals & cr & pCode
      put the result into tAnswer
   end if
   -- paused or still: draw once, so what the line changed shows
   put false into bStill
   if sRunning is true and (bPaused is true or Player.ConsoleTyping()) then
      try
         Player.Draw
      catch tErr
      end try
   end if
   if tWas is not empty and there is a stack tWas then set the defaultStack to tWas
   return tAnswer
end Con.DoHere
