
execute unless score @s searching_time matches 0.. run function supplies:supply_frame/searching_chest/update/time_init with entity @s data

scoreboard players remove @s searching_time 1
execute if score @s searching_time matches 0 run function supplies:supply_frame/searching_chest/update/unlock with entity @s data
