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
##   ... > Entities... (and EFFECTS on the pause screen)   the Entity Editor (LIB_EDITOR/entity_editor, 18 Dec 2026): glow, shadow ...
##                     for all objects, a kind or one object, seen at once; it writes the script line for it too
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
## A game's overlay (LIB_SCREENS, 21 Dec 2026, s1-31): a menu file <Game>_overlay.txt (Documents/Data/GUI/Menus, else LIB_SCREENS/Data)
## shows over the game while it plays, under every menu. A click on one of its lines picks it, and the game's Game.OnClick does not
## hear it; its "console line" items run as if typed in the console. ... > Hide overlay / Show overlay. No file: nothing is there.
## From the console: Player.OverlayTry "C:/.../any_menu.txt".
## Pauses the player makes itself (in the background, Sounds..., Controls...) keep the plain message. No
## library: the plain PAUSED message, as before.
## Status and message lines are made when first needed (Player.Status, Player.Message),
## never left on the card as fixed objects.
## One game per Game_Player app (the engine keeps its state in globals); closing the window
## quits that app.
## Custom properties set by GL.Open: uGame (name), uScriptFile, uPrefix (for
## <Prefix>.StartLevel), uLevels (count, 0 = no level menu), uQuitOnClose, uBase (the game uGame is made from, when
## the user saved it under a name of its own with ... > Save game as...; else the same as uGame, or empty).
## Drawing scripts (19 Dec 2026): a game may keep them in <its script's folder>/<Game>/Data/Scripts/Wireframe/<Kind_Name>/ and
## ask for them with Mesh.Drawn. The user's own, over those: Documents/Vibecode3D/Data/Games/<Game>/Data/Scripts/Wireframe/,
## looked for at every start, written by ... > Save game. The game's own files are never written.
######################################################################################

global gEntTyping     -- true while a number is typed in the Entity Editor: the game waits, as for the console
global gSceneObjects, bPaused, bPlaying, bStill, gV3DTickMS   -- gV3DTickMS: a game's own frame time (ms), else kTickMS

constant kTickMS = 33          -- draw once per engine step (the game only changes every 33 ms)
constant kPausedMS = 100       -- paused: no drawing, just look for the resume ten times a second
constant kStillMS = 50         -- still (bStill, set by the game): no step, no drawing until a key or the mouse
constant kMaxPoints = 65000      -- a graphic takes 65535 points at most (Player.SplitBatch)
constant kManyChars = 200000     -- fewer characters can't be that many points: a line is 3 of them (the empty line between counts), at least 10 characters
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
local sTitle      -- s1-02: "main" or "start" while the title card shows (Player.TitleUp); sTitleDue: show it when the loading
local sTitleDue, sTitleSeen   -- screen is gone; sTitleSeen: this window looked for the game's own title card once
local sOver       -- s1-31: true while the game's overlay is up; sOverFile: its file; sOverOff: hidden by the user in this window
local sOverFile, sOverOff, sOverAt
local sApplied    -- true once this window took the saved options (LIB_CONFIG; once, not on Reset or Levels)
local sFxAny, sFxSigs, sFxSigGlow, sFxSeen   -- ef-01: the worked out signatures of what Entity.SetEffect set (gEntityFx), and the
                                             -- gEntityFxN they were worked out for
local sFxGame                                -- the effects the game's own script set when it started (Reset goes back to them)
local sFxSlot, sFxSlotKey, sFxCount          -- which "VB_FX_n" graphic a batch with effects has
local sSwapsMine                             -- true once this game has started: gMeshSwaps is about it
local sShapeGame                             -- the same for Entity.SetShape (the Shape tab)
local sDrawWhy                               -- the user's drawing scripts that failed at the start, one a line
local sGfxGame                               -- the same as sFxGame for Entity.SetGraphic (the Entity Editor's Object tab)
local sOpKey, sOpCount                       -- what each "VB_OP_n" graphic is styled for (Player.OpaqueDraw)
local sGlowUser                              -- true: the user's own Glow (the Screen page) is on
local sEdFrom, sEdLoc                        -- the Entity Editor: what it was opened from (play, pause, menu), where this window was
local sSmooth, sEffects   -- s1-17: the Screen page's Antialias (the view's lines smoothed) and Effects (particles); empty = on

-------------------------------------------------------------------- start / stop

-- the engine library is in every message path and its preOpenStack starts the whole
-- Vibecode3D app (APP.init, a first game.update before Game.OnStart): stop it here
on preOpenStack
end preOpenStack

-- pNoScreen true: the caller puts up the loading screen itself (Player.GoLevel)
on Player.Start pNoScreen
   local tErr, tSwaps
   Player.StopTimer
   Player.UseMe
   put false into bStill
   put empty into sEnded
   Player.LoadInput
   Player.LoadLoading
   Player.LoadScreens
   Player.ScreensDown
   Player.ApplyOptions
   Player.LookTake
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
   Player.MarkersStart
   Player.ApplyHiding
   Player.ApplyLook
   Entity.ClearEffects
   Entity.ClearGraphic
   -- the swaps seen so far stay known at a new level and at Reset (the Shape tab locks those kinds); another game starts with none
   global gMeshSwaps
   if sSwapsMine is true then put gMeshSwaps into tSwaps
   Shape.Begin
   put tSwaps into gMeshSwaps
   put true into sSwapsMine
   global gDrawFolder
   put Player.GameDrawings() into gDrawFolder
   put empty into sDrawWhy
   try
      Vibe.Begin Player.ViewRect()
      dispatch "Game.OnStart" to card 1 of me
      Player.FxLoad                    -- after the game's own Entity.SetEffect lines: what the user saved wins over them
      Vibe.Go
   catch tErr
      Player.Failed tErr, "starting"
      exit Player.Start
   end try
   Player.ApplyGlow
   put 1 into sLevel
   put true into sRunning
   put 0 into sFrames
   Player.OverlayUp
   -- s1-02: a game with its own title card opens on it, once a window (not at Reset or a level)
   if sTitleSeen is not true then
      put true into sTitleSeen
      if Player.OwnTitle() then put true into sTitleDue
   end if
   put the milliseconds into sFPSTick
   Player.BuildMenu
   Player.Message the uGame of me, 1500
   if Shape.Faults() & sDrawWhy is not empty then
      Player.LogError "drawing scripts:" && Shape.Faults() & sDrawWhy, "drawing"
      Player.Message "DRAWING SCRIPT: " & line 1 of (Shape.Faults() & sDrawWhy), 6000
   end if
   try
      Audio.StartMusic
   catch tErr
   end try
   Player.Tick
end Player.Start

