# Ignore self while searching for the nearest colliding tagged boat.
tag @s add g4_self

# 2.5 blocks gives the collision check a slightly more forgiving range.
execute if entity @e[type=#minigames:g4_boats,tag=g4_boat,tag=!g4_self,distance=..2.5,limit=1,sort=nearest,scores={g4OutControl=0,g4BoatHealth=1..}] run function minigames:mini4/main/boat/collision_compare

tag @s remove g4_self
