
execute at @s unless entity @n[tag=selected,tag=survey1,distance=..8] run return 0

execute store result storage task:survey1 num int 1 run scoreboard players get @s num
execute if entity @n[tag=selected,tag=survey1] run function tasks:private/survey/1_find_book/survey1_success with storage task:survey1
execute as @n[tag=selected,tag=survey1] run function tasks:private/survey/surveytask_finish with storage task:survey1