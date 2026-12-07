#实现燃烧效果


#音效粒子
playsound block.glass.break player @a ~ ~ ~ 1 1
particle minecraft:crimson_spore ~ ~1 ~ 0.3 0.2 0.3 0.1 30 force
particle minecraft:campfire_cosy_smoke ~ ~1 ~ 0.2 0.2 0.2 0.03 50 force
particle instant_effect{color:[1.0, 0.4, 0.2]} ~ ~0.5 ~ 1.7 1.7 1.7 32 256 force
particle minecraft:lava ~ ~1 ~ 0.2 0.2 0.2 0.03 30 force
particle trial_spawner_detection ~ ~0.5 ~ 0.5 0.5 0.5 0.35 82 force
#附加标签限定目标以给予燃烧效果
tag @a[distance=..4] add temp_burning_target
execute positioned ~ ~ ~ as @a[tag=temp_burning_target] at @s run scoreboard players set @s burning_time 6
#移除标签
tag @a[tag=temp_burning_target] remove temp_burning_target
execute as @e[type=!armor_stand,type=!splash_potion,type=!player,distance=..4] run data merge entity @s {Fire:100}
#启动燃烧计时
schedule function props_mtiao:effection/thrown_object/fire/burning_tick 1t
#清理标签
tag @a[tag=burning_carrier_target] remove burning_carrier_target
#清除盔甲架
kill @s
#线索召唤
execute positioned ~ ~ ~ run function props_mtiao:effection/thrown_object/fire/clue_summon
#清除所有计划防误差
execute unless entity @e[type=armor_stand,tag=frozen_carrier] run schedule clear props_mtiao:effection/thrown_object/fire/circle
