# 雷柱
execute at @s run particle minecraft:end_rod ~ ~6 ~ 0 7 0 0.05 400 force
# 光柱
execute at @s run particle minecraft:dust{color:[0.5,0.0,0.9],scale:2.0} ~ ~5 ~ 0 6 0 0.05 300 force
# 核心
execute at @s run particle minecraft:dust{color:[1.0,1.0,1.0],scale:2.5} ~ ~5 ~ 0 6 0 0.05 200 force

# 闪电分支
execute at @s run particle minecraft:end_rod ~0 ~6 ~0 0.5 2 0.5 0.05 100 force
execute at @s run particle minecraft:dust{color:[0.3,0.0,0.7],scale:1.2} ~1.5 ~6 ~1.5 0.5 2 0.5 0.05 100 force
execute at @s run particle minecraft:dust{color:[0.2,0.5,0.8],scale:1.2} ~-1.5 ~6 ~-1.5 0.5 2 0.5 0.05 100 force

# 雷霆
execute at @s run summon lightning_bolt ~ ~ ~
# 立体冲击波
# 底层
execute at @s run particle minecraft:end_rod ~ ~0.2 ~ 3.5 0 3.5 0.1 200 force
execute at @s run particle minecraft:dust{color:[0.4,0.0,0.8],scale:1.8} ~ ~0.2 ~ 3.0 0 3.0 0.1 150 force
# 中层
execute at @s run particle minecraft:end_rod ~ ~0.8 ~ 2.5 0 2.5 0.1 150 force
execute at @s run particle minecraft:dust{color:[0.6,0.0,1.0],scale:1.5} ~ ~0.8 ~ 2.0 0 2.0 0.1 120 force
# 上层
execute at @s run particle minecraft:end_rod ~ ~1.5 ~ 1.5 0 1.5 0.1 120 force
execute at @s run particle minecraft:dust{color:[0.8,0.0,1.0],scale:1.2} ~ ~1.5 ~ 1.0 0 1.0 0.1 100 force
# 顶层
execute at @s run particle minecraft:dust{color:[1.0,1.0,1.0],scale:1.5} ~ ~2.2 ~ 0.5 0 0.5 0.1 80 force
execute at @s run particle minecraft:electric_spark ~ ~2.2 ~ 0.3 1.2 0.3 0.05 100 force

# 集中向上喷射的电弧
execute at @s run particle minecraft:electric_spark ~ ~0.2 ~ 0.5 3.0 0.5 0.05 150 force
execute at @s run particle minecraft:end_rod ~ ~0.2 ~ 0.3 2.5 0.3 0.05 120 force
execute at @s run particle minecraft:dust{color:[0.5,0.0,0.9],scale:1.2} ~ ~0.2 ~ 0.8 2.8 0.8 0.05 120 force

# 多方向闪电射线
execute at @s run particle minecraft:electric_spark ~ ~0.2 ~ 2.0 1.0 0 0.05 60 force
execute at @s run particle minecraft:electric_spark ~ ~0.2 ~ 0 1.0 2.0 0.05 60 force
execute at @s run particle minecraft:electric_spark ~ ~0.2 ~ -2.0 1.0 0 0.05 60 force
execute at @s run particle minecraft:electric_spark ~ ~0.2 ~ 0 1.0 -2.0 0.05 60 force

# 地面残留电弧
execute at @s run particle minecraft:electric_spark ~ ~0.1 ~ 2.0 0 2.0 0.05 150 force
execute at @s run particle minecraft:end_rod ~ ~0.1 ~ 1.5 0 1.5 0.05 120 force
execute at @s run particle minecraft:dust{color:[0.6,0.0,1.0],scale:1.0} ~ ~0.1 ~ 1.0 0 1.0 0.05 100 force

# 爆炸与烟雾
execute at @s run particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 1 force
execute at @s run particle minecraft:large_smoke ~ ~1 ~ 2.5 0.5 2.5 0.1 200 force
execute at @s run particle minecraft:dust{color:[1.0,1.0,1.0],scale:2.0} ~ ~1 ~ 2.0 0 2.0 0.2 200 force
# 向上的烟雾柱
execute at @s run particle minecraft:large_smoke ~ ~1 ~ 1.0 2.5 1.0 0.1 150 force
execute at @s run particle minecraft:dust{color:[0.4,0.0,0.8],scale:1.2} ~ ~1 ~ 0.5 2.0 0.5 0.05 120 force