-- Engine.Has("markers"): a graphic's marker (Entity.SetGraphic "markerDrawn" ...) is really drawn here, so a game may draw many
-- small things as one graphic with a point for each (Dot Maze's dots). The Python window keeps the property but draws none
command Player.MarkersStart
   global gV3DHas
   local tErr
   try
      -- the Python window has no "the version"
      if the version is not empty then put "markers" into item (the number of items of gV3DHas + 1) of gV3DHas
   catch tErr
   end try
end Player.MarkersStart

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
   -- s1-02: on the title card going on is PLAY (the ... menu's Resume)
   if sTitle is not empty and bPaused is true then
      Player.TitlePlay
      exit Player.TogglePause
   end if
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
   Player.OverlayDown
   put true into sEnded
   Player.Message pText, 0
end Player.Halt

on closeStack
   local tErr
   Player.StopTimer
   if there is a stack "Entity_Editor" then
      delete stack "Entity_Editor"      -- it has no game any more
   end if
   Player.LoadingEnd "quit"
   Player.ScreensDown
   Player.OverlayDown
   if sRunning is true then
      put false into sRunning
      Player.UseMe
      try
         if Vibe.Playing() then Game.Exit
         Audio.StopMusic
      catch tErr
      end try
   end if
   -- the Game_Player app: this window was its only job, so end the program. Not from in here: quitting
   -- while this window closes crashed a program built in OXT-Beyond (ISSUES 0110). A message to this window would never arrive
   -- (destroyStack removes it as it closes), so GameLaunch gets it; without that library, quit here as before
   if the uQuitOnClose of me is true and the environment is "standalone application" then
      Player.PortStop
      if "GameLaunch" is among the lines of the stacksInUse then
         send "GL.Quit" to stack "GameLaunch" in 50 milliseconds
      else
         quit
      end if
   end if
   pass closeStack
end closeStack

-- a game's own AI port (LIB_MCP) ends with it, and its password file goes: left behind, it looked as if a game still
-- listened there (29 Dec 2026). Nothing to do for a game without a port
command Player.PortStop
   local tErr
   if "LIB_MCP" is not among the lines of the stacksInUse then exit Player.PortStop
   try
      if DevServer.Running() then DevServer.Stop
   catch tErr
      -- never in the way of closing
   end try
end Player.PortStop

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
   if sOver is true then Player.OverlayTick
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
         if not Player.ConsoleTyping() and gEntTyping is not true and not Player.Loading() then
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
      -- s1-02: the game's own title card, over its first picture, once the loading screen is gone
      if sTitleDue is true and sRunning is true and not Player.Loading() then
         put false into sTitleDue
         Player.TitleUp "start"
      end if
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
   local tBuf, tLine, tKey, tG, tCol, tUsed, i, tFx, tGlow, tSig, tFxBuf, tSolid, tSolidKey, tTop, tBig
   global gEntityFx, gEntityGfx, gEntityFxN
   Render.BeginFrame
   -- ef-01: objects with effects go into batches of their own, "r,g,b|signature"
   put Player.FxGlowNow() into tGlow
   if tGlow is not sFxSigGlow or gEntityFxN is not sFxSeen then
      put tGlow into sFxSigGlow
      put gEntityFxN into sFxSeen
      put empty into sFxSigs
      put (the keys of gEntityFx is not empty or the keys of gEntityGfx is not empty) into sFxAny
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
         if tSig is not empty then
            if tSig is "hidden" then next repeat
            put "|" & tSig after tCol
            -- a name, an arrow, a filling: one object, one graphic
            if tSig contains "solo:" then
               put "|id:" & tKey after tCol
               if tSig contains "opaque:" then
                  put tCol into tSolidKey[tKey]
                  get Xform.Object(tKey)
                  put item 12 of it & comma & item 10 to 11 of it && tKey && word 1 of tLine & return after tSolid
               end if
            end if
         end if
      end if
      RenderMeshInto word 1 of tLine, tKey, tCol, tBuf, true
   end repeat
   -- with opaque objects the sparks, the laser and the HUD go into graphics above them
   put (tSolid is not empty) into tTop
   Player.DrawFlat "particles", tFx, tGlow, tBuf, tTop
   Player.DrawFlat "shots", tFx, tGlow, tBuf, tTop
   Player.DrawFlat "words", tFx, tGlow, tBuf, tTop
   if sFrames mod 30 is 0 then Player.Background
   repeat for each key tCol in tBuf
      if the number of chars of tBuf[tCol] > kManyChars then put tCol & return after tBig
   end repeat
   repeat for each line tCol in tBig
      Player.SplitBatch tBuf, tCol
   end repeat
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
   if tTop or sOpCount > 0 then Player.OpaqueDraw tFxBuf, tSolid, tSolidKey
   if tFx or sFxCount > 0 or tBig is not empty then Player.FxDraw tFxBuf
   if sOver is true and bPaused is not true then Screens.OverlayStep
   unlock screen
end Player.Draw

-- one graphic takes at most 65535 points, more is an error ("graphic : too many points", ISSUES 0069): many objects of one colour
-- with a detailed shape are more. What is over goes into batches of its own, "r,g,b|...|part:2", drawn as the ones with effects.
-- Cut only at an empty line, where one stroke ends. Not an opaque object or what lies on top of one (one graphic by design)
command Player.SplitBatch @pBuf, pKey
   local tAll, tN, tFrom, tTo, tPart
   if pKey contains "|opaque:" or pKey contains "|top:" then exit Player.SplitBatch
   put pBuf[pKey] into tAll
   put the number of lines of tAll into tN
   if tN <= kMaxPoints then exit Player.SplitBatch
   put 1 into tFrom
   put 0 into tPart
   repeat while tFrom <= tN
      put min(tN, tFrom + kMaxPoints - 1) into tTo
      if tTo < tN then
         repeat while line tTo of tAll is not empty and tTo > tFrom
            subtract 1 from tTo
         end repeat
         if tTo is tFrom then put tFrom + kMaxPoints - 1 into tTo      -- one endless stroke: cut anywhere
      end if
      add 1 to tPart
      if tPart is 1 then
         put line tFrom to tTo of tAll into pBuf[pKey]
      else
         put line tFrom to tTo of tAll into pBuf[pKey & "|part:" & tPart]
      end if
      put tTo + 1 into tFrom
   end repeat
end Player.SplitBatch

-- the sparks, the laser or the HUD's letters into the batches, by colour and by their own effects
command Player.DrawFlat pWho, pFx, pGlow, @pBuf, pTop
   local tOut, tName, tCol, tSig
   if pFx then put Player.FxSig(empty, pWho, pGlow) into tSig
   if tSig is "hidden" then exit Player.DrawFlat
   if tSig contains "solo:" then put "|id:" & toUpper(pWho) after tSig
   if pTop then put "|top:" & pWho after tSig
   if char 1 of tSig is "|" then delete char 1 of tSig
   switch pWho
      case "particles"
         if sEffects is not false then Particles.Render tOut
         break
      case "shots"
         Weapon.Render tOut
         break
      case "words"
         HUD.Render tOut
         break
   end switch
   set the itemDelimiter to comma
   repeat for each key tName in tOut
      if tOut[tName] is empty then next repeat
      put item 1 to 3 of Vibe.Color(tName) into tCol
      if tSig is not empty then put "|" & tSig after tCol
      put tOut[tName] after pBuf[tCol]
   end repeat
end Player.DrawFlat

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
      if pPool is "VB_OP_" then set the layer of graphic tName to Player.OpaqueLayer()
      unlock messages
      switch pPool
         case "VB_"
            put max(sGfxCount, pN) into sGfxCount
            break
         case "VB_OP_"
            put max(sOpCount, pN) into sOpCount
            break
         default
            put max(sFxCount, pN) into sFxCount
      end switch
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
-- LiveCode's graphic effects belong to a graphic, and the view has one graphic a colour. So what has effects is batched by
-- colour AND effects, into graphics of their own ("VB_FX_n"); everything else stays in the plain "VB_n" ones, as before.
-- WHO has WHICH effect is the engine's business: Entity.SetEffect (LIB_ig3d contract_calls; a game's script, the console and
-- the Entity Editor all use it) keeps it in gEntityFx. Here it is drawn, and the user's own choices are kept per game:
-- LIB_CONFIG section "effects_<game>", key "<who>|<effect>" ("kind:Rock|outerGlow"). An outer glow nobody set is the Screen
-- page's Glow (only when the user turned that on: a game's own style never slows the game here).
-- A signature: "outerGlow:<settings>|blendLevel:<settings>", only the effects there are; empty: none

-- what the user saved for this game, over what its script set
command Player.FxLoad
   global gEntityFx, gEntityGfx, gEntityShape
   local tErr, tKey, tSection
   put gEntityFx into sFxGame
   put gEntityGfx into sGfxGame
   Player.LockMarked
   put gEntityShape into sShapeGame
   put false into sGlowUser
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then exit Player.FxLoad
   try
      put Player.FxSection() into tSection
      Player.FxNewWay tSection
      set the itemDelimiter to "|"
      repeat for each line tKey in Config.Keys(tSection)
         Entity.SetEffect item 1 of tKey, item 2 of tKey, Config.Get(tSection, tKey)
      end repeat
      put Player.GfxSection() into tSection
      repeat for each line tKey in Config.Keys(tSection)
         Entity.SetGraphic item 1 of tKey, item 2 of tKey, Config.Get(tSection, tKey)
      end repeat
      Player.ShapeLoad
   catch tErr
      Player.LogError tErr, "reading the saved effects"
   end try
end Player.FxLoad

-- a kind the game's own script draws with markers is many things in one drawing, a point each (Dot Maze's dots): a model from the
-- Shape tab would be one model for all of them, so that tab is locked for it, as for the kinds a game swaps
command Player.LockMarked
   global gMeshSwaps
   local tWho
   repeat for each line tWho in the keys of sGfxGame
      if tWho begins with "kind:" and sGfxGame[tWho]["markerDrawn"] is true then put true into gMeshSwaps[char 6 to -1 of tWho]
   end repeat
end Player.LockMarked

function Player.FxSection
   return "effects_" & the uGame of me
end Player.FxSection

-- keeps what is set now for this one (pEffect empty: for each of its effects); the Entity Editor, when a slider is let go
command Player.FxKeep pWho, pEffect
   local tE
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then exit Player.FxKeep
   if pEffect is empty then put Effect.Names() into pEffect
   set the itemDelimiter to comma
   repeat for each item tE in pEffect
      if Config.Get(Player.FxSection(), pWho & "|" & tE) is not Entity.GetEffect(pWho, tE) then
         Config.Set Player.FxSection(), pWho & "|" & tE, Entity.GetEffect(pWho, tE)
      end if
   end repeat
end Player.FxKeep

-- none of the user's effects are left, saved ones too; those of the game's own script are back
command Player.FxReset
   global gEntityFx
   Entity.ClearEffects
   put sFxGame into gEntityFx
   if "LIB_CONFIG" is among the lines of the stacksInUse then Config.Clear Player.FxSection()
   Player.Redraw
end Player.FxReset

-- the same three for the Object tab's properties (Entity.SetGraphic): LIB_CONFIG section "object_<game>"
function Player.GfxSection
   return "object_" & the uGame of me
end Player.GfxSection

command Player.GfxKeep pWho, pProp
   local tP
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then exit Player.GfxKeep
   if pProp is empty then put Graphic.Names() into pProp
   set the caseSensitive to true
   set the itemDelimiter to comma
   repeat for each item tP in pProp
      if (Config.Get(Player.GfxSection(), pWho & "|" & tP) & "|") is not (Entity.GetGraphic(pWho, tP) & "|") then
         Config.Set Player.GfxSection(), pWho & "|" & tP, Entity.GetGraphic(pWho, tP)
      end if
   end repeat
end Player.GfxKeep

command Player.GfxReset
   global gEntityGfx
   Entity.ClearGraphic
   put sGfxGame into gEntityGfx
   if "LIB_CONFIG" is among the lines of the stacksInUse then Config.Clear Player.GfxSection()
   Player.Redraw
end Player.GfxReset

-- the Shape tab (Entity.SetShape): LIB_CONFIG section "shapes_<game>", key "kind:Rock|shape". Made models and simple shapes are kept
-- at once, as they are written. A script of the user's is a file of its own in Player.UserDrawings(), written by ... > Save game; the
-- section then says which: "script:rock_002.txt". "own": the game's own shape, though there is such a file.
function Player.ShapeSection
   return "shapes_" & the uGame of me
end Player.ShapeSection

function Player.ShapeKept pShape
   set the itemDelimiter to ":"
   return item 1 of pShape is among the words of "gen box prism pyramid sphere" and not (pShape contains return)
end Player.ShapeKept

command Player.ShapeKeep pWho
   local tShape
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then exit Player.ShapeKeep
   put Entity.GetShape(pWho) into tShape
   if tShape contains return then exit Player.ShapeKeep      -- ... > Save game keeps it; until then what was kept stays
   if not Player.ShapeKept(tShape) then put empty into tShape
   if tShape is empty and Shape.Newest(Player.UserDrawings() & "/" & Shape.FolderName(char 6 to -1 of pWho)) is not empty then put "own" into tShape
   if Config.Get(Player.ShapeSection(), pWho & "|shape") is not tShape then Config.Set Player.ShapeSection(), pWho & "|shape", tShape
