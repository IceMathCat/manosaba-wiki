##组件头
#魔耗
scoreboard players remove @s MP 80
#cd
scoreboard players set @s cd1 120

##效果
execute at @s run function manosaba:interaction/corpse/putdown with entity @s
execute unless entity @s[scores={magic2=1}] run scoreboard players add @s reflect5_time 200
execute if entity @s[scores={magic2=1}] run scoreboard players add @s reflect5_time 400
execute unless entity @s[scores={magic2=1}] run function props_tiroaw:api/health_operation/data_get {"data":-4}
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.3 0.8 0.3 0.0005 50 normal
execute at @s run playsound minecraft:block.bell.resonate player @a[distance=0..8] ~ ~ ~ 1 2
execute at @s run playsound minecraft:block.respawn_anchor.set_spawn player @a[distance=0..8] ~ ~ ~ 1 2
execute at @s run tp @s ~-22 ~-26 ~-10072
