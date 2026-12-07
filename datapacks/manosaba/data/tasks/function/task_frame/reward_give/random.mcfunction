##随机选取
execute store result score @s supply_level run random value 1..100
execute if entity @s[scores={supply_level=1..60}] run execute store result storage supplies:data item_num int 1 run random value 0..8
execute if entity @s[scores={supply_level=61..90}] run execute store result storage supplies:data item_num int 1 run random value 9..17
execute if entity @s[scores={supply_level=91..100}] run execute store result storage supplies:data item_num int 1 run random value 18..26

execute store result storage task:reward item_num int 1 run scoreboard players get @s general_random
$data modify storage task:reward posZ set value $(posZ)

execute if score @s role matches 1 at @s run return run function tasks:task_frame/reward_give/1 with storage task:reward
execute if score @s role matches 2..3 at @s run return run function tasks:task_frame/reward_give/2 with storage task:reward
execute if score @s role matches 4.. at @s run return run function tasks:task_frame/reward_give/3 with storage task:reward