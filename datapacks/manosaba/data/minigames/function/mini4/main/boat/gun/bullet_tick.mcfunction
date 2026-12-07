# Age first so old bullets are cleaned up even if they miss forever.
scoreboard players add @s g4BulletAge 1

# Fly straight along the stored spawn rotation.
tp @s ^ ^ ^3

# Render the projectile as a bright tracer head
particle minecraft:electric_spark ~ ~ ~ 0.008 0.008 0.008 0.01 1 force
particle minecraft:crit ~ ~ ~ 0.02 0.02 0.02 0.002 1 force

# Resolve a boat hit before the lifetime check so close hits feel snappy.
execute if entity @e[type=#minigames:g4_boats,tag=g4_boat,distance=..1,limit=1,sort=nearest,scores={g4BoatHealth=1..}] run function minigames:mini4/main/boat/gun/bullet_hit_boat

# 16 ticks at 2 blocks/tick gives bullets a ~32 block effective range.
execute if score @s g4BulletAge matches 24.. run function minigames:mini4/main/boat/gun/bullet_dispose
