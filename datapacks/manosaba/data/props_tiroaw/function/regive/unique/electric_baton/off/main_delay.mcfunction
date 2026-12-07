tellraw @s {"text":"电源已关闭",color:"red"}
tag @s remove baton_main_off
execute store result storage props_tiroaw:data damage int 1 run scoreboard players get @s power_point
function props_tiroaw:regive/unique/electric_baton/off/mainhand_off with storage props_tiroaw:data