end Player.ShapeKeep

-- no shape of the user's is left, saved ones too; those of the game's own script are back
command Player.ShapeReset
   local tKind, tFolder
   if "LIB_CONFIG" is among the lines of the stacksInUse then
      Config.Clear Player.ShapeSection()
      -- the user's drawing scripts stay on the disk, not used
      repeat for each line tFolder in Player.DrawnFolders()
         put Player.KindOfFolder(tFolder) into tKind
         if tKind is not empty then Config.Set Player.ShapeSection(), "kind:" & tKind & "|shape", "own"
      end repeat
   end if
   Entity.ClearShape
   repeat for each key tKind in sShapeGame
      Entity.SetShape "kind:" & tKind, sShapeGame[tKind]
   end repeat
   Player.Redraw
end Player.ShapeReset

-- the shapes the user kept, over the game's: what the settings say, then every drawing script of theirs the settings say nothing
-- of ("look for overrides": a file put in the folder is enough). One that fails leaves the game's own shape (Player.Start tells)
command Player.ShapeLoad
   local tSection, tKey, tValue, tKind, tFolder
   put Player.ShapeSection() into tSection
   if Config.Keys(tSection) is not empty then get Player.ShapeTools()
   repeat for each line tKey in Config.Keys(tSection)
      set the itemDelimiter to "|"
      put Config.Get(tSection, tKey) into tValue
      if tValue begins with "script:" then
         Player.ShapeFromFile char 6 to -1 of item 1 of tKey, char 8 to -1 of tValue
      else if Player.ShapeKept(tValue) then
         -- names and numbers only: a script is never run from the settings
         set the itemDelimiter to "|"
         Entity.SetShape item 1 of tKey, tValue
      end if
   end repeat
   repeat for each line tFolder in Player.DrawnFolders()
      put Player.KindOfFolder(tFolder) into tKind
      if tKind is empty or Config.Get(tSection, "kind:" & tKind & "|shape") is not empty then next repeat
      Player.ShapeFromFile tKind, Shape.Newest(Player.UserDrawings() & "/" & tFolder)
   end repeat
end Player.ShapeLoad

-- a drawing script of the user's, from their folder for this game only
command Player.ShapeFromFile pKind, pFile
   local tText
   if pFile is empty or pFile contains "/" or pFile contains "\" or pFile contains ".." then exit Player.ShapeFromFile
   put Player.DrawingBody(Shape.ReadScript(Player.UserDrawings() & "/" & Shape.FolderName(pKind) & "/" & pFile), pKind) into tText
   if tText is empty then
      put pKind & ":" && pFile && "is not there" & return after sDrawWhy
      exit Player.ShapeFromFile
   end if
   if not (tText contains return) then put return & "-- " after tText      -- a script is told by its lines
   get Player.ShapeTools()
   Entity.SetShape "kind:" & pKind, tText
   if the result is not empty then put pKind & ":" && pFile & "," && the result & return after sDrawWhy
end Player.ShapeFromFile

-- the game this is: the one the user's copy was made from, when it is a copy
function Player.BaseGame
   if the uBase of me is not empty then return the uBase of me
   return the uGame of me
end Player.BaseGame

-- the game's own drawing scripts, beside its script
function Player.GameDrawings
   local tFolder
   put the uScriptFile of me into tFolder
   replace "\" with "/" in tFolder
   if not (tFolder contains "/") then return empty
   set the itemDelimiter to "/"
   put Player.BaseGame() & "/Data/Scripts/Wireframe" into item -1 of tFolder
   return tFolder
end Player.GameDrawings

-- the user's, for this game. Needs LIB_CONFIG
function Player.UserDrawings
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then return empty
   return Config.GamesFolder() & "/" & the uGame of me & "/Data/Scripts/Wireframe"
end Player.UserDrawings

-- the kinds' folders with a drawing script of the user's in them
function Player.DrawnFolders
   local tAll, tName, tOut
   put Player.UserDrawings() into tAll
   if tAll is empty or there is not a folder tAll then return empty
   repeat for each line tName in folders(tAll)
      if tName begins with "." then next repeat
      if Shape.Newest(tAll & "/" & tName) is not empty then put tName & return after tOut
   end repeat
   return char 1 to -2 of tOut
end Player.DrawnFolders

-- Duel_Bat -> Duel.Bat: what the script's first line says ("-- Duel.Bat"), else the mesh with that folder's name
function Player.KindOfFolder pFolder
   global gMeshCache
   local tLine, tKind
   put line 1 of Shape.ReadScript(Player.UserDrawings() & "/" & pFolder & "/" & Shape.Newest(Player.UserDrawings() & "/" & pFolder)) into tLine
   if word 1 of tLine is "--" and Shape.FolderName(word 2 to -1 of tLine) is pFolder then return word 2 to -1 of tLine
   repeat for each line tKind in the keys of gMeshCache
      if Shape.FolderName(tKind) is pFolder then return tKind
   end repeat
   return empty
end Player.KindOfFolder

-- a drawing script without its first line "-- Duel.Bat"
function Player.DrawingBody pText, pKind
   if word 1 of line 1 of pText is "--" and word 2 to -1 of line 1 of pText is pKind then delete line 1 of pText
   return word 1 to -1 of pText
end Player.DrawingBody

-- what there is to start from for a kind's own script (the Shape tab): the user's last one, else the game's; empty: neither
function Player.DrawingText pKind
   local tFolder, tText
   put Player.UserDrawings() & "/" & Shape.FolderName(pKind) into tFolder
   if pKind is not empty and Shape.Newest(tFolder) is not empty then
      put Player.DrawingBody(Shape.ReadScript(tFolder & "/" & Shape.Newest(tFolder)), pKind) into tText
   end if
   if tText is empty then put Player.DrawingBody(Shape.Drawing(pKind), pKind) into tText
   return tText
end Player.DrawingText

-- true: the own script this kind has now is the one on the disk
function Player.DrawingSaved pKind
   local tFile
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then return false
   put Config.Get(Player.ShapeSection(), "kind:" & pKind & "|shape") into tFile
   if tFile begins with "script:" then
      delete char 1 to 7 of tFile
   else if tFile is empty then
      put Shape.Newest(Player.UserDrawings() & "/" & Shape.FolderName(pKind)) into tFile
   else
      return false
   end if
   if tFile is empty then return false
   set the caseSensitive to true
   return Player.DrawingBody(Shape.ReadScript(Player.UserDrawings() & "/" & Shape.FolderName(pKind) & "/" & tFile), pKind) is Entity.GetShape("kind:" & pKind)
end Player.DrawingSaved

-------------------------------------------------------------------- Save game, Save game as... (19 Dec 2026)

-- the effects, models and simple shapes are kept as they are set, in the user's settings. What is written here can go to another
-- computer: the user's own drawing scripts (each save of a changed one is a new number, the older stay) and those settings (look.txt). the result: empty, or why not
command Player.SaveGame
   global gEntityShape, gEntityFxN
   local tKind, tFile, tText, tN, tErr, tWhy
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then
      Player.Message "NOT SAVED: LIB_CONFIG is not here", 4000
      return "LIB_CONFIG is not here"
   end if
   put 0 into tN
   set the caseSensitive to true
   try
      repeat for each key tKind in gEntityShape
         put gEntityShape[tKind] into tText
         if not (tText contains return) then next repeat
         if tText is sShapeGame[tKind] or Player.DrawingSaved(tKind) then next repeat
         put Player.DrawingWrite(tKind, tText) into tFile
         if tFile is empty then
            put "the file for" && tKind && "could not be written" into tWhy
            next repeat
         end if
         Config.Set Player.ShapeSection(), "kind:" & tKind & "|shape", "script:" & tFile
         add 1 to tN
      end repeat
      if tWhy is empty and not Player.LookWrite() then put "look.txt could not be written in" && Config.GamesFolder() into tWhy
   catch tErr
      put line 1 of tErr into tWhy
      Player.LogError tErr, "saving the game"
   end try
   add 1 to gEntityFxN      -- an open Entity Editor says it again: saved
   if tWhy is not empty then
      Player.Message "NOT SAVED: " & tWhy, 6000
      return tWhy
   end if
   if tN is 0 then
      Player.Message "SAVED: " & the uGame of me, 2500
   else if tN is 1 then
      Player.Message "SAVED: " & the uGame of me & ", 1 new drawing", 2500
   else
      Player.Message "SAVED: " & the uGame of me & "," && tN && "new drawings", 2500
   end if
   return empty
end Player.SaveGame

-- look.txt: the settings of this game that make its look, "section<tab>key<tab>value" a line. "look_<game>" in the settings knows
-- the file last written or taken, so that only one from somewhere else is taken. true: written, or there is nothing to write
function Player.LookWrite
   local tSection, tKey, tText, tFolder
   repeat for each item tSection in "effects,object,shapes,neon"
      repeat for each line tKey in Config.Keys(tSection & "_" & the uGame of me)
         put tSection & tab & tKey & tab & Config.Get(tSection & "_" & the uGame of me, tKey) & return after tText
      end repeat
   end repeat
   put Config.GamesFolder() & "/" & the uGame of me into tFolder
   if tText is empty and there is not a file (tFolder & "/look.txt") then return true
   Config.MakeFolder tFolder
   put "# the look of" && the uGame of me & ": section, key, value" & return before tText
   put textEncode(tText, "UTF-8") into url ("binfile:" & tFolder & "/look.txt")
   if the result is not empty or there is not a file (tFolder & "/look.txt") then return false
   Config.Set "look_" & the uGame of me, "file", Player.LookMark()
   return true
