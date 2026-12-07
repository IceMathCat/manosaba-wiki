# #debug
# say player_start

#属性
attribute @s movement_speed base set 0.1
attribute @s jump_strength base set 0.42
attribute @s safe_fall_distance base set 4
clear @s[gamemode=!creative]
effect clear @s[gamemode=!creative]

##体型随机值
execute store result score @s player_scale run random value 1150..1500
#value store
execute store result storage player:data get.scale double 0.001 run scoreboard players get @s player_scale
#scale cast
function manosaba:framework/reset/player_scale_cast with storage player:data get
#storage clear
data remove storage player:data get