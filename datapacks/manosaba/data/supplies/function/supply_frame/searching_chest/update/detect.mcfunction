
execute as @e[type=chest_minecart,tag=active,tag=unfinish] run function supplies:supply_frame/searching_chest/monitor/check/check_start
tag @e[type=chest_minecart,tag=active,tag=unfinish,scores={general_sum=-1}] remove active

execute as @e[type=chest_minecart,tag=active,tag=unfinish] run function supplies:supply_frame/searching_chest/update/countdown
#say while
schedule function supplies:supply_frame/searching_chest/update/detect 3t
