# Spawn the logic marker a bit ahead of the player's view so it does not start inside the boat.
execute anchored eyes positioned ^ ^ ^2.5 run summon minecraft:marker ~ ~ ~ {Tags:["g4_bullet","g4_bullet_new"]}
execute anchored eyes positioned ^ ^ ^2.5 rotated as @s run tp @e[type=minecraft:marker,tag=g4_bullet_new,limit=1,sort=nearest] ~ ~ ~ ~ ~
scoreboard players operation @e[type=minecraft:marker,tag=g4_bullet_new,limit=1,sort=nearest] g4BulletOwner = @s g4PlayerId
tag @e[type=minecraft:marker,tag=g4_bullet_new,limit=1,sort=nearest] remove g4_bullet_new

# Light muzzle feedback.
execute anchored eyes positioned ^ ^ ^2.3 run particle minecraft:crit ~ ~ ~ 0.03 0.03 0.03 0.01 2 force
execute anchored eyes positioned ^ ^ ^2.3 run particle minecraft:electric_spark ~ ~ ~ 0.015 0.015 0.015 0.02 2 force
execute anchored eyes positioned ^ ^ ^2.3 run particle minecraft:smoke ~ ~ ~ 0.01 0.01 0.01 0.003 1 force
execute anchored eyes run playsound minecraft:block.dispenser.dispense player @s ~ ~ ~ 2 1.7