end Player.LookWrite

-- a look.txt that came from another computer: its lines go into the settings, once; what it says nothing of stays
command Player.LookTake
   local tLine, tMark, tErr
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then exit Player.LookTake
   try
      put Player.LookMark() into tMark
      if tMark is empty or tMark is Config.Get("look_" & the uGame of me, "file") then exit Player.LookTake
      set the itemDelimiter to tab
      repeat for each line tLine in Shape.ReadScript(Config.GamesFolder() & "/" & the uGame of me & "/look.txt")
         if item 1 of tLine is not among the words of "effects object shapes neon" or item 2 of tLine is empty then next repeat
         Config.Set item 1 of tLine & "_" & the uGame of me, item 2 of tLine, item 3 to -1 of tLine
      end repeat
      Config.Set "look_" & the uGame of me, "file", tMark
   catch tErr
      Player.LogError tErr, "reading look.txt"
   end try
end Player.LookTake

-- tells one look.txt from another; empty: there is none
function Player.LookMark
   local tFile, tHex
   put Config.GamesFolder() & "/" & the uGame of me & "/look.txt" into tFile
   if there is not a file tFile then return empty
   get binaryDecode("H*", md5Digest(url ("binfile:" & tFile)), tHex)
   return tHex
end Player.LookMark

-- a new file <name>_<next number>.txt; its name, or empty
function Player.DrawingWrite pKind, pText
   local tFolder, tNewest, tN, tName
   put Player.UserDrawings() & "/" & Shape.FolderName(pKind) into tFolder
   Config.MakeFolder tFolder
   put Shape.Newest(tFolder) into tNewest
   set the caseSensitive to true
   if tNewest is not empty and Player.DrawingBody(Shape.ReadScript(tFolder & "/" & tNewest), pKind) is pText then return tNewest      -- taken off and used again
   set the caseSensitive to false
   if not matchText(tNewest, "(?i)_([0-9]+)[.]txt$", tN) then put 0 into tN
   set the itemDelimiter to "."
   put toLower(Shape.FolderName(item -1 of pKind)) & "_" & format("%03d", tN + 1) & ".txt" into tName
   put textEncode("-- " & pKind & return & pText & return, "UTF-8") into url ("binfile:" & tFolder & "/" & tName)
   if there is a file (tFolder & "/" & tName) then return tName
   return empty
end Player.DrawingWrite

-- the game under a name of its own, with all that is set now; the window goes on as that one. It has no copy of the game's script:
-- game.txt says which game it is made from. pName empty: asked for in the window. the result: empty, or why not
command Player.SaveGameAs pName
   local tKey, tWhy, tFrom, tFolder, tFile, tSection, tLine, tErr, tTitle
   if pName is empty then
      Player.AskName
      return empty
   end if
   put Player.NameKey(pName) into tKey
   put Player.NameWrong(tKey) into tWhy
   if tWhy is not empty then
      Player.Message "NOT SAVED: " & tWhy, 5000
      return tWhy
   end if
   put the uGame of me into tFrom
   put Player.UserDrawings() into tFolder
   try
      Config.MakeFolder Config.GamesFolder() & "/" & tKey
      put textEncode("name" & tab & word 1 to -1 of pName & return & "base" & tab & Player.BaseGame() & return & "from" & tab & tFrom & return & "saved" & tab & the seconds & return, "UTF-8") \
            into url ("binfile:" & Config.GamesFolder() & "/" & tKey & "/game.txt")
      if Config.BaseGame(tKey) is empty then
         put "the folder could not be written:" && Config.GamesFolder() into tWhy
         Player.Message "NOT SAVED: " & tWhy, 6000
         return tWhy
      end if
      repeat for each item tSection in "effects,object,shapes,neon"      -- neon: a glow of its own (LIB_SCREENS)
         Config.Clear tSection & "_" & tKey
         repeat for each line tLine in Config.Keys(tSection & "_" & tFrom)
            Config.Set tSection & "_" & tKey, tLine, Config.Get(tSection & "_" & tFrom, tLine)
         end repeat
      end repeat
      repeat for each line tLine in Player.DrawnFolders()
         Config.MakeFolder Config.GamesFolder() & "/" & tKey & "/Data/Scripts/Wireframe/" & tLine
         repeat for each line tFile in files(tFolder & "/" & tLine)
            if not (tFile ends with ".txt") then next repeat
            put url ("binfile:" & tFolder & "/" & tLine & "/" & tFile) into url ("binfile:" & Config.GamesFolder() & "/" & tKey & "/Data/Scripts/Wireframe/" & tLine & "/" & tFile)
         end repeat
      end repeat
   catch tErr
      Player.LogError tErr, "saving the game as" && tKey
      Player.Message "NOT SAVED: " & line 1 of tErr, 6000
      return line 1 of tErr
   end try
   if the uBase of me is empty then set the uBase of me to tFrom
   set the uGame of me to tKey
   put the title of me into tTitle
   replace tFrom with tKey in tTitle
   set the title of me to tTitle
   Player.SaveGame
   put the result into tWhy
   Player.BuildMenu
   return tWhy
end Player.SaveGameAs

-- this game and those saved from it, one a line; empty: none was saved
function Player.Versions
   local tLine, tOut
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then return empty
   set the itemDelimiter to tab
   repeat for each line tLine in Config.SavedGames()
      if item 2 of tLine is Player.BaseGame() then put return & item 1 of tLine after tOut
   end repeat
   if tOut is empty then return empty
   return Player.BaseGame() & tOut
end Player.Versions

-- another of them in this window, from its start (they share the script)
command Player.OpenVersion pName
   local tTitle
   if pName is not among the lines of Player.Versions() then exit Player.OpenVersion
   if the uBase of me is empty then set the uBase of me to the uGame of me
   put the title of me into tTitle
   replace (the uGame of me) with pName in tTitle
   set the title of me to tTitle
   set the uGame of me to pName
   Player.Start
end Player.OpenVersion

-- the name as a folder, a file and a word on the command line can have it: My Duel -> My_Duel
function Player.NameKey pName
   return char 1 to 40 of Shape.FolderName(word 1 to -1 of pName)
end Player.NameKey

-- why a saved game can't have this name; empty: it can
function Player.NameWrong pKey
   local tFolder, tPlace
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then return "LIB_CONFIG is not here"
   if not matchText(pKey, "[A-Za-z0-9]") then return "the name needs a letter or a digit"
   if matchText(pKey, "(?i)^(con|prn|aux|nul|com[0-9]|lpt[0-9])$") then return "Windows keeps that name for itself"
   set the itemDelimiter to "/"
   put the uScriptFile of me into tFolder
   delete item -1 of tFolder
   repeat for each line tPlace in tFolder & return & Player.FindPlace("LIB_GAMES/Vibecode3D_Games") & return & Player.FindPlace("LIB_EDITOR/iGame3D_XT")
      if tPlace is not empty and there is a file (tPlace & "/Vibecode3D_Play_" & pKey & ".livecodescript") then return "there is a game" && pKey
   end repeat
   -- capitals make no other name (a list, so it is so on every kind of disk)
   if there is a folder Config.GamesFolder() and pKey is among the lines of folders(Config.GamesFolder()) then return pKey && "is there already"
   return empty
end Player.NameWrong

-- a folder somewhere above the game's script; empty: none
function Player.FindPlace pRelative
   local tFolder
   put the uScriptFile of me into tFolder
   set the itemDelimiter to "/"
   repeat while the number of items of tFolder > 1
      delete the last item of tFolder
      if there is a folder (tFolder & "/" & pRelative) then return tFolder & "/" & pRelative
   end repeat
   return empty
end Player.FindPlace

-- the name typed in the window, the game waiting (a built Game_Player has no ask window): Return saves, Escape or an empty name doesn't
command Player.AskName
   local tTop
   Player.NameDone
   Player.Message "SAVE GAME AS:  a name, then Return     (Escape: don't)", 0
   put true into gEntTyping
   put the height of me div 2 + 20 into tTop
   lock messages
   reset the templateField
   set the backgroundColor of the templateField to "20,24,40"
   set the foregroundColor of the templateField to "255,255,255"
   create field "PlayerSaveName" in card 1 of me
   reset the templateField
   set the rect of field "PlayerSaveName" of me to the width of me div 2 - 180, tTop, the width of me div 2 + 180, tTop + 32
   set the opaque of field "PlayerSaveName" of me to true
   set the lockText of field "PlayerSaveName" of me to false
   set the traversalOn of field "PlayerSaveName" of me to true
   set the dontWrap of field "PlayerSaveName" of me to true
   set the textSize of field "PlayerSaveName" of me to 18
   set the script of field "PlayerSaveName" of me to "on returnInField" & return & "   Player.NameTyped the text of me" & return & "end returnInField" & return & \
         "on enterInField" & return & "   Player.NameTyped the text of me" & return & "end enterInField"
   unlock messages
   set the text of field "PlayerSaveName" of me to "My" && Player.BaseGame()
   select the text of field "PlayerSaveName" of me
end Player.AskName

-- after the field's own handler is through: it is deleted
on Player.NameTyped pName
   send "Player.NameTaken" && quote & Shape.FolderName(line 1 of pName) & quote to me in 10 milliseconds
end Player.NameTyped

on Player.NameTaken pName
   Player.NameDone
   if pName is empty then exit Player.NameTaken
   Player.SaveGameAs pName
end Player.NameTaken

command Player.NameDone
   if there is not a field "PlayerSaveName" of me then exit Player.NameDone
   lock messages
   delete field "PlayerSaveName" of me
   unlock messages
   put false into gEntTyping
   Player.Message empty
end Player.NameDone

