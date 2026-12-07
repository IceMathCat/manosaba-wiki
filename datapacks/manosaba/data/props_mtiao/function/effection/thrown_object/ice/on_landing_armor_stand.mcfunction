#实现冰冻效果


#音效粒子
playsound block.glass.break player @a ~ ~ ~ 1 1
playsound block.powder_snow.fall player @a ~ ~ ~ 0.5 0.5
particle minecraft:item_snowball ~ ~1 ~ 0.3 0.2 0.3 0.1 30 force
particle minecraft:white_smoke ~ ~0.5 ~ 0.3 0.1 0.3 0.01 6 force
particle instant_effect{color:[0.6,0.75,1.0]} ~ ~0.5 ~ 1.7 1.7 1.7 32 256 force
particle snowflake ~ ~0.5 ~ 0.5 0.5 0.5 0.35 82 force
particle effect ~ ~0.5 ~ 1.55 1.55 1.55 8 64 force
#附加标签限定目标以给予冰冻效果
tag @a[distance=..4] add temp_freeze_target
execute positioned ~ ~ ~ as @a[tag=temp_freeze_target] run attribute @s minecraft:movement_speed base set 0.01
execute positioned ~ ~ ~ as @a[tag=temp_freeze_target] at @s run attribute @s jump_strength base set 0
execute positioned ~ ~ ~ as @a[tag=temp_freeze_target] at @s run effect give @s slowness 3 4 true
execute positioned ~ ~ ~ as @a[tag=temp_freeze_target] at @s run effect give @s mining_fatigue 8 4 true
execute positioned ~ ~ ~ as @a[tag=temp_freeze_target] at @s run scoreboard players set @s frozen_time 60
execute positioned ~ ~ ~ as @a[tag=temp_freeze_target] at @s run damage @s 4 freeze
#移除标签
tag @a[tag=temp_freeze_target] remove temp_freeze_target
execute as @e[type=!armor_stand,type=!splash_potion,type=!player,distance=..4] run data merge entity @s {TicksFrozen:300}
#启动冰冻计时
schedule function props_mtiao:effection/thrown_object/ice/frozen_tick 1t
#清理标签
tag @a[tag=frozen_carrier_target] remove frozen_carrier_target
#清除盔甲架
kill @s
#线索召唤
execute positioned ~ ~ ~ run function props_mtiao:effection/thrown_object/ice/clue_summon
#清除所有计划防误差
execute unless entity @e[type=armor_stand,tag=frozen_carrier] run schedule clear props_mtiao:effection/thrown_object/ice/circle
 