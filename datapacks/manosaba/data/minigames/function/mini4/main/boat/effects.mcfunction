

# Medium and high speed add denser smoke and some flame pops.
execute if score @s g4BoatSpeed matches 1200.. positioned ^ ^0.15 ^-1.3 run particle minecraft:smoke ~ ~ ~ 0.20 0.04 0.20 0.015 2 force
execute if score @s g4BoatSpeed matches 1200.. positioned ^1 ^0.15 ^-0.5 run particle block{block_state:{Name:ice}} ~ ~ ~ 0.10 0.04 0.10 0.015 2 force
execute if score @s g4BoatSpeed matches 1200.. positioned ^-1 ^0.15 ^-0.5 run particle block{block_state:{Name:ice}} ~ ~ ~ 0.10 0.04 0.10 0.015 2 force

execute if score @s g4BoatSpeed matches 6000.. positioned ^ ^0.15 ^-1.3 run particle minecraft:smoke ~ ~ ~ 0.2 0.02 0.2 0.015 4 force
execute if score @s g4BoatSpeed matches 6000.. positioned ^1 ^0.15 ^-0.5 run particle block{block_state:{Name:ice}} ~ ~ ~ 0.1 0.02 0.1 0.005 4 force
execute if score @s g4BoatSpeed matches 6000.. positioned ^-1 ^0.15 ^-0.5 run particle block{block_state:{Name:ice}} ~ ~ ~ 0.1 0.02 0.1 0.005 4 force

execute if score @s g4BoatSpeed matches 12000.. positioned ^ ^0.15 ^-1.3 run particle minecraft:flame ~ ~ ~ 0.2 0.05 0.2 0.01 4 force
execute if score @s g4BoatSpeed matches 12000.. positioned ^1 ^0.15 ^-0.5 run particle block{block_state:{Name:ice}} ~ ~ ~ 0.2 0.05 0.2 0.01 8 force
execute if score @s g4BoatSpeed matches 12000.. positioned ^-1 ^0.15 ^-0.5 run particle block{block_state:{Name:ice}} ~ ~ ~ 0.2 0.05 0.2 0.01 8 force


# The "engine" is heard only by riders. Pitch steps up with speed.
#execute on passengers as @s[type=player] at @s run function minigames:mini4/main/boat/engine_sound
function minigames:mini4/main/boat/engine_sound
