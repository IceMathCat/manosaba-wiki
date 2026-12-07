tellraw @s {"text":"电源已开启",color:"green"}
tag @s remove baton_main_on
execute store result storage props_tiroaw:data damage int 1 run scoreboard players get @s power_point
execute if score @s power_point matches 6.. run tellraw @s {"text":"电量不足，已关闭",color:"red"}
execute if score @s power_point matches 6.. run return run function props_tiroaw:regive/unique/electric_baton/off/mainhand_off with storage props_tiroaw:data
function props_tiroaw:regive/unique/electric_baton/on/mainhand_on with storage props_tiroaw:data
