execute store result score @s general_random run random value 1..10

execute if score @s general_random matches 1..4 run return run function tasks:task_frame/tips/general_tips/map

execute if score @s general_random matches 5..8 run return run function tasks:task_frame/tips/general_tips/item

execute if score @s general_random matches 9..10 run return run function tasks:task_frame/tips/general_tips/other