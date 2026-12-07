gamemode spectator @s[team=Dead]
gamemode spectator @s[team=Disconnect]
execute unless entity @s[team=Disconnect] unless entity @s[team=Dead] run tp @s -6.5 0 -197.5
execute unless entity @s[team=Disconnect] unless entity @s[team=Dead] run title @s actionbar [{"text":"由于你还没有确认死亡，你还暂时无法旁观本局游戏","color":"gray"}]
clear @s
tellraw @a[scores={Playing=2}] ["* ",{"selector":"@s","color":"dark_gray"},{"text":"在小游戏中淘汰了！","color":"red"}]
playsound minecraft:entity.pig.death player @a[scores={Playing=2}] ~ ~ ~ 16 1 1
tp @s[team=Dead] @r[scores={miniFailed=0,Playing=2}]
tp @s[team=Disconnect] @r[scores={miniFailed=0,Playing=2}]
title @s title [{"text":"你似了，，","color":"red","bold":true}]
title @s subtitle [{"text":"这把黑乌龟","color":"gray"}]
scoreboard players set @s miniFailed 1
scoreboard players set @s deadtest 0