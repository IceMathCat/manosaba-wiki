#effects
effect give @s slowness 3 1
effect give @s nausea 6 1
effect give @s darkness 4 2
effect give @s blindness 4 2
#sound
execute as @s at @s run playsound entity.item.pickup ambient @a ~ ~ ~ 1 0.85
#particle
execute as @s at @s run particle minecraft:poof ~ ~1.5 ~ 0.2 0.2 0.2 0.1 64 force
##体型重置
#value store
execute store result storage player:data get.scale double 0.001 run scoreboard players get @s player_scale
#scale cast
function manosaba:framework/reset/player_scale_cast with storage player:data get
#storage clear
data remove storage player:data get