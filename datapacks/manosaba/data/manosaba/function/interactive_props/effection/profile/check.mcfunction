
scoreboard players enable @s profile
execute store result storage props_tiroaw:data num short 1 run scoreboard players get @s profile
function tasks:task_frame/task_flow/check with storage props_tiroaw:data
scoreboard players set @s profile 0