#执行恐惧效果


#计算恐惧时间
scoreboard players remove @a[scores={fear_time=1..}] fear_time 1
#恐惧粒子
execute as @a[scores={fear_time=1..}] at @s run particle minecraft:soul ~ ~0.5 ~ 0.2 0.2 0.2 0.03 5 force
execute as @a[scores={fear_time=1..}] at @s run particle minecraft:spore_blossom_air ~ ~1 ~ 0.3 0.3 0.3 0.05 3 force
#调整视线
execute as @p[scores={fear_time=1..}] at @s run tp @s ~ ~ ~ facing entity @e[type=armor_stand,tag=fear_stand,limit=1] eyes
#修改属性
execute positioned ~ ~ ~ as @a[scores={fear_time=1..}] at @s run attribute @s minecraft:movement_speed base set 0
execute positioned ~ ~ ~ as @a[scores={fear_time=1..}] at @s run attribute @s jump_strength base set 0
#循环自调用
execute if entity @a[scores={fear_time=1..}] run schedule function props_mtiao:effection/dart/fear/fear_tick 1t
execute as @a[scores={fear_time=0}] run function props_mtiao:effection/dart/fear/fear_remove