-- iGame3D XT's model makers in use, found from the game's folder (LIB_DATA/Tools; an install has them in Vibecode3D Common/Tools); false: not here
function Player.ShapeTools
   local tName, tFile, tErr
   repeat for each item tName in "v3d_props,v3d_buildings,v3d_figures"
      if tName is among the lines of the stacksInUse then next repeat
      put Player.FindLib("LIB_DATA/Tools/" & tName & ".livecodescript") into tFile
      if tFile is empty then put Player.FindLib("LIB_EDITOR/iGame3D_XT/Tools/" & tName & ".livecodescript") into tFile
      if tFile is empty then put Player.FindLib("Tools/" & tName & ".livecodescript") into tFile
      if tFile is empty then return false
      try
         start using stack tFile
      catch tErr
         return false
      end try
   end repeat
   return true
end Player.ShapeTools

-- true when the game's script gives objects another mesh while it plays
function Player.SwapsShapes
   return the script of card 1 of me contains "Entity.SetMesh"
end Player.SwapsShapes

-- the Effects page of 18 Dec kept "glow 75", "size 12", "color white" ...: turned once into whole effects
command Player.FxNewWay pSection
   local tKey, tOld, tWho, tV, tE, tText
   set the itemDelimiter to "|"
   repeat for each line tKey in Config.Keys(pSection)
      if item 2 of tKey is among the words of "glow size color inner shadow overlay blend" then put Config.Get(pSection, tKey) into tOld[item 1 of tKey][item 2 of tKey]
   end repeat
   repeat for each key tWho in tOld
      put tOld[tWho]["glow"] into tV
      if tV is "off" then
         Config.Set pSection, tWho & "|outerGlow", "off"
      else if tV is a number then
         put "opacity=" & round(tV * 2.55) into tText
         if tOld[tWho]["size"] is a number then put ";size=" & tOld[tWho]["size"] after tText
         if tOld[tWho]["color"] is not empty then put ";color=" & Player.FxOldColor(tOld[tWho]["color"]) after tText
         Config.Set pSection, tWho & "|outerGlow", Effect.Text("outerGlow", tText)
      end if
      repeat for each item tE in "inner innerGlow|shadow dropShadow"
         put tOld[tWho][word 1 of tE] into tV
         if tV is "off" then
            Config.Set pSection, tWho & "|" & word 2 of tE, "off"
         else if tV is a number then
            Config.Set pSection, tWho & "|" & word 2 of tE, Effect.Text(word 2 of tE, "opacity=" & round(tV * 2.55))
         end if
      end repeat
      put tOld[tWho]["overlay"] into tV
      if tV is "off" then
         Config.Set pSection, tWho & "|colorOverlay", "off"
      else if tV is not empty then
         Config.Set pSection, tWho & "|colorOverlay", Effect.Text("colorOverlay", "color=" & Player.FxOldColor(tV))
      end if
      put tOld[tWho]["blend"] into tV
      if tV is not empty then Config.Set pSection, tWho & "|blendLevel", Effect.Text("blendLevel", tV)
      repeat for each item tE in "glow|size|color|inner|shadow|overlay|blend"
         if tOld[tWho][tE] is not empty then Config.Set pSection, tWho & "|" & tE, empty
      end repeat
   end repeat
end Player.FxNewWay

-- that page's colours, a little softer than the engine's of the same names
function Player.FxOldColor pName
   set the itemDelimiter to ":"
   repeat for each word tPair in "red:255,60,60 orange:255,150,40 yellow:255,240,80 green:80,255,110 cyan:70,235,255 blue:80,120,255 purple:190,90,255 white:255,255,255"
      if item 1 of tPair is pName then return item 2 of tPair
   end repeat
   return "own"
end Player.FxOldColor

-- the Screen page's Glow as an outer glow; empty: off
function Player.FxGlowNow
   if sGlowUser is not true or View.Get("glow") is not true then return empty
   return "color=own;blendMode=normal;opacity=" & min(255, max(0, round(View.Get("glowOpacity") + 0))) & ";filter=gaussian;size=" & \
         round(View.Get("glowSize") + 0) & ";spread=" & max(0, round(View.Get("glowSpread") + 0))
end Player.FxGlowNow

-- (effects first, then what Entity.SetGraphic set: Graphic.Sig; "hidden": not drawn at all)
-- the signature of an object (its kind and id) or of "words", "shots", "particles" (no kind), worked out once a kind, and
-- once an object with effects of its own. pGlow: Player.FxGlowNow()
function Player.FxSig pKind, pKey, pGlow
   global gEntityFx, gEntityGfx
   local tWho, tE, tV, tOut
   if pKind is empty then
      put pKey into tWho
   else if gEntityFx["object:" & pKey] is an array or gEntityGfx["object:" & pKey] is an array then
      put "object:" & pKey into tWho
   else
      put "kind:" & pKind into tWho
   end if
   if sFxSigs[tWho] is not empty then
      if sFxSigs[tWho] is "none" then return empty
      return sFxSigs[tWho]
   end if
   set the itemDelimiter to comma
   repeat for each item tE in Effect.Names()
      put Entity.ShownEffect(tWho, tE) into tV
      if tV is empty and tE is "outerGlow" and not Player.FxGlowOff(tWho, pKind) then put pGlow into tV
      if tV is not empty then put tE & ":" & tV & "|" after tOut
   end repeat
   put Graphic.Sig(tWho) into tV
   if tV is "hidden" then
      put "hidden" into sFxSigs[tWho]
      return "hidden"
   end if
   if tV is not empty then put tV & "|" after tOut
   if tOut is empty then
      put "none" into sFxSigs[tWho]
      return empty
   end if
   delete the last char of tOut
   put tOut into sFxSigs[tWho]
   return tOut
end Player.FxSig

-- true when the outer glow was turned off here, not just never set (the Screen page's Glow stays away then)
function Player.FxGlowOff pWho, pKind
   local tV
   put Entity.GetEffect(pWho, "outerGlow") into tV
   if pKind is empty then return tV is "off"
   if tV is empty then put Entity.GetEffect("kind:" & pKind, "outerGlow") into tV
   if tV is empty then put Entity.GetEffect("all", "outerGlow") into tV
   return tV is "off"
end Player.FxGlowOff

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
      Player.FxStyle the long id of graphic tG, tKey
      set the points of graphic tG to pBuf[tKey]
   end repeat
   repeat with n = 1 to sFxCount
      if tUsed[n] is true then next repeat
      if there is a graphic ("VB_FX_" & n) and the points of graphic ("VB_FX_" & n) is not empty then set the points of graphic ("VB_FX_" & n) to empty
   end repeat
end Player.FxDraw

-- a batch's colour and effects ("r,g,b|signature") on a graphic (its long id); the Entity Editor's preview uses it too
command Player.FxStyle pG, pKey
   local tCol, tHave, tOne, tE, tA, tAt
   set the itemDelimiter to "|"
   put item 1 of pKey into tCol
   repeat for each item tOne in item 2 to -1 of pKey
      put offset(":", tOne) into tAt
      put char tAt + 1 to -1 of tOne into tHave[char 1 to tAt - 1 of tOne]
   end repeat
   set the foregroundColor of pG to tCol
   Player.GfxStyle pG, tCol, tHave
   put Effect.Array(tHave["blendLevel"]) into tA
   set the blendLevel of pG to tA["level"] + 0
   set the itemDelimiter to comma
   repeat for each item tE in "outerGlow,innerGlow,colorOverlay,innerShadow,dropShadow"
      if tHave[tE] is empty then
         set the tE of pG to empty
         next repeat
      end if
      put Effect.Array(tHave[tE]) into tA
      if tA["color"] is "own" then put tCol into tA["color"]
      if tA["color"] is "half" then put (item 1 of tCol) div 2 & comma & (item 2 of tCol) div 2 & comma & (item 3 of tCol) div 2 into tA["color"]
      set the tE of pG to tA
   end repeat
end Player.FxStyle

-- the Object tab's properties on a graphic; pHave[property] as Graphic.Sig wrote them, what is not there gets its standard (the
-- graphic may have been another batch's). Markers need the polygon style (a line shows none) and have colours of their own.
command Player.GfxStyle pG, pCol, @pHave
   local tP, tV
   set the itemDelimiter to comma
   if pHave["markerDrawn"] is true then
      if the style of pG is not "polygon" then set the style of pG to "polygon"
      put pHave["markerShape"] into tV
      if tV is empty then put Graphic.Standard("markerShape") into tV
      if pHave["markerSize"] is empty then put Graphic.Standard("markerSize") into pHave["markerSize"]
      set the markerPoints of pG to Graphic.Marker(tV, pHave["markerSize"])
      set the hiliteColor of pG to pCol
      set the borderColor of pG to pCol
   else
      if the style of pG is not "line" then set the style of pG to "line"
   end if
   repeat for each item tP in "disabled,showName,startArrow,endArrow,markerDrawn,markerFilled,lineSize,markerLineSize"
      put pHave[tP] into tV
      if tV is empty then put Graphic.Standard(tP) into tV
      if the tP of pG is not tV then set the tP of pG to tV
   end repeat
   put pHave["antialiased"] into tV
   if tV is empty then put (sSmooth is not false) into tV
   set the antialiased of pG to tV
   put pHave["dashes"] into tV
   if tV is "none" then put empty into tV
   set the dashes of pG to tV
   if pHave["showName"] is true then
      if pHave["label"] is empty then
         put pHave["id"] into tV
      else
         get binaryEncode("H*", pHave["label"])
         put textDecode(it, "UTF-8") into tV
      end if
      set the caseSensitive to true
      if the label of pG is not tV then set the label of pG to tV
   end if
end Player.GfxStyle

-- opaque: the object's outline on the screen, filled in the background colour, below its own lines and above what is further
-- away. The "VB_OP_n" graphics lie above the others, VB_OP_1 on top. In order: the furthest object's filling, its lines, the next one's ...
-- then the sparks, the laser and the HUD. The plain lines of a nearer object that is NOT opaque are covered too: only opaque ones
-- are in order of distance (a graphic for every object of a game would be slow).
--   pBuf: the batches with a signature (what is drawn here is taken out)   pPlaces: a line each: "z,x,y id mesh", as the camera
--   sees it   pKeys[id]: its batch
command Player.OpaqueDraw @pBuf, pPlaces, @pKeys
   local tLine, n, tKey, tBack, tWho, tFar, tMesh, i, tKeys, tPoints
   put 0 into n
   put sBG into tBack
   if tBack is empty then put "0,0,0" into tBack
   set the itemDelimiter to comma
   sort lines of pPlaces descending numeric by item 1 of each
   repeat for each line tLine in pPlaces
      put pKeys[word 2 of tLine] into tKey
      if pBuf[tKey] is empty then next repeat         -- out of sight
      put word 1 of tLine into tFar
      put sqrt(item 1 of tFar ^ 2 + item 2 of tFar ^ 2 + item 3 of tFar ^ 2) into tFar
      put Vibe.Mesh(word 3 of tLine) into tMesh
      if tFar > tMesh["radius"] + 0 then              -- from inside it nothing is filled
         add 1 to n
         put tBack & "|fill" into tKeys[n]
         put Player.Outline(pBuf[tKey]) into tPoints[n]
      end if
      add 1 to n
      put tKey into tKeys[n]
      put pBuf[tKey] into tPoints[n]
      delete variable pBuf[tKey]
   end repeat
   repeat for each item tWho in "particles,shots,words"
      if pPlaces is empty then exit repeat
      repeat for each line tKey in the keys of pBuf
         if not (tKey ends with ("|top:" & tWho)) then next repeat
         add 1 to n
         put tKey into tKeys[n]
         put pBuf[tKey] into tPoints[n]
         delete variable pBuf[tKey]
      end repeat
   end repeat
   repeat with i = 1 to n
      -- VB_OP_1, the top one, first: a new graphic is put below the ones there are
      Player.OpaqueSet i, tKeys[n - i + 1], tPoints[n - i + 1]
   end repeat
   repeat with i = n + 1 to sOpCount
      if there is a graphic ("VB_OP_" & i) and the points of graphic ("VB_OP_" & i) is not empty then set the points of graphic ("VB_OP_" & i) to empty
   end repeat
end Player.OpaqueDraw

command Player.OpaqueSet pN, pKey, pPoints
   local tG
   put Player.Graphic(pN, "VB_OP_") into tG
   -- the same look as the last frame's, whoever it is now: not styled again (the id counts only where it is written)
   if not (pKey contains "|showName:true") and pKey contains "|id:" then delete char offset("|id:", pKey) to -1 of pKey
   if sOpKey[pN] is not pKey then
      put pKey into sOpKey[pN]
      if pKey ends with "|fill" then
         Player.FxStyle the long id of graphic tG, char 1 to -6 of pKey
         set the style of graphic tG to "polygon"
         set the backgroundColor of graphic tG to the foregroundColor of graphic tG
         set the opaque of graphic tG to true
      else
         set the opaque of graphic tG to false
         Player.FxStyle the long id of graphic tG, pKey
      end if
   end if
   set the points of graphic tG to pPoints
end Player.OpaqueSet

-- the layer of a new "VB_OP_n": just above the view's other graphics, so below the ones made before it (VB_OP_1 stays the top
-- one) and below the menu, the messages and whatever else lies over the view
function Player.OpaqueLayer
   local i, tTop
   put 0 into tTop
   repeat with i = 1 to max(sGfxCount, sFxCount)
      if there is a graphic ("VB_" & i) then put max(tTop, the layer of graphic ("VB_" & i)) into tTop
      if there is a graphic ("VB_FX_" & i) then put max(tTop, the layer of graphic ("VB_FX_" & i)) into tTop
   end repeat
   return max(1, tTop)
