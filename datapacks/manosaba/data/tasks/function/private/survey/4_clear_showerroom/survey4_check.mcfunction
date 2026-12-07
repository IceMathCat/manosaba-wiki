
execute at @s unless entity @n[tag=selected,tag=survey4,distance=..8] run return 0

execute store result storage task:survey4 num int 1 run scoreboard players get @s num
execute if entity @n[tag=selected,tag=survey4] run function tasks:private/survey/4_clear_showerroom/survey4_success with storage task:survey4
execute as @n[tag=selected,tag=survey4] run function tasks:private/survey/surveytask_finish with storage task:survey4
