#清除冰冻效果

#检测玩家防粒子错位
execute unless entity @s[type=player] run return 0
#燃烧结束粒子
execute positioned ~ ~ ~ as @a[tag=temp_burning_target] run particle minecraft:ash ~ ~1 ~ 0.5 0.5 0.5 0.1 20 force
execute positioned ~ ~ ~ as @a[tag=temp_burning_target] run particle minecraft:poof ~ ~1 ~ 0.3 0.3 0.3 0.2 15 force
#清除燃烧计分项
tag @s remove temp_burning_target
scoreboard players set @s frozen_time 0