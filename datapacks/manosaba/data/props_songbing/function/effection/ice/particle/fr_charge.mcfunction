# 外圈
execute at @s run particle minecraft:end_rod ~ ~0.5 ~ 2.5 0 2.5 0.1 200 force
# 中圈
execute at @s run particle minecraft:bubble ~ ~0.5 ~ 1.8 0 1.8 0.05 120 force
# 内圈
execute at @s run particle minecraft:bubble ~ ~0.2 ~ 1.2 0 1.2 0.05 100 force
# 上升
execute at @s run particle minecraft:end_rod ~ ~0.5 ~ 0.8 2.0 0.8 0.05 120 force
# 音效
execute at @s run playsound minecraft:block.glass.break master @a ~ ~ ~ 1 0.6