end Player.OpaqueLayer

-- the line drawn round all these points (their convex hull), closed
function Player.Outline pPoints
   local tLine, tSeen, tAll, tX, tY, i, n, k, tPass, tOut, tLow
   set the itemDelimiter to comma
   filter pPoints without empty
   repeat for each line tLine in pPoints
      put true into tSeen[tLine]
   end repeat
   put the keys of tSeen into tAll
   if the number of lines of tAll < 3 then return empty
   sort lines of tAll numeric by item 2 of each
   sort lines of tAll numeric by item 1 of each
   put 0 into k
   repeat with tPass = 1 to 2
      put k + 1 into tLow
      put 0 into n
      repeat for each line tLine in tAll
         repeat while k > tLow
            if (tX[k] - tX[k-1]) * (item 2 of tLine - tY[k-1]) - (tY[k] - tY[k-1]) * (item 1 of tLine - tX[k-1]) > 0 then exit repeat
            subtract 1 from k
         end repeat
         add 1 to k
         put item 1 of tLine into tX[k]
         put item 2 of tLine into tY[k]
      end repeat
      if tPass is 1 then
         sort lines of tAll descending numeric by item 2 of each
         sort lines of tAll descending numeric by item 1 of each
      end if
   end repeat
   repeat with i = 1 to k
      put tX[i] & comma & tY[i] & return after tOut
   end repeat
   return tOut & tX[1] & comma & tY[1]
end Player.Outline

-- an object's points on the screen now, as its graphic has them (the Entity Editor's Object tab); empty: out of sight
function Player.FxPoints pId
   local tMesh
   put Entity.Get(pId, "mesh") into tMesh
   if tMesh is empty then return empty
   return RenderMeshPoints(tMesh, pId)
end Player.FxPoints

-- the kinds of object in the game now, a line each: mesh tab how many / the objects of one kind
function Player.FxKinds
   local tLine, tN, tKey, tOut
   repeat for each line tLine in gSceneObjects
      add 1 to tN[word 1 of tLine]
   end repeat
   repeat for each key tKey in tN
      put tKey & tab & tN[tKey] & return after tOut
   end repeat
   delete the last char of tOut
   sort lines of tOut
   return tOut
end Player.FxKinds

function Player.FxObjects pKind
   return Scene.Objects(pKind)
end Player.FxObjects

