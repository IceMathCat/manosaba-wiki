scoreboard players remove @a[tag=paint,scores={paint_time=1..}] paint_time 1
execute as @a[tag=paint] at @s run particle minecraft:composter ~ ~2 ~ 0.5 0.5 0.5 0.1 3 force
execute if entity @a[tag=paint,scores={paint_time=1..}] run schedule function props_mtiao:effection/beauty/paint 1t
execute as @a[tag=paint,scores={paint_time=0}] run function props_mtiao:effection/beauty/paint_remove