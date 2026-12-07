execute if score minigame:data g4RandomMap matches 1 run tp @s 0 15 2800
execute if score minigame:data g4RandomMap matches 2 run tp @s 0 15 3000
execute if score minigame:data g4RandomMap matches 3 run tp @s 0 15 3200
title @s title {"text":"船毁人亡，，，","color":"red","bold":true}
title @s subtitle {"text":"下次开AH-7891D武装突击直升船过来吧","color":"gray"}
tellraw @a[scores={Playing=2}] ["* ",{"selector":"@s","color":"dark_gray"},{"text":"在小游戏中淘汰了！","color":"red"}]
title @s times 0 60 10
scoreboard players set @s miniFailed 1
effect give @s speed infinite 50 true