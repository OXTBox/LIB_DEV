######################################################################################
## CARD SCRIPT: "Play.MyGame"   MY GAME
## A starter: fly the ship, touch the gems. Copy it, rename it, change everything.
## CONTROLS  Arrow keys: move the ship    Escape: pause
## RULES     every gem is 10 points; three more gems on each level. 3 levels.
######################################################################################

local sShip, sX, sY, sGems, sLeft, sLevel, sScore, sTestKeys

constant kZ = 500          -- how far away everything is

-- the player calls this once, when the game starts and at every Reset
on Game.OnStart
   Camera.Reset
   Scene.ClearAll
   Particles.Clear
   HUD.Clear
   Collision.ClearRules
   put 0 into sScore
   MyGame.StartLevel 1
end Game.OnStart

-- a handler named <YourGame>.StartLevel gives the ... menu its Levels
on MyGame.StartLevel pLevel
   local i
   put pLevel into sLevel
   Scene.ClearAll
   Mesh.Define "MyGame.Ship", Mesh.Pyramid(4, 20, 40)
   Mesh.Define "MyGame.Gem", Mesh.Sphere(12, 4, 6)
   put 0 into sX
   put 0 into sY
   put Entity.Spawn("MyGame.Ship", sX, sY, kZ, "cyan") into sShip
   put empty into sGems
   put 2 + 3 * pLevel into sLeft
   repeat with i = 1 to sLeft
      repeat 50 times      -- find the gem a place that is not on top of the ship
         put random(600) - 300 into sGems[i]["x"]
         put random(320) - 220 into sGems[i]["y"]
         if abs(sGems[i]["x"] - sX) > 60 or abs(sGems[i]["y"] - sY) > 60 then exit repeat
      end repeat
      put Entity.Spawn("MyGame.Gem", sGems[i]["x"], sGems[i]["y"], kZ, "yellow") into sGems[i]["id"]
   end repeat
   MyGame.Words
end MyGame.StartLevel

on MyGame.Words
   HUD.Set "MyGame1", "LEVEL" && sLevel & "   SCORE" && sScore, 20, 20, 14
end MyGame.Words

-- about 30 times a second while the game plays
on Game.OnUpdate
   local tKeys, i
   put the keysDown into tKeys
   if sTestKeys is not empty then put sTestKeys into tKeys
   if 65361 is among the items of tKeys then subtract 9 from sX      -- left
   if 65363 is among the items of tKeys then add 9 to sX             -- right
   if 65362 is among the items of tKeys then subtract 9 from sY      -- up is minus
   if 65364 is among the items of tKeys then add 9 to sY             -- down
   put max(-360, min(360, sX)) into sX
   put max(-240, min(220, sY)) into sY
   Entity.SetPosition sShip, sX, sY, kZ
   repeat for each key i in sGems
      if abs(sGems[i]["x"] - sX) < 30 and abs(sGems[i]["y"] - sY) < 30 then
         FX.Sparks sGems[i]["x"], sGems[i]["y"], kZ, 8, "yellow"
         Entity.Kill sGems[i]["id"]
         delete variable sGems[i]
         subtract 1 from sLeft
         add 10 to sScore
         MyGame.Words
      end if
   end repeat
   if sLeft is 0 then MyGame.StartLevel (sLevel mod 3) + 1
end Game.OnUpdate

-- two helpers for tests: what is going on, and keys pressed by a script instead of a hand
function MyGame.State
   return "level" && sLevel & "|left" && sLeft & "|score" && sScore & "|ship" && sX & "," & sY
end MyGame.State

on MyGame.TestKeys pKeys
   put pKeys into sTestKeys
end MyGame.TestKeys
