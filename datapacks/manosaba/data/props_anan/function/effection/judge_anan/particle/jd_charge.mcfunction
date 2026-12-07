# 外圈
execute at @s run particle minecraft:end_rod ~ ~0.5 ~ 2.2 0 2.2 0.05 150 force
# 中圈
execute at @s run particle minecraft:dust{color:[1.0,0.6,0.0],scale:1.5} ~ ~0.5 ~ 1.6 0 1.6 0.05 80 force
# 内圈
execute at @s run particle minecraft:dust{color:[1.0,0.2,0.0],scale:1.2} ~ ~0.5 ~ 1.0 0 1.0 0.05 60 force
# 上升星芒
execute at @s run particle minecraft:end_rod ~ ~0.5 ~ 0.5 2.0 0.5 0.05 100 force
# 音效
execute at @s run playsound minecraft:block.beacon.activate master @a ~ ~ ~ 1 0.8