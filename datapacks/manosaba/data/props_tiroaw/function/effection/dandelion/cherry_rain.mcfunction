execute as @a at @s run particle cherry_leaves ~-12 ~20 ~-12 6 6 6 1 5
execute as @r at @s run particle cherry_leaves ~ ~4 ~ 6 1 6 1 1
scoreboard players remove @r[scores={blow_tick=1..}] blow_tick 1
execute if entity @a[scores={blow_tick=1..}] run schedule function props_tiroaw:effection/dandelion/cherry_rain 1