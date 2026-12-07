title @s title [{"text":"饿啊！！","color":"red","bold":true}]
tellraw @a[scores={Playing=2}] ["* ",{"selector":"@s","color":"dark_gray"},{"text":"在小游戏中淘汰了！","color":"red"}]
title @s subtitle [{"text":"你掉下去了，你已急哭","color":"gray"}]
playsound minecraft:entity.pig.death player @a[scores={Playing=2}] ~ ~ ~ 16 1 1
clear @s
scoreboard players set @s miniFailed 1