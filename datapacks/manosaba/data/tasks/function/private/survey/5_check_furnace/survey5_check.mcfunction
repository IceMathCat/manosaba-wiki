
execute at @s unless entity @n[tag=selected,tag=survey5,distance=..8] run return 0

execute store result storage task:survey5 num int 1 run scoreboard players get @s num
execute if entity @n[tag=selected,tag=survey5] run function tasks:private/survey/5_check_furnace/survey5_success with storage task:survey5
execute as @n[tag=selected,tag=survey5] run function tasks:private/survey/surveytask_finish with storage task:survey5