-- the colour an object (or, without one, the kind's first) is drawn in
function Player.FxColor pId
   local tLine, tG
   repeat for each line tLine in gSceneObjects
      if word 2 of tLine is not pId then next repeat
      put word 3 of tLine into tG
      if tG is empty then put pId into tG
      set the itemDelimiter to comma
      return item 1 to 3 of Vibe.Color(tG)
   end repeat
   return "255,255,255"
end Player.FxColor

-------------------------------------------------------------------- the Entity Editor (LIB_EDITOR/entity_editor, 18 Dec 2026)
-- EFFECTS on the pause screen and ... > Entities: a window beside the game. The game stands still without its menu, so every
-- change is seen at once; the editor's own button lets it play. One per player, in this same program (the effects are in its memory).

on Player.EntityEditor
   local tFile, tErr, tWhy, tPlace
   if there is a stack "Entity_Editor" then
      if the uOpen of stack "Entity_Editor" is true then
         go stack "Entity_Editor"
         exit Player.EntityEditor
      end if
      -- one just closed can stay in memory a moment longer: never shown again, a new one is made
      lock messages
      delete stack "Entity_Editor"
      unlock messages
   end if
   if sRunning is not true or Player.Loading() then
      Player.Message "Entities: when the game has started", 2000
      exit Player.EntityEditor
   end if
   put Player.FindLib("LIB_EDITOR/entity_editor/entity_editor.livecodescript") into tFile
   if tFile is empty then
      Player.Message "No Entity Editor here", 2500
      exit Player.EntityEditor
   end if
   put "play" into sEdFrom
   if bPaused is true then
      put "pause" into sEdFrom
      if sPauseFile is true then put "menu" into sEdFrom
   end if
   if bPaused is not true then Player.TogglePause
   Player.ScreensDown
   Player.Message empty
   try
      lock messages
      create invisible stack "Entity_Editor"
      unlock messages
      set the script of stack "Entity_Editor" to textDecode(URL ("binfile:" & tFile), "UTF-8")
      put the result into tWhy
      if tWhy is empty then
         dispatch "Ent.Build" to stack "Entity_Editor" with the long id of me
         put Player.EditorPlace(the width of stack "Entity_Editor") into tPlace
         set the topLeft of stack "Entity_Editor" to tPlace
         show stack "Entity_Editor"
         go stack "Entity_Editor"
      end if
   catch tErr
      put line 1 of tErr into tWhy
      Player.LogError tErr, "opening the Entity Editor"
   end try
   unlock messages
   Player.UseMe
   if tWhy is empty then exit Player.EntityEditor
   if there is a stack "Entity_Editor" then
      delete stack "Entity_Editor"
   end if
   Player.EntityEditorGone
   Player.Message "The Entity Editor did not open:" && tWhy, 4000
end Player.EntityEditor

-- beside the game: at the screen's left, and the game moved right when both fit (back again when the editor closes)
function Player.EditorPlace pWidth
   local tScreen
   put empty into sEdLoc
   put the windowBoundingRect into tScreen
   set the itemDelimiter to comma
   if the number of items of tScreen is not 4 or item 3 of tScreen < 600 then return "20,40"
   if the fullscreen of me is not true and the left of me < item 1 of tScreen + pWidth + 16 and the width of me + pWidth + 24 <= item 3 of tScreen - item 1 of tScreen then
      put the topLeft of me into sEdLoc
      set the right of me to item 3 of tScreen - 8
   end if
   return (item 1 of tScreen + 8) & comma & max(item 2 of tScreen + 32, 40)
end Player.EditorPlace

-- the editor has closed: this window goes back to its place, the game to what it was doing
on Player.EntityEditorGone
   put false into gEntTyping
   if sEdLoc is not empty then set the topLeft of me to sEdLoc
   put empty into sEdLoc
   if bPaused is true and sRunning is true then
      if sEdFrom is "play" then Player.TogglePause
      if sEdFrom is "menu" and sScreens and sPauseFile is not true then Player.ScreensUp
      if sEdFrom is "pause" then Player.Message "PAUSED   (Escape to go on,  ... for Reset / Levels / Quit)", 0
   end if
   put empty into sEdFrom
end Player.EntityEditorGone

-- true while a click on the game picks an object for the Entity Editor: it is open, the game stands still, no menu over it.
-- While the game plays the click is the game's own (Game.OnClick)
function Player.PicksObjects
   if sRunning is not true or bPaused is not true or Player.Loading() then return false
   if there is not a stack "Entity_Editor" then return false
   if the uOpen of stack "Entity_Editor" is not true then return false
   if sScreens and Screens.MenuShown() then return false
   return true
end Player.PicksObjects

command Player.PickAt pX, pY
   local tIds, tErr
   if not Player.PicksObjects() then exit Player.PickAt
   Player.UseMe
   try
      put Scene.ObjectsAt(pX, pY) into tIds
      dispatch "Ent.PickFrom" to stack "Entity_Editor" with tIds, pX, pY
   catch tErr
      Player.LogError tErr, "picking an object in the game"
   end try
end Player.PickAt

-- the editor's "Play" / "Hold still": without the plain PAUSED message over the picture
on Player.EditorPlay
   if sRunning is not true or Player.Loading() then exit Player.EditorPlay
   Player.TogglePause
   Player.Message empty
end Player.EditorPlay

-- paused, the picture stands still: draw it once more, so a step in the menu shows in the game behind it
command Player.Redraw
   local tErr, tWas
   put false into bStill               -- a game at rest draws its next frame, so a change shows there too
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
   local tText, i, tSaved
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
   put return & "Save game" & return & "Save game as..." after tText
   put Player.Versions() into tSaved
   if tSaved is not empty then
      put return & "Saved games" after tText
      repeat for each line i in tSaved
         put return & tab & i after tText
      end repeat
   end if
   put return & "Entities..." & return & "Console" after tText
   if sOver is true then
      put return & "Hide overlay" after tText
   else if sOverFile is not empty then
      put return & "Show overlay" after tText
   end if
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
      case "Save game"
         Player.SaveGame
         break
      case "Save game as..."
         Player.SaveGameAs
         break
      case "Saved games"
         Player.OpenVersion item 2 of pItem
         break
      case "Entities..."
         Player.EntityEditor
         break
      case "Console"
         Player.Console
         break
      case "Hide overlay"
         put true into sOverOff
         Player.OverlayDown
         Player.BuildMenu
         break
      case "Show overlay"
         put false into sOverOff
         Player.OverlayUp
         Player.BuildMenu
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
   if pKey is "antialias" or pKey is "visual effects" then
      if pStep is not 0 then
         if pKey is "antialias" then
            put (sSmooth is false) into sSmooth
            repeat with i = 1 to sGfxCount
               if there is a graphic ("VB_" & i) of me then set the antialiased of graphic ("VB_" & i) of me to sSmooth
            end repeat
            repeat with i = 1 to sFxCount
               -- one that has its own (the Object tab) keeps it
               if sFxSlotKey[i] contains "|antialiased:" then next repeat
               if there is a graphic ("VB_FX_" & i) of me then set the antialiased of graphic ("VB_FX_" & i) of me to sSmooth
            end repeat
            put empty into sOpKey            -- the opaque ones are styled again when drawn
         else
            put (sEffects is false) into sEffects
         end if
         if "LIB_CONFIG" is among the lines of the stacksInUse then Config.Set "screens", word 1 of pKey, (Player.LookOn(pKey))
      end if
      if Player.LookOn(pKey) then return "ON"
      return "OFF"
   end if
   -- a game's own setting (DeepDive's MOST AIR, the owner's note 21 Dec): "set: game:<name>" in its menu file; the game answers
   -- function Game.OnSetting pName, pStep (pStep -1 / 1: a step first; 0: only asked) with the words to show
   if pKey begins with "game:" then
      try
         dispatch function "Game.OnSetting" to card 1 of me with char 6 to -1 of pKey, pStep
         if it is "handled" and the result is not empty then return the result
      catch tErr
      end try
      return "-"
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
            Screens.PageGame Player.BaseGame()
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
   put empty into sTitle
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

-------------------------------------------------------------------- the title card (LIB_SCREENS, s1-02, 21 Dec 2026)
-- MAIN on the pause screen: the game stops (it stays paused) and the title card shows over its last picture; PLAY starts it over.
-- A game with its own <Game>_title.txt opens on it, once a window (pFrom "start"): PLAY then lets it begin. The file: the player's
-- own first (Documents/Data/GUI/Menus/<Game>_title.txt, default_title.txt), then ours. Its title "*" is the game's name.
-- Escape does nothing on it; the ... menu stays above it. the result: empty, or why there is no title card

command Player.TitleUp pFrom
   local tErr, tMenu
   if not sScreens or sRunning is not true then return "No title card here"
   if bPaused is not true then Player.TogglePause
   Player.ScreensDown
   Player.Message empty
   -- a menu already on the card (the GAMES list) stays
   if Screens.MenuShown() then return "No title card over this game's own menu"
   put Player.TitleMenu() into tMenu
   if tMenu is not an array then return "No title card for this game"
   try
      Screens.Host the long id of card 1 of me, the long id of me, "Player.ScreenPick"
      Screens.MenuPainted false
      Screens.MenuOwnMouse true
      Screens.MenuHost the long id of me, "Player.MenuDo", "Player.MenuHas", "Player.MenuList"
      Screens.ClearMenu the long id of card 1 of me
      Screens.BuildMenu tMenu, the long id of card 1 of me, Player.ViewRect()
      put true into sPauseFile
      put pFrom into sTitle
   catch tErr
      Player.LogError tErr, "showing the title card"
      return "No title card: " & line 1 of tErr
   end try
   if there is a graphic "PlayerMenuDots" of me then set the layer of graphic "PlayerMenuDots" of me to top
   Player.BuildMenu
   return empty
end Player.TitleUp

-- PLAY: after MAIN the game starts over; at the start the game begins
command Player.TitlePlay
   local tFrom
   put sTitle into tFrom
   put empty into sTitle
   if tFrom is "start" then
      Player.ScreensDown
      if bPaused is true then Player.TogglePause
      exit Player.TitlePlay
   end if
   put false into bPaused
   Player.Reset
end Player.TitlePlay

-- true while the title card shows
function Player.TitleShown
   return sTitle is not empty
end Player.TitleShown

-- the title card's menu file, read, its "*" the game's name; empty: none (or it is not a menu)
function Player.TitleMenu
   local tFile, tMenu, tTitle
   put Screens.MenuFile("title", Player.BaseGame()) into tFile
   if tFile is empty then return empty
   put Screens.LoadMenu(tFile) into tMenu
   if tMenu["error"] is not empty then
      Player.LogError tMenu["error"], "reading the title card" && tFile
      return empty
   end if
   put tMenu["title"] into tTitle
   if word 1 of tTitle is "*" then
      put Player.TitleWords(Player.BaseGame()) into word 1 of tTitle
      put tTitle into tMenu["title"]
   end if
   return tMenu
end Player.TitleMenu

-- the game has a title card of its own (<Game>_title.txt, not every game's)
function Player.OwnTitle
   local tFile
   if not sScreens then return false
   try
      put Screens.MenuFile("title", Player.BaseGame()) into tFile
   end try
   return tFile ends with ("/" & Player.BaseGame() & "_title.txt")
end Player.OwnTitle

-- "DeadDays" -> "Dead Days", "Amazing_Couple" -> "Amazing Couple", "ConeProbe3D" -> "Cone Probe 3D" (as GameList.Title)
function Player.TitleWords pKey
   local tOut, tC, tPrev, i
   replace "_" with space in pKey
   put 32 into tPrev
   repeat with i = 1 to the number of chars of pKey
      put charToNum(char i of pKey) into tC
      if (tC >= 65 and tC <= 90 and tPrev >= 97 and tPrev <= 122) or (tC >= 48 and tC <= 57 and (tPrev < 48 or tPrev > 57) and tPrev is not 32) then put space after tOut
      put char i of pKey after tOut
      put tC into tPrev
   end repeat
   return tOut
end Player.TitleWords

-------------------------------------------------------------------- the game's overlay (LIB_SCREENS, s1-31, 21 Dec 2026)

-- at every start (Reset, a level): the game's own file, or the one tried last in this window
command Player.OverlayUp
   local tErr, tWhy
   put false into sOver
   if not sScreens then exit Player.OverlayUp
   try
      if sOverFile is empty then put Screens.OverlayFile(Player.BaseGame()) into sOverFile
      if sOverFile is empty or sOverOff is true then exit Player.OverlayUp
      Screens.OverlayOpen sOverFile, the long id of card 1 of me, Player.ViewRect(), the long id of me, "Player.OverlayDo", "Player.MenuHas", "Player.MenuList"
      put the result into tWhy
      put (tWhy is empty) into sOver
   catch tErr
      put line 1 of tErr into tWhy
   end try
   if tWhy is not empty then
      Player.LogError tWhy, "reading the overlay" && sOverFile
      exit Player.OverlayUp
   end if
   put empty into sOverAt
   Player.OverlayLayer
   Player.OverlayTick
end Player.OverlayUp

-- over the game's own drawing, under everything of the player's (the ..., messages, the console, a menu, the loading screen)
command Player.OverlayLayer
   local tG, tLayer, tC, i
   if there is not a group "ScreensOverlay" of card 1 of me then exit Player.OverlayLayer
   put the long id of group "ScreensOverlay" of card 1 of me into tG
   put 0 into tLayer
   repeat with i = 1 to the number of controls of card 1 of me
      put the long id of control i of card 1 of me into tC
      if tC is tG or " of " & tG is in tC then next repeat
      if the short name of tC begins with "VB_" then next repeat
      put the layer of tC into tLayer
      exit repeat
   end repeat
   if tLayer > 0 and tLayer < the layer of tG then set the layer of tG to tLayer
end Player.OverlayLayer

command Player.OverlayDown
   local tErr
   if sOver is not true then exit Player.OverlayDown
   put false into sOver
   try
      Screens.OverlayClose
   catch tErr
   end try
end Player.OverlayDown

-- each tick: away behind the loading screen, its snow still while the game is paused, the line under the mouse lit
command Player.OverlayTick
   local tShow, tAt, tWas, tErr
   try
      if there is not a group "ScreensOverlay" of card 1 of me then exit Player.OverlayTick
      -- made anew (Screens.Effect): it came on top of everything
      if there is a graphic "PlayerMenuDots" of card 1 of me and the layer of group "ScreensOverlay" of card 1 of me > the layer of graphic "PlayerMenuDots" of card 1 of me then Player.OverlayLayer
      put not Player.Loading() into tShow
      if the visible of group "ScreensOverlay" of card 1 of me is not tShow then set the visible of group "ScreensOverlay" of card 1 of me to tShow
      Screens.OverlayHold bPaused is true or not tShow
      if bPaused is true or not tShow or the mouseStack is not the short name of me then exit Player.OverlayTick
      put the defaultStack into tWas
      Player.UseMe
      put the mouseLoc into tAt
      if tWas is not empty and there is a stack tWas then set the defaultStack to tWas
      if tAt is sOverAt then exit Player.OverlayTick
      put tAt into sOverAt
      Screens.OverlayMouse item 1 of tAt, item 2 of tAt
   catch tErr
   end try
end Player.OverlayTick

-- a pick on it. A moment later, out of the overlay's own handler: Reset or Quit take the overlay away
on Player.OverlayDo pLine, pId, pDo, pName
   send "Player.OverlayPick pLine, pId, pDo, pName" to me in 0 milliseconds
end Player.OverlayDo

on Player.OverlayPick pLine, pId, pDo, pName
   local tRuns, tAnswer, tIn
   if sRunning is not true or bPaused is true then exit Player.OverlayPick
   if pDo is not "console line" then
      Player.MenuDo pLine, pId, pDo, pName
      exit Player.OverlayPick
   end if
   put Screens.OverlayRuns(pLine, pId) into tRuns
   if tRuns is empty then exit Player.OverlayPick
   Player.ConsoleBuild
   if sConWhy is not empty then
      Player.Message sConWhy, 3000
      exit Player.OverlayPick
   end if
   put the long id of field "PlayerConIn" of me into tIn
   Con.Say tIn, "> " & tRuns
   put Con.Do(tIn, tRuns) into tAnswer
   Player.UseMe
   Con.Say tIn, tAnswer
   -- the console shows it; hidden, a line of it for a moment
   if tAnswer is not empty and tAnswer is not "ok" and not Player.ConsoleShown() then Player.Message line 1 of tAnswer, 2500
end Player.OverlayPick

-- the console's: any menu file over the game, until the window closes; empty: the game's own again
command Player.OverlayTry pFile
   if pFile is not empty and there is not a file pFile then return "no file" && pFile
   Player.OverlayDown
   put pFile into sOverFile
   put false into sOverOff
   Player.OverlayUp
   if sOverFile is empty then return "no overlay file for" && Player.BaseGame()
   if sOver is not true then return "not a menu file:" && sOverFile
   return "overlay:" && sOverFile
end Player.OverlayTry

-- s1-16: the pause screen's menu file, read; empty: none there (or it is not a menu), or a menu is on the card already
function Player.PauseMenu
   local tFile, tMenu
   if Screens.MenuShown() then return empty
   put Screens.MenuFile("pause", Player.BaseGame()) into tFile
   if tFile is empty then return empty
   put Screens.LoadMenu(tFile) into tMenu
   if tMenu["error"] is not empty then
      Player.LogError tMenu["error"], "reading the pause screen" && tFile
      return empty
   end if
   return tMenu
end Player.PauseMenu

-- s1-02: a click on the menu's veil beside every line (the owner, 21 Dec: the ... could not be clicked over the title card): the
-- ... lies over the veil and takes no clicks itself, so the menu tells us; anything else there stays nobody's (the game is paused)
on Screens.MenuMiss pX, pY
   local tLabel
   put Player.MenuLabelAt(pX & comma & pY) into tLabel
   if tLabel is not empty then Player.MenuOpen tLabel
end Screens.MenuMiss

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
      case "back"
         -- s1-18: Back with nothing to go back to: over the pause screen the game goes on, as with Escape; on a screen the
         -- game shows by itself the game hears it
         if bPaused is true then
            Player.TogglePause
            exit Player.MenuDo
         end if
         break
      case "restart"
         Player.MenuPick "Reset"
         exit Player.MenuDo
      case "exit"
         Player.MenuPick "Quit"
         exit Player.MenuDo
      case "main"
         -- s1-02: the title card; none found: the pause screen again, and why
         Player.TitleUp "main"
         if the result is not empty then
            Player.ScreensUp
            Player.Message the result, 3000
         end if
         exit Player.MenuDo
      case "play"
         if sTitle is not empty then
            Player.TitlePlay
            exit Player.MenuDo
         end if
         break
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
      case "entity editor"
         Player.EntityEditor
         exit Player.MenuDo
      case "screen options"
      case "sound options"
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

-- a list a menu item is a line for each of ("each: level", s1-08): the names, a line each. The game answers first:
-- <Prefix>.MenuList(pKind) (s1-25: uDead names the maps its robot run reached). No answer: the levels the player knows
-- (uLevels, "Level n"), else none (the menu shows one grey line)
function Player.MenuList pKind
   local tErr, tOut, i
   if pKind is "control" then return Player.ControlNames()
   if the uPrefix of me is not empty then
      try
         dispatch function (the uPrefix of me & ".MenuList") to card 1 of me with pKind
         if it is "handled" then put the result into tOut
      catch tErr
         Player.LogError tErr, "asking the game for the list of" && pKind
      end try
      if tOut is not empty then return tOut
   end if
   if pKind is "level" and the uLevels of me > 0 then
      repeat with i = 1 to the uLevels of me
         put "Level" && i & return after tOut
      end repeat
      return char 1 to -2 of tOut
   end if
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
   if Player.HasAudio() then Audio.Show Player.BaseGame()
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
      Input.Load Player.BaseGame(), tFile      -- a game saved as another keeps the keys the user gave the first
      put (the result is empty) into sInput
   catch tErr
      put false into sInput
   end try
end Player.LoadInput

-- a library beside the game: looked for in each folder from the game's script upward, and in a
-- "Vibecode3D Common" folder there (an installed copy: vibeapps/common/Vibecode3D Common/<LIB>/...)
function Player.FindLib pRelative
   local tFolder, tFrom
   set the itemDelimiter to "/"
   -- above the game's script; then where the launcher says the LIBs are (the uLibs): a game in the user's own folder has none
   -- beside it (28 Dec 2026)
   repeat for each item tFrom in "game/libs"
      if tFrom is "game" then
         put the uScriptFile of me into tFolder
      else
         if the uLibs of me is empty then exit repeat
         put the uLibs of me & "/x" into tFolder
      end if
      repeat while the number of items of tFolder > 1
         delete the last item of tFolder
         if there is a file (tFolder & "/" & pRelative) then return tFolder & "/" & pRelative
         if there is a file (tFolder & "/Vibecode3D Common/" & pRelative) then return tFolder & "/Vibecode3D Common/" & pRelative
      end repeat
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
   -- a name for "Save game as..." is typed: Escape leaves it, every other key is the field's
   if there is a field "PlayerSaveName" of me then
      if pKey is 65307 then
         Player.NameDone
         exit rawKeyDown
      end if
      pass rawKeyDown
   end if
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
      if sTitle is not empty then exit rawKeyDown     -- s1-02: Escape on the title card does nothing (PLAY, or the ... menu)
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
   if Player.ConsoleTyping() or there is a field "PlayerSaveName" of me then pass arrowKey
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
   -- the LLM comment field or the console is being typed in: it has the mouse too (s1-32, the owner: the game gets the mouse
   -- "unless the commandline/LLM comment field is open"). A click beside the console's line only gives the keys back to the game
   if Player.NoteTyping() then exit mouseUp
   if Player.ConsoleTyping() then
      focus on nothing
      exit mouseUp
   end if
   if Player.PicksObjects() then
      -- the Entity Editor is open and the game stands still: the click picks the object there
      if pButton is 1 then Player.PickAt the mouseH, the mouseV
      exit mouseUp
   end if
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
-- true when the line's first word (before a bracket) is an on / command / function handler of the game's card script
function Player.GameHandles pCode
   local tFirst, tLine
   put word 1 of pCode into tFirst
   if offset("(", tFirst) > 0 then put char 1 to offset("(", tFirst) - 1 of tFirst into tFirst
   if tFirst is empty or not (tFirst contains ".") then return false
   repeat for each line tLine in the script of card 1 of me
      if word 2 of tLine is tFirst and word 1 of tLine is among the items of "on,command,function" then return true
   end repeat
   return false
end Player.GameHandles

on Con.DoHere pGlobals, pCode, pIsValue
   local tAnswer, tWas, tErr
   put the defaultStack into tWas
   Player.UseMe
   -- no try here: an error goes up to lib_console, which says it (a catch and throw again is
   -- lost on the 9.6.3 engine); the default stack then stays this window, which does no harm
   -- s1-25: a line that starts with one of the game's own handlers (uDead.Run 0) runs on the game's card
   if Player.GameHandles(pCode) then
      if pIsValue then
         put value(pCode, card 1 of me) into tAnswer
      else
         send pCode to card 1 of me
         put the result into tAnswer
      end if
   else if pIsValue then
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
