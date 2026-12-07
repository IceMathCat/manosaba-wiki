execute unless score @s rapierBackStepCD matches 1.. at @s unless block ~ ~-0.1 ~ air run function api:explosion_motion/absolute_motion_core {x:0,y:0.2,z:0}
execute unless score @s rapierBackStepCD matches 1.. at @s unless block ~ ~-0.1 ~ air run function api:explosion_motion/local_motion_core {x:0,y:0.0,z:-0.6}
execute unless score @s rapierBackStepCD matches 1.. at @s unless block ~ ~-0.1 ~ air run playsound minecraft:entity.breeze.jump player @s ~ ~ ~ 0.3 0.8
execute unless score @s rapierBackStepCD matches 1.. at @s unless block ~ ~-0.1 ~ air run particle minecraft:crit ~ ~ ~ 0.3 0 0.3 0.1 20 normal
execute unless score @s rapierBackStepCD matches 1.. at @s unless block ~ ~-0.1 ~ air run effect give @s hunger 1 15 true
execute unless score @s rapierBackStepCD matches 1.. at @s unless block ~ ~-0.1 ~ air unless score @s rapierLungeCD matches 1.. run scoreboard players set @s rapierBackStepTimer 30
execute unless score @s rapierBackStepCD matches 1.. at @s unless block ~ ~-0.1 ~ air unless score @s rapierLungeCD matches 1.. run tag @s add rapier_lunge_valid
execute unless score @s rapierBackStepCD matches 1.. at @s unless block ~ ~-0.1 ~ air run scoreboard players add @s rapierBackStepCD 20