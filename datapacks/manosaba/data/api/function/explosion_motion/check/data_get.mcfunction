execute store result storage props_tiroaw:data x double 1 run data get entity @s Motion[0]
execute store result storage props_tiroaw:data y double 1 run data get entity @s Motion[1]
execute store result storage props_tiroaw:data z double 1 run data get entity @s Motion[2]
function api:explosion_motion_local/check/tellraw with storage props_tiroaw:data
scoreboard players remove @s general_compute 1