# 记忆碎片：对最近玩家施加伪造
advancement revoke @s only props_anan:memory

execute unless entity @p[distance=0.01..5] run tellraw @s {"text":"附近没用可施加对象","color":"red"}
execute unless entity @p[distance=0.01..5] run function props_anan:give/common/blue/mem
execute unless entity @p[distance=0.01..5] run return 0

execute as @p[distance=0.01..5] run scoreboard players set @s fake_pressure 999
tellraw @s ["",{"text":"伪造压力已施加至","color":"green"},{"selector":"@p[distance=0.01..5]"}]