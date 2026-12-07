
execute at @s unless entity @n[tag=selected,tag=survey2,distance=..8] run return 0

execute store result storage task:survey2 num int 1 run scoreboard players get @s num
execute if entity @n[tag=selected,tag=survey2] run function tasks:private/survey/2_prison/survey2_success with storage task:survey2
execute as @n[tag=selected,tag=survey2] at @s run function tasks:private/survey/surveytask_finish with storage task:survey2
