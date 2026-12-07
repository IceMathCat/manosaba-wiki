#计算冰冻时间
execute as @a[scores={frozen_time=1..}] at @s run particle minecraft:ominous_spawning ~ ~1 ~ 0.3 0.4 0.3 0.05 2 normal
execute as @a[scores={frozen_time=1..}] at @s run particle minecraft:snowflake ~ ~1.5 ~ 0.2 0.2 0.2 0.1 1 normal
scoreboard players remove @a[scores={frozen_time=1..}] frozen_time 1
execute as @a[scores={frozen_time=0}] run function props_mtiao:effection/thrown_object/ice/remove_freezze
execute if entity @a[scores={frozen_time=1..}] run schedule function props_mtiao:effection/thrown_object/ice/frozen_tick 1t