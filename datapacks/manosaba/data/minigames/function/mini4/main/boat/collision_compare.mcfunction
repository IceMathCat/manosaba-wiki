# Lock the nearest valid collision target for this executor.
tag @e[type=#minigames:g4_boats,tag=g4_boat,tag=!g4_self,distance=..2.5,limit=1,sort=nearest,scores={g4OutControl=0,g4BoatHealth=1..}] add g4_target

# Faster boat wins the collision and launches the slower one.
execute if score @s g4BoatSpeed > @e[tag=g4_target,limit=1,sort=nearest,distance=..2.5] g4BoatSpeed run function minigames:mini4/main/boat/collision_apply

tag @e[tag=g4_target] remove g4_target
