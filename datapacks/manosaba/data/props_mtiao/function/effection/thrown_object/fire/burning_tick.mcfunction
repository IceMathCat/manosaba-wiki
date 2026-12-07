#计算燃烧时间

execute as @a[scores={burning_time=1..}] run damage @s 1 minecraft:in_fire
execute as @a[scores={burning_time=1..}] at @s run particle minecraft:lava ~ ~1.5 ~ 0.05 0.05 0.05 0.02 3 normal
scoreboard players remove @a[scores={burning_time=1..}] burning_time 1
execute as @a[scores={burning_time=0}] run function props_mtiao:effection/thrown_object/fire/remove_burning
execute if entity @a[scores={burning_time=1..}] run schedule function props_mtiao:effection/thrown_object/fire/burning_tick 1s