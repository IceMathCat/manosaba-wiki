#检测存在
execute if entity @e[type=arrow,tag=fear_carrier] run schedule function props_mtiao:effection/dart/fear/arrow_fly 1t
#粒子
execute as @e[type=arrow,tag=fear_carrier] at @s run particle minecraft:soul ~ ~ ~ 0.1 0.1 0.1 0 1 force
execute as @e[type=arrow,tag=fear_carrier] at @s run particle minecraft:spore_blossom_air ~ ~ ~ 0.1 0.1 0.1 0 1 force
