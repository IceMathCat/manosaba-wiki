
execute at @s unless entity @n[tag=selected,tag=survey3,distance=..8] run return 0

execute store result storage task:survey3 num int 1 run scoreboard players get @s num
execute if entity @n[tag=selected,tag=survey3] run function tasks:private/survey/3_fix_cover/survey3_success with storage task:survey3
execute as @n[tag=selected,tag=survey3] run function tasks:private/survey/surveytask_finish with storage task:survey3