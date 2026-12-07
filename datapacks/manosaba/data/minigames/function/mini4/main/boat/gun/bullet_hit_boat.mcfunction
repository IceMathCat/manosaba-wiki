# Damage the nearest valid boat.
execute as @e[type=#minigames:g4_boats,tag=g4_boat,distance=..3,limit=1,sort=nearest,scores={g4BoatHealth=1..}] run scoreboard players remove @s g4BoatHealth 4
execute as @e[type=#minigames:g4_boats,tag=g4_boat,distance=..3,limit=1,sort=nearest,scores={g4BoatHealth=..0}] at @s run function minigames:mini4/main/boat/destroy
# Give hit confirmation to the firing player by matching the bullet's stored owner id.
tag @s add g4_bullet_current
execute as @a if score @s g4PlayerId = @e[type=minecraft:marker,tag=g4_bullet_current,limit=1] g4BulletOwner run function minigames:mini4/main/boat/gun/hit_feedback
tag @s remove g4_bullet_current
# Small impact feedback, then remove the bullet marker.
particle minecraft:crit ~ ~ ~ 0.08 0.08 0.08 0.01 4 force
playsound minecraft:entity.arrow.hit master @a ~ ~ ~ 1 1.4
function minigames:mini4/main/boat/gun/bullet_dispose

