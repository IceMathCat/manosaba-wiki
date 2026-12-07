#终止检测
schedule clear supplies:supply_frame/supply_detect

clone 1029 45 1000 1029 45 1020 1029 41 1000

scoreboard players set @e[type=armor_stand,tag=supply] surveyenable 0
scoreboard players set #supplies:frame supply_timer 0
scoreboard players set #supplies:frame supply_level 0
scoreboard players set #supplies:frame dandelion_bool 0