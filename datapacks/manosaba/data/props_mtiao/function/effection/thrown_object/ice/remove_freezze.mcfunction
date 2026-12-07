#清除冰冻效果

#检测玩家防粒子错位
execute unless entity @s[type=player] run return 0
#恢复正常属性
attribute @s minecraft:movement_speed base set 0.1
attribute @s jump_strength base set 0.42
effect clear @s slowness
#冰冻结束粒子
execute positioned ~ ~ ~ as @a[tag=temp_freeze_target] run particle minecraft:cloud ~ ~1 ~ 0.5 0.5 0.5 0.1 20 force
execute positioned ~ ~ ~ as @a[tag=temp_freeze_target] run particle minecraft:poof ~ ~1 ~ 0.3 0.3 0.3 0.2 15 force
#清除冰冻计分项
scoreboard players set @s frozen_time 0
tag @s remove temp_frozen_target
