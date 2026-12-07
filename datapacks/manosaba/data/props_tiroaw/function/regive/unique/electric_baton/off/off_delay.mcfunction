tellraw @s {"text":"电源已关闭",color:"red"}
tag @s remove baton_off_off
execute store result storage props_tiroaw:data damage int 1 run scoreboard players get @s power_point
function props_tiroaw:regive/unique/electric_baton/off/offhand_off with storage props_tiroaw:data
