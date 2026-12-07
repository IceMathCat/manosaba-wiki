scoreboard players remove @a[tag=master,scores={master_time=1..}] master_time 1
execute as @a[tag=master] at @s run particle minecraft:trial_spawner_detection ~ ~2 ~ 0.5 0.5 0.5 0.1 1 force
execute as @a[tag=master] at @s run particle trial_spawner_detection_ominous ~ ~2 ~ 0.5 0.5 0.5 0.1 1 force
execute if entity @a[tag=master,scores={master_time=1..}] run schedule function props_mtiao:effection/beauty/art 1t
execute as @a[tag=master,scores={master_time=0}] run function props_mtiao:effection/beauty/art_remove