particle dust_color_transition{from_color:[0.75,0.13,0.84],to_color:[0.34,0.0,0.38],scale:2} ~ -16 ~ 1 50 1 1 10000 force
particle minecraft:witch ~ -16 ~ 1 50 1 1 10000 force
playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 16 1
title @s title [{"text":"可惜。","color":"red","bold":true}]
tellraw @a[scores={Playing=2}] ["* ",{"selector":"@s","color":"dark_gray"},{"text":"在小游戏中淘汰了！","color":"red"}]
title @s subtitle [{"text":"下次用marlow客户端来玩这个吧...","color":"gray"}]
playsound minecraft:entity.pig.death player @a[scores={Playing=2}] ~ ~ ~ 16 1 1
clear @s
scoreboard players set @s miniFailed 1
tp @s -55.5 75 3977.5