tag @s remove selected
scoreboard players set @s surveyenable 0
tellraw @p[tag=selected] {"text":"找到了些许物资...","color":"green"}
tag @p[tag=selected] remove selected

execute if entity @s[tag=dining_table] run function supplies:type/1_dining_table/random
execute if entity @s[tag=dining_table] run return run function supplies:supply_frame/supply_give with storage supplies:data

execute if entity @s[tag=storage_room] run function supplies:type/2_storage_room/random
execute if entity @s[tag=storage_room] run return run function supplies:supply_frame/supply_give with storage supplies:data

execute if entity @s[tag=outside] run function supplies:type/3_outside/random
execute if entity @s[tag=outside] run return run function supplies:supply_frame/supply_give with storage supplies:data

execute if entity @s[tag=atrium] run function supplies:type/4_atrium/random
execute if entity @s[tag=atrium] run return run function supplies:supply_frame/supply_give with storage supplies:data

execute if entity @s[tag=shower_room] run function supplies:type/5_shower_room/random
execute if entity @s[tag=shower_room] run return run function supplies:supply_frame/supply_give with storage supplies:data

execute if entity @s[tag=libaray] run function supplies:type/6_libaray/random
execute if entity @s[tag=libaray] run return run function supplies:supply_frame/supply_give with storage supplies:data

execute if entity @s[tag=play_room] run function supplies:type/7_play_room/random
execute if entity @s[tag=play_room] run return run function supplies:supply_frame/supply_give with storage supplies:data

execute if entity @s[tag=lobby_table] run function supplies:type/8_lobby_table/random
execute if entity @s[tag=lobby_table] run return run function supplies:supply_frame/supply_give with storage supplies:data

execute if entity @s[tag=burn_room] run function supplies:type/9_burn_room/random
execute if entity @s[tag=burn_room] run return run function supplies:supply_frame/supply_give with storage supplies:data

execute if entity @s[tag=noah_studio] run function supplies:type/10_noah_studio/random
execute if entity @s[tag=noah_studio] run return run function supplies:supply_frame/supply_give with storage supplies:data

execute if entity @s[tag=infirmary] run function supplies:type/11_infirmary/random
execute if entity @s[tag=infirmary] run return run function supplies:supply_frame/supply_give with storage supplies:data

execute if entity @s[tag=museum] run function supplies:type/12_museum/random
execute if entity @s[tag=museum] run return run function supplies:supply_frame/supply_give with storage supplies:data
#default
return 0